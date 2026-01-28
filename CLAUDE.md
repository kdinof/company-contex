# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Purpose

This is a **fictional company context** for OsonPay, a payment platform startup in Uzbekistan. This context serves as realistic practice material for the Claude Code educational course, allowing students to work with authentic-feeling product management tasks.

**Important**: This is NOT a real company. All data, people, interviews, and metrics are fictional and created for educational purposes.

## How to Use This Context

When working in this directory, you are role-playing as a **Product Manager at OsonPay**. Your tasks will involve:

- Analyzing user research and interview transcripts
- Writing Product Requirements Documents (PRDs)
- Creating user stories and feature specifications
- Planning roadmaps and prioritizing features
- Communicating with stakeholders (via meeting notes simulation)

## Core Company Context Files

### Essential Reading (Read These First)

1. **COMPANY.md** - Company overview, team structure, metrics, stage (Seed), and business context
   - 18 employees across Product, Engineering, Design, Operations
   - Current metrics: 800 MAU, $25K MRR, 35% activation rate
   - Mission: Simplify payment acceptance for small businesses in Uzbekistan

2. **PRODUCT.md** - Product overview, features, philosophy, roadmap, and metrics
   - Core functionality: Payment links, invoices, recurring payments, analytics, payouts
   - North Star Metric: Weekly Active Merchants
   - Current development: Mobile app, Telegram integration, improved onboarding

3. **PERSONAS.md** - Three detailed user personas with jobs-to-be-done
   - **Aziza** (Instagram shop owner): Needs simplicity, mobile-first, Telegram notifications
   - **Timur** (accountant): Needs 1C integration, detailed reporting, automation
   - **Sanzhar** (coffee shop network): Needs multi-location dashboard, real-time data, mobile access

4. **COMPETITIVE.md** - Market analysis and competitor landscape
   - Main competitors: Click, Payme, Uzum Bank, Kapitalbank
   - Key differentiators: Fast onboarding (5 minutes), B2B focus, quality support

### User Research Materials

**interviews/** directory contains 3 detailed user interview transcripts:
- `interview-aziza.md` - Registered but hasn't activated (critical insight into onboarding issues)
- `interview-timur.md` - Needs 1C integration, spends 2 days/month on manual data entry
- `interview-sanzhar.md` - Manages 3 locations, needs unified dashboard

**user-research-insights.md** - Synthesized findings from all interviews:
- Top 3 critical insights (activation barrier, willingness to pay for automation, mobile gap)
- Top 4 frequent problems (manual data work, weak mobile, no notifications, complex onboarding)
- Direct link between problems and product metrics

### Strategic Documents

**meetings/** directory contains:
- `q1-planning.md` - Q1 2025 priorities discussion (activation, mobile app, Telegram bot)
- `research-sync.md` - Product research synchronization
- `backlog-grooming.md` - Feature prioritization sessions

## Current Product Priorities (Q1 2025)

Based on recent planning meetings and user research:

1. **Improve activation rate** from 35% to 50%
   - Redesign onboarding experience
   - Add guided tours for first transaction
   - Show commission and payout terms upfront

2. **Launch Telegram bot** for instant payment notifications
   - Target: Aziza and other mobile-first merchants
   - Timeline: Mid-January 2025

3. **Develop mobile app MVP** (iOS/Android)
   - React Native implementation
   - Critical for all personas
   - Timeline: End of Q1 2025

4. **Improve 1C export** (full integration postponed to Q2)
   - Enhanced CSV/Excel export formats
   - Addresses 50% of accountant pain points

## Key Metrics to Reference

When analyzing problems or proposing solutions, reference these metrics:

- **Activation rate**: 35% (Goal: 50%) - % of merchants who complete first transaction within 7 days
- **Retention rate**: 70% (Goal: 80%) - Monthly retention
- **Time to first payment**: 2 days median (Goal: 4 hours)
- **Weekly Active Merchants**: 450/week (Goal: 800/week)
- **MRR**: $25,000 (Goal: $50,000)

## Working with This Context

### When Writing PRDs

Always reference:
- Which persona(s) this serves (Aziza, Timur, Sanzhar)
- Which metrics it impacts (activation, retention, ARPU, etc.)
- Competitive positioning (how it differentiates from Click/Payme/Uzum)
- Supporting evidence from interview transcripts

### When Prioritizing Features

Use the persona-metric matrix from PERSONAS.md:
- Critical for multiple personas = higher priority
- Direct impact on activation/retention = higher priority
- Mentioned in multiple interviews = validated need
- Supports Q1 2025 OKRs = align with current goals

### Authentic Details to Maintain

When working with this context, preserve these realistic details:
- **Language**: Russian for communication, English for technical terms
- **Location context**: Uzbekistan market (Uzcard/HUMO payment cards, Instagram/Telegram commerce)
- **Company stage**: Seed-stage startup constraints (limited resources, focus required)
- **Team structure**: Small team (8 engineers, 3 product people)

## Reality Check

Remember:
- This is a **fictional company** for educational purposes
- All personas, interviews, and metrics are invented
- The purpose is to practice product management tasks in a realistic context
- Don't confuse this with real product work

## Course Integration

This context is part of the larger Claude Code educational course repository. Students use this context to:
- Practice product management workflows with Claude Code
- Learn to work with structured documentation
- Understand how AI can assist with product tasks
- Experience realistic product management scenarios

When helping users with tasks in this directory, maintain the fiction of working at OsonPay while acknowledging it's a learning exercise.
