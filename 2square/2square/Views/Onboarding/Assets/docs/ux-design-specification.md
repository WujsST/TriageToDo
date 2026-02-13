---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]
inputDocuments:
- /Users/dawidstepien/Desktop/Project/[P1] - TriageToDo/docs/prd.md
- /Users/dawidstepien/Desktop/Project/[P1] - TriageToDo/docs/analysis/product-brief-TriageToDo-2025-12-03.md
- /Users/dawidstepien/Desktop/Project/[P1] - TriageToDo/docs/analysis/research/market-triagetodo-research-2025-12-03.md
- /Users/dawidstepien/Desktop/Project/[P1] - TriageToDo/docs/analysis/brainstorming-session-2025-12-02.md
workflowType: 'ux-design'
lastStep: 8
project_name: '[P1] - TriageToDo'
user_name: 'Dawid'
date: '2025-12-04'
enhancements_added: '2025-12-31'
enhancements_sections: ['3-way-toggle', 'brain-dump-history', 'brain-dump-detail', 'settings', 'diagonal-checkbox-timer', 'category-colors', 'enhanced-toolbar']
---

# UX Design Specification [P1] - TriageToDo

**Author:** Dawid
**Date:** 2025-12-04

---

<!-- UX design content will be appended sequentially through collaborative workflow steps -->

## Executive Summary

### Project Vision

Wizją TriageToDo jest stworzenie inteligentnego towarzysza produktywności, który wykracza poza proste listy zadań. Aplikacja ma być jak osobisty strateg, który pomaga użytkownikom zidentyfikować zadania o największym wpływie ("największy zysk"), jednocześnie oferując błyskawiczne, "minimalnie inwazyjne" przechwytywanie myśli za pomocą głosu. Całość opiera się na filozofii "uczciwej produktywności", gdzie system Triage (⬜ → ◧ → ◼) uniemożliwia samooszukiwanie się i promuje głębokie skupienie.

### Target Users

Projektujemy dla ambitnych, ale przytłoczonych profesjonalistów, którzy cenią sobie prostotę, ale potrzebują potężnych wyników. Są to osoby (jak Ty), które sfrustrowane są niekończącymi się listami zadań i "teatrem produktywności" (np. spędzaniem godzin na konfiguracji Notion). Oczekują narzędzia, które jest proste jak notatnik, ale daje im wgląd w realny postęp. Będą używać aplikacji głównie na iPhonie, często w biegu, w różnych, nie zawsze cichych środowiskach.

### Key Design Challenges

1.  **Nauka nowego nawyku:** Największym wyzwaniem jest szybkie i skuteczne nauczenie użytkowników nowego modelu mentalnego systemu Triage. Onboarding musi być interaktywny i błyskawiczny (cel: < 1 minuta), aby użytkownik od razu poczuł jego wartość.
2.  **Błyskawiczne przechwytywanie głosu:** Interfejs do nagrywania notatek głosowych musi być radykalnie prosty i dostępny jednym dotknięciem, aby można było go używać bez odrywania się od aktualnie wykonywanej czynności (jak prowadzenie auta czy spacer).
3.  **Balan_s_ między prostotą a kontrolą:** Główny przepływ pracy musi być absolutnie prosty i zautomatyzowany. Jednocześnie, funkcje drugorzędne, jak edycja kategorii, muszą być dostępne, ale nie mogą zaśmiecać głównego interfejsu.

### Design Opportunities

1.  **Moment "Aha!" z priorytetyzacją:** Mamy szansę stworzyć niezwykle satysfakcjonujące doświadczenie w momencie, gdy aplikacja pomoże użytkownikowi zidentyfikować i skupić się na tym jednym, najważniejszym zadaniu dnia.
2.  **Dotykowe sprzężenie zwrotne (Haptics):** Możemy użyć wibracji haptycznych, aby zmiany stanu w systemie Triage były odczuwalne i satysfakcjonujące, co wzmocni pozytywny nawyk.
3.  **"Niewidzialny" interfejs:** Projektując dla kontekstu "w biegu", możemy dążyć do interfejsu, który wymaga jak najmniej interakcji wizualnej, opierając się na głosie i prostych gestach.

