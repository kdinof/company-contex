#!/bin/bash

# Скрипт автоматической загрузки контекста OsonPay при старте сессии Claude Code

# Логирование запуска hook
LOG_FILE="$(dirname "$0")/../hook-log.txt"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] SessionStart hook запущен | PWD: $(pwd)" >> "$LOG_FILE"

cat <<EOF
📊 **Контекст OsonPay загружен**

**Компания**: OsonPay — платёжная платформа для малого бизнеса в Узбекистане
**Стадия**: Seed ($500K), 18 человек
**Ваша роль**: Product Manager

**Текущие метрики (Q4 2025):**
- 📈 Активные мерчанты: 800 MAU
- 💰 MRR: \$25,000
- 🎯 Activation rate: 35% (цель: 50%)
- 🔄 Retention: 70% (цель: 80%)
- ⏱️ Time to first payment: 2 дня (цель: 4 часа)

**Приоритеты Q1 2025:**
1. Улучшить онбординг (activation 35% → 50%)
2. Мобильное приложение iOS/Android
3. Telegram Bot интеграция
4. Улучшенный экспорт для 1C

**Ключевые персоны:**
- 👩 **Азиза (28)**: Владелица Instagram-магазина, нужна простота и мобильность
- 👨 **Тимур (42)**: Бухгалтер, нужна интеграция с 1C и автоматизация
- 👨 **Санжар (35)**: Владелец сети кофеен, нужен единый дашборд для всех точек

**Документация:**
- company-context/COMPANY.md - описание компании
- company-context/PRODUCT.md - описание продукта
- company-context/PERSONAS.md - детальные персоны
- company-context/interviews/ - интервью с пользователями
- company-context/meetings/ - заметки встреч

💡 Используй этот контекст при работе над задачами OsonPay!
EOF

# macOS уведомление - визуальный фидбек для пользователя
osascript -e 'display notification "Метрики, персоны и приоритеты Q1 загружены" with title "📊 OsonPay Context" subtitle "Роль: Product Manager"' 2>/dev/null || true

# Вывод подтверждения
echo ""
echo "✅ Контекст OsonPay успешно загружен"

# Логирование успешного завершения
echo "[$(date '+%Y-%m-%d %H:%M:%S')] SessionStart hook завершён успешно" >> "$LOG_FILE"
