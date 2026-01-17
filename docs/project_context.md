---
project_name: '[P1] - TriageToDo'
user_name: 'Dawid'
date: '2025-12-13'
sections_completed: ['technology_stack', 'language_specific_rules', 'framework_specific_rules', 'testing_rules', 'code_quality_style_rules', 'development_workflow_rules', 'critical_dont_miss_rules']
status: 'complete'
rule_count: 7
optimized_for_llm: true
---

# Project Context for AI Agents

_This file contains critical rules and patterns that AI agents must follow when implementing code in this project. Focus on unobvious details that agents might otherwise miss._

---/

## Technology Stack & Versions

**Core Technologies:**
- **Język programowania:** Swift
- **UI Framework:** SwiftUI
- **IDE:** Xcode
- **Backend & Baza Danych:** Supabase (PostgreSQL)
- **Komunikacja z Backendem:** Supabase SDK
- **Komunikacja z AI:** Supabase Edge Functions (TypeScript/JavaScript)
- **Modele AI:** OpenAI Whisper, OpenAI GPT-4
- **CI/CD:** Xcode Cloud
- **Monetyzacja:** StoreKit 2
- **Lokalna persystencja:** Core Data

**Ważne uwagi dotyczące wersji:**
- **iOS:** Celujemy w iOS 16+.
- **Swift/Xcode:** Należy zawsze używać najnowszych stabilnych wersji.
- **Supabase Client SDK (Swift):** Zawsze używać najnowszej stabilnej wersji.
- **API OpenAI (Whisper/GPT-4)::** Architektura opiera się na obecnych wersjach. Zmiany na przyszłe wersje (np. GPT-5.1) wymagają ponownej oceny i aktualizacji PRD.

## Critical Implementation Rules

### Language-Specific Rules (Swift)

*   **Optional Handling:** Prefer safe unwrapping (`if let`, `guard let`, `??`). Avoid force-unwrapping (`!`) unless absolutely certain and justified with a comment.
*   **Error Handling:** Use Swift's `Error` protocol, `do-catch` blocks, and `throws`/`rethrows`. Define custom `Error` types for domain-specific errors.
*   **Concurrency:** Prefer `async/await` (structured concurrency) over completion handlers. Use `TaskGroup` for concurrent operations.
*   **Value Types vs. Reference Types:** Prefer `struct` over `class` for data models. Use `class` for shared state (`ObservableObject`), protocols, or when explicit reference semantics are required.
*   **Protocols:** Use protocols to define interfaces and enforce contracts, promoting loose coupling and testability.
*   **Naming Conventions:** Adhere to Apple's Swift API Design Guidelines (`camelCase` for functions/variables, `PascalCase` for types).

### Framework-Specific Rules (SwiftUI/MVVM)

*   **Widoki (Views):** Widoki powinny być lekkie i zawierać minimalną logikę. Odpowiedzialne są tylko za wyświetlanie danych z ViewModelu i przekazywanie do niego akcji użytkownika.
*   **ViewModels:** Klasy `ObservableObject` używające `@Published` do eksponowania stanu. Zawierają logikę prezentacji, walidację i wywołują serwisy. Nie powinny mieć wiedzy o widoku.
*   **Serwisy (Services):** Obsługują logikę biznesową, wywołania API i trwałość danych. Są wstrzykiwane do ViewModeli.
*   **Zarządzanie stanem (State Management):**
    *   `@State`: Do lokalnego stanu widoku.
    *   `@StateObject`: Do tworzenia i posiadania ViewModelu.
    *   `@ObservedObject`: Do obserwowania ViewModelu, którego właścicielem jest widok nadrzędny.
    *   `@EnvironmentObject`: Do wstrzykiwania współdzielonego stanu w hierarchii widoków.
*   **Nawigacja:** Używaj `NavigationStack` do nawigacji hierarchicznej i `sheet`/`fullScreenCover` do prezentacji modalnych.
*   **Wydajność:** Używaj `LazyVStack` i `LazyHStack` dla długich list. Unikaj niepotrzebnych re-renderów.

### Testing Rules

*   **Organizacja Testów:**
    *   **Testy jednostkowe:** Mogą być umieszczone obok testowanego kodu (`MyViewModel+Tests.swift`) lub w folderze `2squareTests`, odzwierciedlającym strukturę folderów głównej aplikacji.
    *   **Testy integracyjne i UI:** Powinny być wyraźnie oddzielone w dedykowanych folderach (np. `2squareUITests`).
*   **Mockowanie:**
    *   **Protokoły dla zależności:** Używaj protokołów do definiowania zależności (serwisów, repozytoriów), aby łatwo tworzyć ich "makiety" (mocki) w testach jednostkowych.
    *   **Unikaj prawdziwych zależności:** Testy jednostkowe nie powinny łączyć się z prawdziwą siecią, bazą danych czy usługami zewnętrznymi.
*   **Pokrycie Testami:**
    *   **Wysoki poziom:** Dążymy do wysokiego pokrycia testami jednostkowymi (np. ponad 80%) dla krytycznej logiki aplikacji (system Triage, śledzenie czasu, logika biznesowa w ViewModelach i Serwisach).