## Core User Experience

### Defining Experience

Kluczowe doświadczenie TriageToDo opiera się na prostej, trzyetapowej pętli: **1. Nagraj → 2. Zatwierdź → 3. Wykonaj**. Celem jest przeprowadzenie użytkownika od chaotycznego strumienia myśli do skupionego działania w jak najmniejszej liczbie kroków. Cała interakcja musi być podporządkowana tej złotej ścieżce, minimalizując rozpraszacze.

### Platform Strategy

Zaczynamy od strategii **iOS-first**. Projekt będzie w pełni natywny dla ekosystemu Apple, aby wykorzystać jego mocne strony (Haptics, Live Activities) i spełnić oczekiwania użytkowników co do jakości i płynności. W przyszłości rozważany jest system Windows, ale na razie cała uwaga skupiona jest na iPhonie jako głównym urządzeniu.

### Effortless Interactions

Interakcje, które muszą być absolutnie bezwysiłkowe:
- **Rozpoczęcie nagrywania głosu:** Powinno być dostępne jednym kliknięciem z dowolnego miejsca w aplikacji.
- **Przetwarzanie głosu na zadania:** Użytkownik nie powinien nic robić; AI ma automatycznie analizować, wyciągać zadania i proponować kategorie.
- **Zatwierdzanie zadań:** Proces przeglądania i akceptowania zadań stworzonych przez AI musi być błyskawiczny.

### Critical Success Moments

- **Moment "Aha!":** Płynne, niemal magiczne przejście od chaotycznego zrzutu myśli do klarownej, priorytetyzowanej listy 1-5 zadań.
- **Poczucie sukcesu:** Zobaczenie "wyniku" lub wskaźnika "sygnału do szumu", który potwierdza, że użytkownik skupił się na zadaniach o wysokim wpływie.
- **Moment zniszczenia zaufania (do uniknięcia):** Błędne zrozumienie przez AI kluczowych szczegółów z nagrania lub techniczna awaria przerywająca nagrywanie.

### Experience Principles

1.  **Ukierunkowane Skupienie ponad Nieskończonym Wyborem:** Aplikacja aktywnie prowadzi użytkownika do zadań o największym wpływie, zamiast przytłaczać go listą.
2.  **Przechwytywanie bez Tarcia:** Przejście od myśli do zapisanego zadania musi być natychmiastowe i wymagać blisko zerowego wysiłku poznawczego.
3.  **Zaufanie przez Niezawodność:** Kluczowe funkcje (AI i nagrywanie) muszą działać bezbłędnie. To fundament zaufania użytkownika.
4.  **Prostota jest Szczytem Wyrafinowania:** Interfejs musi być bezwzględnie prosty. Opcje drugorzędne (jak edycja) muszą być dostępne, ale schowane przed głównym przepływem pracy.
## Desired Emotional Response

### Primary Emotional Goals

Głównym celem DoSquared jest wywołanie u użytkownika triady uczuć:
1.  **Lekkość (Lightness):** Uczucie uwolnienia od ciężaru niekończącej się listy zadań.
2.  **Radość (Joy):** Prawdziwa przyjemność płynąca z łatwości w utrzymywaniu skupienia i kończeniu zadań.
3.  **Kontrola (Control):** Poczucie panowania nad swoim czasem, które jest źródłem spokoju i satysfakcji.

### Emotional Journey Mapping

- **Onboarding:** Użytkownik jest witany jako "Partner we wzroście" lub "Lider". Pierwsze wrażenie ma być inspirujące i pełne szacunku, nadając ton całej relacji z aplikacją.
- **Core Action (Triage Click):** Każde kliknięcie kwadratu (⬜ → ◧ → ◼) ma być prostym, ale niezwykle satysfakcjonującym aktem, potwierdzonym przez dotyk (haptics) i subtelną animację.
- **AI Error Handling:** Moment pomyłki AI nie jest frustracją, lecz okazją do zademonstrowania **bezwysiłkowej kontroli**. Użytkownik koryguje błędy przez intuicyjne przeciąganie i upuszczanie (drag-and-drop), co wzmacnia jego poczucie bycia ostateczną instancją i buduje zaufanie do systemu.

