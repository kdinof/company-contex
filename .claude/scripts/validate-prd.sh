#!/bin/bash

# PostToolUse hook для валидации PRD-документов OsonPay
# Срабатывает после Write/Edit операций с файлами содержащими "prd" в названии
# Выводит предупреждения, но НЕ блокирует создание файла

# Логирование
LOG_FILE="$(dirname "$0")/../hook-log.txt"
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [PRD-Validator] $1" >> "$LOG_FILE"
}

# Читаем JSON из stdin
INPUT=$(cat)

# Извлекаем имя инструмента и путь к файлу
TOOL_NAME=$(echo "$INPUT" | grep -o '"tool_name"[[:space:]]*:[[:space:]]*"[^"]*"' | sed 's/.*: *"//' | sed 's/"$//')
FILE_PATH=$(echo "$INPUT" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | sed 's/.*: *"//' | sed 's/"$//')

log "Tool: $TOOL_NAME, File: $FILE_PATH"

# Проверяем, что это Write или Edit
if [[ "$TOOL_NAME" != "Write" && "$TOOL_NAME" != "Edit" ]]; then
    exit 0
fi

# Проверяем, что файл существует и содержит "prd" в названии (регистронезависимо)
FILENAME=$(basename "$FILE_PATH" 2>/dev/null | tr '[:upper:]' '[:lower:]')
if [[ ! "$FILENAME" == *"prd"* ]]; then
    exit 0
fi

# Проверяем существование файла
if [[ ! -f "$FILE_PATH" ]]; then
    log "File not found: $FILE_PATH"
    exit 0
fi

log "Validating PRD: $FILE_PATH"

# Читаем содержимое файла
CONTENT=$(cat "$FILE_PATH")

# Определяем обязательные секции
SECTIONS=(
    "## Персоны"
    "## Метрики"
    "## User Stories"
    "## Success Metrics"
    "## Конкурентный анализ"
)

# Определяем персоны
PERSONAS=("Азиза" "Тимур" "Санжар")

MISSING_SECTIONS=()
FOUND_PERSONA=false

# Проверяем наличие секций
for section in "${SECTIONS[@]}"; do
    if ! echo "$CONTENT" | grep -qi "$section"; then
        MISSING_SECTIONS+=("$section")
    fi
done

# Проверяем упоминание персон
for persona in "${PERSONAS[@]}"; do
    if echo "$CONTENT" | grep -qi "$persona"; then
        FOUND_PERSONA=true
        break
    fi
done

# Выводим результаты
if [[ ${#MISSING_SECTIONS[@]} -gt 0 ]] || [[ "$FOUND_PERSONA" == false ]]; then
    echo "" >&2
    echo "----------------------------------------" >&2
    echo "PRD Validator: Проверка документа" >&2
    echo "Файл: $FILE_PATH" >&2
    echo "----------------------------------------" >&2

    if [[ ${#MISSING_SECTIONS[@]} -gt 0 ]]; then
        echo "" >&2
        echo "Отсутствующие секции:" >&2
        for section in "${MISSING_SECTIONS[@]}"; do
            echo "  - $section" >&2
        done
    fi

    if [[ "$FOUND_PERSONA" == false ]]; then
        echo "" >&2
        echo "Ни одна персона не упомянута!" >&2
        echo "Добавьте: Азиза, Тимур или Санжар" >&2
    fi

    echo "" >&2
    echo "Добавляю предупреждение в конец файла..." >&2
    echo "----------------------------------------" >&2

    # Добавляем предупреждение в конец PRD файла
    echo "" >> "$FILE_PATH"
    echo "---" >> "$FILE_PATH"
    echo "" >> "$FILE_PATH"
    echo "> **⚠️ Этот PRD не доработан**" >> "$FILE_PATH"
    echo ">" >> "$FILE_PATH"
    echo "> Отсутствующие секции:" >> "$FILE_PATH"
    for section in "${MISSING_SECTIONS[@]}"; do
        echo "> - $section" >> "$FILE_PATH"
    done
    if [[ "$FOUND_PERSONA" == false ]]; then
        echo "> - Упоминание персон (Азиза, Тимур, Санжар)" >> "$FILE_PATH"
    fi

    log "Validation warnings: missing=${#MISSING_SECTIONS[@]}, persona_found=$FOUND_PERSONA, warning added to file"
else
    echo "" >&2
    echo "PRD Validator: Все секции на месте" >&2
    log "Validation passed"
fi

# Всегда возвращаем 0 - не блокируем создание файла
exit 0