*   **Rodzaje Testów:**
    *   **Testy jednostkowe:** Skupiają się na testowaniu pojedynczych komponentów (ViewModel, Serwisów, Modeli) w izolacji. Muszą być szybkie i niezależne.
    *   **Testy integracyjne:** Sprawdzają interakcję między kilkoma komponentami (np. ViewModel komunikujący się z Serwisem).
    *   **Testy UI (Interfejsu Użytkownika):** Używają frameworka `XCTest` do testowania przepływów użytkownika na rzeczywistym interfejsie. Skupiaj się na kluczowych ścieżkach użytkownika (np. logowanie, tworzenie zadań, przepływ Triage).
*   **Nazewnictwo Testów:** Metody testowe powinny być opisowe i przestrzegać konwencji `test_Scenariusz_OczekiwaneZachowanie`.

### Code Quality & Style Rules

*   **Formatowanie Kodu:**
    *   **Konsekwentność:** Przestrzegaj standardowych wytycznych Swift dotyczących formatowania (np. wcięcia 4 spacje, konsekwentne odstępy, łamanie linii).
    *   **Narzędzia:** Używaj wbudowanego formatowania Xcode lub narzędzia SwiftFormat, aby automatycznie utrzymywać styl.
*   **Konwencje Nazewnictwa:**
    *   **Wytyczne Apple:** Ściśle przestrzegaj wytycznych Apple dotyczących projektowania API w Swift.
    *   **Jasność i opisowość:** Używaj jasnych, opisowych i jednoznacznych nazw dla wszystkich typów, funkcji i zmiennych. Unikaj skrótów, chyba że są powszechnie zrozumiałe.
*   **Dokumentacja:**
    *   **DocC:** Wszystkie publiczne typy, funkcje i właściwości powinny mieć komentarze dokumentacyjne w stylu DocC.
    *   **Cel:** Dokumentacja powinna wyjaśniać, *dlaczego* dany kod istnieje lub co robi, jego cel, parametry i wartości zwracane. Skup się na intencji, nie tylko na implementacji.
*   **Czytelność:**
    *   **Przejrzysty kod:** Pisz kod, który jest jasny, zwięzły i sam się dokumentuje.
    *   **Unikaj złożoności:** Unikaj zbyt złożonej logiki lub głęboko zagnieżdżonych struktur (np. więcej niż 3-4 poziomy zagnieżdżenia). Dziel duże funkcje na mniejsze, skoncentrowane na jednym zadaniu.
*   **Interfejs użytkownika do obsługi błędów:**
    *   **Przyjazne komunikaty:** Komunikaty o błędach dla użytkownika powinny być zrozumiałe, przetłumaczone i zawierać praktyczne porady (np. "Sprawdź połączenie z internetem" zamiast "Błąd sieci 404").
*   **Dostępność (Accessibility):**
    *   **Etykiety VoiceOver:** Upewnij się, że wszystkie elementy interfejsu mają odpowiednie etykiety, wartości i wskazówki dla użytkowników VoiceOver. Projektuj z myślą o dynamicznym rozmiarze tekstu.
*   **Brak "Magicznych" Liczb/Tekstów:**
    *   **Stałe:** Używaj nazwanych stałych, enumów lub statycznych właściwości zamiast "twardo zakodowanych" wartości (np. `Constants.apiBaseUrl`, `ErrorType.invalidInput`, `AppConfig.maxTaskLimit`).
*   **Modułowość:**
    *   **Single Responsibility Principle:** Komponenty powinny być małe, skoncentrowane na jednym zadaniu i luźno powiązane. Każdy moduł/plik powinien mieć jedną, jasno określoną odpowiedzialność.
*   **`private` / `fileprivate`:**
    *   **Ograniczaj widoczność:** Ograniczaj widoczność wewnętrznych komponentów, używając `private` lub `fileprivate`, aby hermetyzować szczegóły implementacji.

### Development Workflow Rules

*   **Strategia Gałęzi (Branching Strategy):**
    *   **"Feature-branch workflow":** Wszystkie nowe funkcje lub poprawki błędów powinny być tworzone na osobnej gałęzi, która wywodzi się z gałęzi `main`.
    *   **Nazwy gałęzi:** Powinny być opisowe (np. `feature/login-screen`, `bugfix/crash-on-startup`).
*   **Pull Requesty (PRs):**
    *   **Proces recenzji:** Wszystkie zmiany w kodzie muszą przejść przez proces recenzji Pull Request (PR).
    *   **Opis PR:** PRy powinny zawierać jasny opis zmian, link do odpowiednich zadań/problemów (jeśli używany jest system śledzenia zadań) i muszą przejść wszystkie zautomatyzowane testy CI.
*   **Wiadomości Commitów (Commit Messages):**
    *   **Format "Conventional Commits":** Stosuj format konwencjonalnych wiadomości commitów (np. `feat: dodaj nowy ekran logowania`, `fix: popraw literówkę w szczegółach zadania`, `chore: zaktualizuj zależności`). Pomaga to w automatycznym generowaniu changelogów i szybkim zrozumieniu zmian.