### Micro-Emotions

- **Zaufanie > Sceptycyzm:** Niezawodność AI i transparentny proces korekty błędów budują głębokie zaufanie.
- **Pewność Siebie > Dezorientacja:** Prosty onboarding i intuicyjne gesty sprawiają, że użytkownik od razu czuje się pewnie.
- **Spokój > Niepokój:** Ograniczenie listy do 1-5 zadań i jasny system Triage eliminują niepokój związany z przytłoczeniem.

### Emotional Design Principles

1.  **Projektuj dla "Lekkości":** Każdą funkcję i interakcję należy oceniać przez pryzmat: "Czy to dodaje użytkownikowi ciężaru, czy go uwalnia?".
2.  **Zamieniaj Frustrację w Kontrolę:** Potencjalne punkty tarcia (jak błąd AI) muszą być przekształcone w satysfakcjonujące momenty, w których użytkownik bez wysiłku przejmuje kontrolę.
3.  **Celebruj Postęp, a nie tylko Ukończenie:** Interfejs powinien celebrować nie tylko finalne odhaczenie zadania (◼), ale także świadomą decyzję o jego rozpoczęciu (◧).
## Visual Design Foundation

### Color System

-   **Główny Kolor Tła:** Czysta biel (np. `#FFFFFF` lub bardzo delikatny off-white), aby podkreślić przejrzystość i lekkość.
-   **Kolor Akcentujący:** Głęboki turkusowo-zielony (`#00745E`), wybrany przez użytkownika, będzie używany do wyróżniania kluczowych akcji, wskaźników postępu (np. w systemie Triage) i elementów interaktywnych.
-   **Semantyczne Mapowanie Kolorów:** Kolory będą miały jasno zdefiniowane role (np. success, warning, error, primary action), aby zapewnić spójność.
-   **Dostępność:** Zapewnimy wysoki kontrast tekstowy dla wszystkich elementów, aby spełnić standardy WCAG.

### Typography System

-   **Cel:** Czytelność, nowoczesność i wspieranie aspiracyjnego tonu DoSquared.
-   **Podstawowa czcionka (domyślna):** Nowoczesny, geometryczny bezszeryfowy krój, np. w stylu **Satoshi** (lub podobny), idealny dla nagłówków i elementów UI, wspierający poczucie nowoczesności i precyzji.
-   **Opcjonalna czcionka (Premium):** Wysokiej jakości krój szeryfowy, oferujący bardziej elegancki i tradycyjny wygląd dla tych, którzy preferują taki styl.
-   **Opcjonalna czcionka (Systemowa):** Natywna czcionka systemowa Apple (SF Pro), gwarantująca maksymalną wydajność i natywne odczucia.
-   **Skala Typograficzna:** Zostanie ustalona spójna hierarchia nagłówków, tekstu głównego i etykiet, z jasno zdefiniowanymi rozmiarami i wagami dla optymalnej czytelności na urządzeniach mobilnych.

### Spacing & Layout Foundation

-   **Filozofia:** Układ **przewiewny i przestronny**, z dużą ilością białej przestrzeni. Cel: redukcja szumu wizualnego, promowanie spokoju, skupienia i podkreślenie "lekkości" doświadczenia.
-   **System Siatki:** Będzie wykorzystywany konsekwentny system siatki (np. oparty na 8pt), aby zapewnić spójne odstępy i wyrównanie elementów.
-   **Odstępy między Elementami:** Wszelkie komponenty i bloki treści będą rozdzielone w sposób, który zapewnia komfort wizualny, zapobiegając wrażeniu zagęszczenia.

### Accessibility Considerations

