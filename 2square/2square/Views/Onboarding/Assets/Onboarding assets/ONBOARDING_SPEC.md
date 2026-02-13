# 2square Onboarding Specification v3.0 (Final)

> Last updated: 2026-02-12
> Status: IMPLEMENTED

---

## Flow Summary (8 slajdów)

| # | Slajd | Cel |
|---|-------|-----|
| 0 | Hero Welcome | Emocjonalny hook |
| 1 | Before/After | Problem/Solution |
| 2 | Quiz 1 - Goals | Personalizacja |
| 3 | Quiz 2 - Task Types | AI kategoryzacja |
| 4 | Brain Dump Demo | Pokazać voice AI |
| 5 | Triage Demo | Nauczyć 3 stanów |
| 6 | App Overview | Struktura aplikacji |
| 7 | Create Task + Pro | Aktywacja + upsell |

---

## Szczegóły slajdów

### Slajd 0: Hero Welcome
- Nagłówek: "Focus on ONE task"
- Podtytuł: "The honest productivity system. Max 5 tasks at a time."
- CTA: "Get Started" (czarny)

### Slajd 1: Before/After
- Nagłówek: "Tired of endless to-do lists?"
- Before: 5 tasks in progress + X
- After: 1 task in progress + ✓
- CTA: "Yes, show me how"

### Slajd 2: Quiz 1 - Goals
- Nagłówek: "What do you want to achieve?"
- Opcje (multi-select):
  - Quickly capture tasks via voice AI
  - Stop lying about progress
  - Auto track time for billing
  - Focus on 1-5 priorities daily
- CTA: "Next"

### Slajd 3: Quiz 2 - Task Types
- Nagłówek: "What tasks do you manage most?"
- Podtytuł: "This helps AI with auto-categorization"
- Opcje:
  - Work priorities (reports, meetings)
  - Personal (groceries, reminders)
  - Focus sessions with timer
- CTA: "Next"

### Slajd 4: Brain Dump Demo
- Nagłówek: "Dump your thoughts, we'll organize"
- Interaktywna animacja mikrofonu
- CTA: "Next"

### Slajd 5: Triage Demo
- Nagłówek: "Why Triage > Checkbox?"
- Podtytuł: "Life has 3 states, not 2. Only ONE in progress."
- Interaktywne checkboxy
- CTA: "Got it!"

### Slajd 6: App Overview
- Nagłówek: "Your app: 3 screens for focus"
- 3 ikony: Tasks, Notes, Settings
- Podtytuł: "Simple. No overwhelm."
- CTA: "Ready?"

### Slajd 7: Create First Task
- Nagłówek: "What's on your mind right now?"
- TextField z placeholder
- Pro Tease Banner (żółty): "Unlock Pro - Unlimited lists & custom themes"
- CTA: "Let's go!"
- Skip: "Skip for now"

---

## Design System

| Element | Wartość |
|---------|---------|
| Tło | #F5F7FA gradient |
| Karty | #FFFFFF + shadow |
| Tekst primary | #1A1A1A |
| Tekst secondary | #666666 |
| CTA | #000000 (czarny) |
| Accent | #007AFF |
| Success | #34C759 |
| Pro banner | #FFF8E1 |

---

## Keyboard Handling
- Toolbar z "Done" button
- Tap-to-dismiss
- dismissKeyboardAndProceed() przed nawigacją

---

## Czas: ~2-3 min (8 slajdów × ~20s)