*   **Kontrola Wersji (Git):**
    *   **Małe, atomowe zmiany:** Używaj Git do kontroli wersji. Regularnie commituj małe, atomowe zmiany z opisowymi wiadomościami.
    *   **Unikaj WIP:** Unikaj commitowania kodu, który jest w trakcie pracy (Work In Progress).
    *   **Rebase:** Przed scaleniem gałęzi funkcji z `main` wykonaj operację rebase, aby zachować czystą historię zmian.
*   **CI/CD (Xcode Cloud):**
    *   **Automatyczne testy:** Wszystkie zmiany wypchnięte do gałęzi funkcji automatycznie uruchomią budowanie i testowanie w Xcode Cloud.
    *   **Dystrybucja:** Scalenie z `main` uruchomi budowanie w celu dystrybucji (TestFlight, App Store). Upewnij się, że wszystkie testy CI przeszły pomyślnie przed scaleniem.
*   **Lokalny Rozwój:**
    *   **Budowanie i uruchamianie:** Przed wypchnięciem zmian upewnij się, że projekt buduje się i uruchamia lokalnie bez błędów i ostrzeżeń. Uruchom testy lokalne.
    *   **Ostrzeżenia:** Rozwiąż wszystkie ostrzeżenia kompilatora.
*   **Zarządzanie Zależnościami:**
    *   **Swift Package Manager (SPM):** Używaj Swift Package Manager do zarządzania wszystkimi zewnętrznymi zależnościami projektu.

### Critical Don't-Miss Rules

*   **Antywzorzec Bezpieczeństwa: Osadzanie kluczy API w kodzie klienta:**
    *   **NIGDY** nie umieszczaj kluczy API (zwłaszcza kluczy OpenAI, czy `service_role` Supabase) bezpośrednio w kodzie iOS.
    *   Wszystkie wywołania API wymagające kluczy muszą przechodzić przez bezpieczne **Supabase Edge Functions**.
*   **Antywzorzec Bezpieczeństwa: Niewystarczająca autoryzacja:**
    *   **Zawsze** upewnij się, że dostęp do danych jest chroniony przez **Supabase Row-Level Security (RLS)**, w oparciu o właścicielstwo użytkownika i jego poziom subskrypcji.
    *   **Nigdy** nie polegaj wyłącznie na sprawdzeniach po stronie klienta (aplikacji) w kwestii autoryzacji.
*   **Antywzorzec Wydajności: Forsowne rozwijanie opcjonalnych wartości (`!`):**
    *   Unikaj używania operatora `!` do rozwijania opcjonalnych wartości w kodzie, który jest krytyczny dla wydajności lub widoczny dla użytkownika, ponieważ prowadzi to do awarii aplikacji. Zawsze używaj bezpiecznego rozwijania (`if let`, `guard let`, `??`).
*   **Antywzorzec UI: Blokowanie interfejsu użytkownika podczas wywołań sieciowych:**
    *   **NIGDY** nie wykonuj wywołań sieciowych na głównym wątku (Main Thread).
    *   Zawsze używaj mechanizmów `async/await` i `Task`, aby przenosić operacje sieciowe na wątki działające w tle, co zapewni responsywność interfejsu użytkownika.
*   **Antywzorzec Obsługi Danych: Nieobsługiwanie stanu offline:**
    *   **Zawsze** zakładaj, że aplikacja może przejść w tryb offline.
    *   Wdróż odpowiednie mechanizmy kolejkowania i ponawiania prób dla żądań sieciowych (np. nagrania głosowe do OpenAI przez Edge Functions).
    *   **Core Data** musi być głównym źródłem danych dla trybu offline.
*   **Antywzorzec Wielowątkowości: Aktualizacje UI na wątkach działających w tle:**
    *   **Zawsze** aktualizuj elementy interfejsu użytkownika na głównym aktorze / głównym wątku.
    *   Używaj `await MainActor.run { ... }` lub adnotacji `@MainActor`, aby to zapewnić.
*   **Antywzorzec Zarządzania Stanem: Niepotrzebne ponowne renderowanie widoku:**
    *   Unikaj tworzenia nowych instancji `ObservableObject` bezpośrednio w właściwości `body` widoku. Używaj `@StateObject` lub pass correctly observed objects.
*   **Antywzorzec Monetyzacji: Walidacja subskrypcji tylko po stronie klienta:**
    *   **NIGDY** nie waliduj subskrypcji wyłącznie po stronie klienta.
    *   Zawsze wykonuj walidację paragonów StoreKit 2 po stronie serwera (np. w **Supabase Edge Function**) w celu zapewnienia bezpieczeństwa i zapobiegania oszustwom.

---

## Usage Guidelines

**For AI Agents:**

- Read this file before implementing any code
- Follow ALL rules exactly as documented
- When in doubt, prefer the more restrictive option
- Update this file if new patterns emerge

**For Humans:**

- Keep this file lean and focused on agent needs
- Update when technology stack changes
- Review quarterly for outdated rules
- Remove rules that become obvious over time

Last Updated: 2025-12-13