-   **Kontrast:** Wszystkie połączenia kolorystyczne tekstu i tła będą spełniać wymagania WCAG 2.1 AA (min. 4.5:1).
-   **Dynamic Type:** Aplikacja będzie wspierać dynamiczne skalowanie tekstu, aby użytkownicy mogli dostosować rozmiar czcionki do swoich potrzeb.
-   **Jasna Hierarchia:** Struktura nagłówków i wizualna hierarchia będą intuicyjne dla użytkowników technologii wspomagających.
## Design Direction Decision

### Design Directions Explored

Przeanalizowaliśmy 6 różnych kierunków wizualnych, od minimalistycznych, przez karciane, aż po edytorialne. Kluczowa informacja zwrotna od interesariusza (Ciebie) wskazała na preferencję dla kierunków, które najwierniej oddają ideę interakcji z kwadratami Triage, jednocześnie krytykując odejście od tej mechaniki w niektórych propozycjach.

### Chosen Direction & Key UI Components

Nasz ostateczny kierunek projektowy to hybryda, która łączy najlepsze elementy z kilku propozycji, z kluczowymi modyfikacjami:

-   **Fundament Wizualny:** Bierzemy czystość i prostotę z **Kierunku #1 (The Minimalist)**.
-   **Czcionka i Charakter:** Zachowujemy opcję użycia eleganckiej czcionki szeryfowej z **Kierunku #4 (The Playful Serif)** jako motywu premium, z domyślną czystą czcionką bezszeryfową, która została dobrze przyjęta.
-   **Układ:** Kluczowe 3-5 zadań na ekranie głównym zostanie **wyśrodkowane w pionie**, aby stworzyć bardziej zbalansowany i skupiony widok.
-   **Motyw Dodatkowy:** Styl z **Kierunku #6 (The Magazine)**, oparty głównie na typografii, zostanie zachowany jako inspiracja dla przyszłego, alternatywnego motywu premium.

#### Key Functional UI Components:
-   **Główna Nawigacja:** Dostęp do menu bocznego będzie realizowany przez minimalistyczną ikonę na ekranie głównym. Menu to będzie zawierać dostęp do **Archiwum Notatek** (przegląd wszystkich transkrypcji) oraz **Ustawień**.
-   **Edycja Listy Głównej:** Użytkownik będzie mógł edytować (zmieniać kolejność, usuwać) swoje 1-5 fokusowych zadań bezpośrednio na ekranie głównym za pomocą intuicyjego gestu, np. **dłuższego przytrzymania** (long press).

### Design Rationale & Key Modifications

-   **Innowacyjna Mechanika Kwadratu:** Centralnym punktem interakcji będzie niestandardowy komponent kwadratu, który będzie animowany **po przekątnej**. Pierwsze kliknięcie wypełnia połowę kwadratu, tworząc trójkąt (◩), a drugie dopełnia go do pełnego kwadratu (◼).
-   **Ikona Zamiast Emoji:** Pływający przycisk akcji (FAB) do nagrywania głosu będzie zawierał **wektorową ikonę mikrofonu** w kolorze akcentującym (`#00745E`), aby zachować spójność wizualną.
-   **Spójność z Zasadami:** Wybrany kierunek w pełni realizuje nasze zasady "lekkości", "prostoty" i "przewiewnego układu", jednocześnie tworząc unikalne, satysfakcjonujące doświadczenie zgodne z marką DoSquared.

---

## Feature Enhancements Specification

**Date Added:** 2025-12-31
**Purpose:** Dedicated section for new feature UX designs and navigation improvements

This section contains detailed UX specifications for feature enhancements and new screens identified during development iteration. Each feature is designed to maintain the app's core principles of minimalism, clarity, and effortless interaction.

### 1. Three-Way Toggle Navigation System

**User Need:**
Użytkownik potrzebuje szybkiego dostępu do trzech głównych trybów pracy (Focus Tasks, Brain Dump, Prioritize) bez opuszczania głównego ekranu. Obecna nawigacja z oddzielnymi ekranami tworzy tarcie i zmusza do wielokrotnego przechodzenia między widokami.

