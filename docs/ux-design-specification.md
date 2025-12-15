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