**Design Approach:**
Zaimplementujemy **3-way segmented toggle** jako główny element nawigacyjny, umieszczony u dołu ekranu (zastępując obecny 2-way toggle między Focus a Brain Dump).

**Layout & Positioning:**
```
┌─────────────────────────────────┐
│     Top Toolbar (icons)         │
├─────────────────────────────────┤
│                                 │
│                                 │
│      Content Area               │
│      (Focus/Brain/Prioritize)   │
│                                 │
│                                 │
├─────────────────────────────────┤
│  [Focus] [Brain Dump] [Prioritize] │  ← 3-way toggle
└─────────────────────────────────┘
```

**Visual Specifications:**
- **Container:** Rounded rectangle (30pt corner radius), light gray background `Color(white: 0.95)`
- **Segments:** 3 równe części, każda z ikoną + opcjonalnie tekstem
- **Active State:** Niebieski `Color.blue` rounded pill, white icon/text
- **Inactive State:** Gray icon/text `Color.gray`
- **Icons:**
  - Focus: `checkmark.circle` (SF Symbol)
  - Brain Dump: `mic.fill` (SF Symbol)
  - Prioritize: `star.fill` (SF Symbol)
- **Padding:** 4pt wewnętrzny padding kontenera, 14pt vertical padding segmentów
- **Margins:** 20pt horizontal, 20pt bottom

**Interactions:**
- **Tap:** Natychmiastowa zmiana widoku z subtelną animacją slide (0.25s ease)
- **Haptics:** Light impact feedback przy zmianie segmentu
- **Persist State:** Zapamiętaj ostatnio wybrany segment między sesjami

**Implementation Notes:**
- Wykorzystaj istniejący `HomeTab` enum, dodaj `.prioritize` case
- Główny `VStack` z `TabView` sterowanym przez `selectedTab`
- Unikalna nowość: 3 równe segmenty zamiast standardowych 2

---

### 2. Brain Dump History List Screen

**User Need:**
Użytkownik musi mieć dostęp do wszystkich swoich zapisanych brain dump notatek, aby móc:
- Przeglądać historię swoich myśli
- Wracać do starszych notatek
- Usuwać niepotrzebne wpisy
- Sortować po czasie

**Design Approach:**
Dedykowany **History List Screen** dostępny z górnego toolbara (nowa ikona) lub opcjonalnie jako 4th segment toggle (do rozważenia). Lista w stylu iOS Mail - czysta, skanowalna, z gestami swipe.

**Access Point:**
**Opcja A (preferowana):** Dodaj ikonę `doc.text.fill` do top toolbara obok `chart.bar` i `star`
**Opcja B:** Rozszerz toggle do 4 segmentów (może być za ciasno)

**List Item Design:**
```
┌─────────────────────────────────────────┐
│ 📝 Brain Dump Title/Preview             │
│    Dec 31, 2024 • 14:32                 │  ← Date/time secondary text
│    3 tasks extracted • Work, Personal   │  ← AI metadata
└─────────────────────────────────────────┘
```

**Visual Specifications:**
- **List Style:** iOS-native `List` z `listStyle(.plain)`
- **Item Height:** Dynamic, ~80-100pt
- **Preview Text:** First 60-80 characters of note, gray color `.secondary`
- **Timestamp:** Relative time formatting ("2 hours ago", "Yesterday", "Dec 30")
- **Separator:** Subtle 1px divider między items
- **Empty State:**
  ```
  No Brain Dumps Yet
  Start capturing your thoughts with the mic button
  ```

**Sorting & Filtering:**
- **Default Sort:** Newest first (reverse chronological)
- **Filter Button:** Toolbar button z ikoną `line.3.horizontal.decrease.circle`
- **Filter Options Sheet:**
  - Sort by: Newest First / Oldest First
  - Filter by: All / Last 7 Days / Last 30 Days
  - Close button

**Swipe Gestures:**
- **Swipe Right (trailing):** Red `trash.fill` button → Delete confirmation
- **Confirmation Alert:**
  ```
  Delete Brain Dump?
  This action cannot be undone.
  [Cancel] [Delete]
  ```

**Interactions:**
- **Tap Item:** Navigate to Brain Dump Detail View (push navigation)
- **Pull to Refresh:** Reload list from database
- **Haptics:** Light impact on delete

**Empty List State:**
- Center-aligned VStack
- Icon `doc.text` in gray
- "No Brain Dumps Yet" title
- "Start capturing..." subtitle

---

### 3. Brain Dump Detail View

**User Need:**
Gdy użytkownik otwiera zapisany brain dump, potrzebuje:
- Odczytać pełną treść notatki
- Edytować tekst jeśli zauważył błąd
- Zobaczyć jakie taski AI wyciągnęło z tej notatki
- Zrozumieć kontekst: kiedy, jak długo, etc.

**Design Approach:**
**Dwusekcyjny scroll view:** Górna sekcja z edytowalną notatką, dolna sekcja z "AI Extracted Tasks" jako read-only lista.

**Screen Layout:**
```
┌─────────────────────────────────────┐
│  < Back        Brain Dump      [Edit]│  ← Navigation bar
├─────────────────────────────────────┤
│                                     │
│  📅 Dec 31, 2024 14:32              │  ← Metadata header
│  🎤 Voice • 2min 34s                │
│                                     │
├─────────────────────────────────────┤
│  Original Note                      │  ← Section header
│  ┌─────────────────────────────┐   │
│  │ Need to call John about     │   │  ← TextEditor (editable)
│  │ the project deadline...     │   │
│  │ Also schedule dentist...    │   │
│  └─────────────────────────────┘   │
│                                     │
├─────────────────────────────────────┤
│  AI Extracted Tasks (3)             │  ← Section header
│                                     │
│  ✓ Call John - project deadline     │  ← Task 1
│    Category: Work                   │
│                                     │
│  ✓ Schedule dentist appointment     │  ← Task 2
│    Category: Health                 │
│                                     │
└─────────────────────────────────────┘
```

**Visual Specifications:**

**Header Metadata:**
- **Date:** Relative + absolute (`Today 14:32` lub `Dec 30, 2024`)
- **Input Type Icon:** `mic.fill` for voice, `text.alignleft` for text
- **Duration/Length:** For voice show duration, for text show char count
- **Background:** Light gray `.systemGray6`
- **Padding:** 16pt all sides

**Original Note Section:**
- **View Mode:** TextEditor disabled, gray border, white background
- **Edit Mode:** TextEditor enabled, blue border, white background
- **Minimum Height:** 200pt
- **Font:** System body, 16pt
- **Edit Button:** Trailing nav bar button, toggles edit mode
- **Save:** Auto-save on edit mode exit (back navigation)

**AI Extracted Tasks Section:**
- **Section Header:** Bold, 18pt, padding top 24pt
- **Task Count:** Show `(3)` next to header
- **Task Item:**
  - Checkmark icon `checkmark.circle.fill` in category color
  - Task title in body font
  - Category label below in small gray text
  - 16pt padding vertical between tasks
- **Empty State:** "No tasks extracted" gray text if AI found nothing

**Category Colors:**
- **Work:** Blue `Color.blue`
- **Personal:** Green `Color.green`
- **Health:** Red/Pink `Color.red`

**Interactions:**
- **Edit Button:** Toggle between view/edit mode
- **Back Navigation:** Save changes (if any) before pop
- **Task Tap:** No action (read-only), or optionally open that task in Focus view
- **Long Press on Task:** Option to remove from extracted list

---

### 4. Settings Screen

**User Need:**
Użytkownik musi mieć możliwość personalizacji aplikacji:
- Zmienić język interfejsu (Polski/English)
- Wybrać motyw kolorystyczny (Light/Dark/System)
- Zarządzać integracjami (Google Calendar)
- Dostęp do About/Help/Privacy Policy

**Design Approach:**
Standardowy iOS **Settings Screen** z grupowaną listą (`Form` w SwiftUI), dostępny z top toolbar icon (gear).

**Access Point:**
Ikona `gear` w top toolbar (rightmost position)

**Settings Groups:**

**1. Appearance**
```
┌─────────────────────────────────┐
│ APPEARANCE                      │
├─────────────────────────────────┤
│ Language         Polski      >  │
│ Theme            System      >  │
│ Accent Color     Turquoise   >  │
└─────────────────────────────────┘
```

**2. Integrations**
```
┌─────────────────────────────────┐
│ INTEGRATIONS                    │
├─────────────────────────────────┤
│ Google Calendar  [Connect]      │
│ iCloud Sync      [Toggle ON]    │
└─────────────────────────────────┘
```

**3. Notifications**
```
┌─────────────────────────────────┐
│ NOTIFICATIONS                   │
├─────────────────────────────────┤
│ Daily Reminder   [Toggle ON]    │
│ Reminder Time    09:00       >  │
└─────────────────────────────────┘
```

**4. Account & Data**
```
┌─────────────────────────────────┐
│ ACCOUNT & DATA                  │
├─────────────────────────────────┤
│ Subscription     Pro         >  │
│ Export Data                  >  │
│ Clear All Data               >  │
└─────────────────────────────────┘
```

**5. About**
```
┌─────────────────────────────────┐
│ ABOUT                           │
├─────────────────────────────────┤
│ Version          1.0.0          │
│ Privacy Policy               >  │
│ Terms of Service             >  │
│ Contact Support              >  │
└─────────────────────────────────┘
```

**Detail Screens:**

**Language Picker:**
- Radio button list: `[ ] Polski` `[✓] English`
- Apply immediately on selection

**Theme Picker:**
- Radio buttons: `Light` `Dark` `System`
- Live preview update

**Google Calendar Integration:**
- OAuth flow button
- Connection status indicator
- Disconnect option if connected

**Visual Specifications:**
- Use native `Form` with `listStyle(.insetGrouped)`
- Standard iOS settings aesthetics
- Disclosure indicators `>` for navigation
- Toggle switches for boolean settings

---

### 5. Diagonal Triage Checkbox Enhancement

**User Need:**
Checkbox potrzebuje:
- Wyraźnego stanu "in progress" (half-filled diagonal)
- Automatycznego startu timera przy przejściu do "in progress"
- Wizualnego feedbacku że timer działa

**Design Approach:**
Wykorzystać istniejący `DiagonalTriageCheckbox` component, ale **wzmocnić** wizualizację i dodać timer integration.

**Three States Visual:**

**State 1: Empty (⬜)**
- Empty square outline
- 2pt border, gray color
- 44x44pt tap target

**State 2: In Progress (◧)**
- Diagonal fill (bottom-left to top-right triangle)
- Blue fill color
- **NEW:** Pulsing animation (subtle scale 1.0 → 1.05 → 1.0, 2s loop)
- **NEW:** Timer badge overlay (top-right corner)

**State 3: Completed (◼)**
- Full fill, green color
- Strikethrough on task text
- Checkmark icon overlay

**Timer Integration:**

**Timer Badge Design:**
```
┌─────────┐
│ ◧  [05:23] │  ← Timer badge top-right
└─────────┘
```

**Timer Badge Specs:**
- Position: Absolute, top-right corner of card
- Background: Semi-transparent black `Color.black.opacity(0.7)`
- Text: White monospace font, 12pt
- Padding: 4pt horizontal, 2pt vertical
- Corner radius: 4pt

**Auto-Start Timer:**
- On tap: ⬜ → ◧ triggers `timeTrackingService.startTimer(taskId)`
- Timer updates every second
- Badge shows `MM:SS` format

**Haptics:**
- ⬜ → ◧: Medium impact
- ◧ → ◼: Success notification haptic
- Pulsing animation reinforces "active work" state

**Implementation Notes:**
- Update existing `DiagonalTriageCheckbox.swift`
- Add `@ObservedObject var timeTrackingService` parameter
- Conditional timer badge overlay when state == `.inProgress`

---

### 6. Category Color System

**User Need:**
Taski z różnych kategorii muszą być **natychmiastowo rozróżnialne** wzrokowo, bez czytania tekstu. Kolory pomagają w szybkim skanowaniu listy.

**Design Approach:**
Przypisać każdej kategorii (Work, Personal, Health) **dedykowany kolor** używany konsekwentnie w całej aplikacji.

**Color Mapping:**

**Work (Praca)**
- Primary: Blue `Color.blue` (#007AFF iOS system)
- Usage: Task card left border (4pt), checkbox fill, category badge

**Personal (Osobiste)**
- Primary: Green `Color.green` (#34C759 iOS system)
- Usage: Task card left border, checkbox fill, category badge

**Health (Zdrowie)**
- Primary: Red/Pink `Color.red` (#FF3B30 iOS system)
- Usage: Task card left border, checkbox fill, category badge

**Visual Application:**

**In Focus Task Card:**
```
┌─────────────────────────────────┐
│ ◧  Call dentist                 │
│    Health                       │  ← Category badge (red bg)
│    [05:23]                      │
└─────────────────────────────────┘
  ↑
  Red 4pt left border
```

**In Brain Dump Detail:**
```
✓ Schedule dentist appointment
  Health  ← Red badge
```

**In Prioritize List:**
```
┌─────────────────────────────────┐
│ ⬜ Finish report                │
│    Work                         │  ← Blue badge
└─────────────────────────────────┘
  ↑
  Blue 4pt left border
```

**Badge Specifications:**
- Background: Category color at 20% opacity
- Text: Category name in category color (full opacity)
- Font: Caption, 12pt, medium weight
- Padding: 4pt horizontal, 2pt vertical
- Corner radius: 4pt

**Accessibility:**
- Nie polegamy TYLKO na kolorze - zawsze pokazujemy text label
- High contrast mode: zwiększ opacity do 100% background
- Dodatkowa ikona opcjonalna (💼 Work, 👤 Personal, ❤️ Health)

**Theme Variants:**
- Light mode: Użyj standard iOS colors
- Dark mode: Użyj iOS dark mode equivalents (auto-adjusts)

---

### 7. Enhanced Top Toolbar

**Updated Icon Set:**

Z uwagi na nowe funkcjonalności, top toolbar wymaga rozszerzenia:

```
[📊 Stats] [⭐ Prioritize] [📝 History] [⚙️ Settings]
```

**Icon Specifications:**
- Size: 24pt SF Symbols
- Color: Black (light mode), White (dark mode)
- Spacing: 20pt horizontal padding, 8pt vertical
- Tap target: 44x44pt minimum

**Navigation Mapping:**
- `chart.bar` → Stats View
- `star` → Prioritize View (może być redundant z toggle?)
- `doc.text` → Brain Dump History List
- `gear` → Settings Screen

**Consideration:**
Jeśli `Prioritize` jest dostępny przez 3-way toggle, możemy usunąć `star` icon z toolbara aby zachować minimalizm. **Do decyzji!**

---

### Implementation Priority

**Phase 1 (Critical):**
1. ✅ 3-Way Toggle Navigation - fundament nowej struktury
2. ✅ Brain Dump History List - kluczowa missing feature
3. ✅ Category Color System - natychmiastowa użyteczność

**Phase 2 (Important):**
4. ✅ Brain Dump Detail View - dopełnia history
5. ✅ Diagonal Checkbox Timer - wzmacnia core feature

**Phase 3 (Nice-to-Have):**
6. ✅ Settings Screen - personalizacja
7. ⏳ Google Calendar integration - może być post-MVP

---

### Design Validation Checklist

Przed implementacją każdego feature, weryfikuj:

- [ ] Czy zachowuje minimalizm?
- [ ] Czy wymaga max 1-2 taps do osiągnięcia celu?
- [ ] Czy jest dostępny dla users z disabilities?
- [ ] Czy używa spójnych kolorów/typografii z system foundation?
- [ ] Czy ma odpowiednie haptic feedback?
- [ ] Czy działa offline (gdzie możliwe)?

---

**End of Feature Enhancements Specification**