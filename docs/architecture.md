/wo---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]
inputDocuments: ['/Users/dawidstepien/Desktop/Project/[P1] - TriageToDo/docs/prd.md']
workflowType: 'architecture'
lastStep: 8
status: 'complete'
completedAt: '2025-12-13'
project_name: '[P1] - TriageToDo'
user_name: 'Dawid'
date: '2025-12-11'
---

# Architecture Decision Document

_This document builds collaboratively through step-by-step discovery. Sections are appended as we work through each architectural decision together._

## Project Context Analysis

### Requirements Overview

**Functional Requirements:**
The TriageToDo application is an iOS-native mobile app centered around the Harvard Box productivity method. Key features include a unique three-state "Triage" system (Not Started, In Progress, Complete) to enforce honest work, and automatic time tracking triggered by state changes. A core innovation is the AI-accelerated "brain dump" using Whisper for voice transcription and GPT-4 for task extraction and categorization. The app will be monetized via a tiered subscription model (Free, Basic, Pro) with varying limits on AI usage and features, managed through StoreKit 2. The entire experience is designed to be offline-first, with local data persistence using Core Data.

**Non-Functional Requirements:**
The architecture must prioritize high performance, specifically a sub-2-second app launch and high-precision, low-battery-drain time tracking. Security is critical, requiring end-to-end encryption for voice data and strict privacy compliance (GDPR, Apple guidelines). The system must be reliable, with robust data integrity, crash recovery mechanisms, and seamless offline functionality. It also needs to be accessible (WCAG 2.1 AA) and scalable to support user growth while keeping AI API costs under control.

**Scale & Complexity:**
- **Primary domain:** Mobile App (iOS-first)
- **Complexity level:** Medium-High. This is driven by the combination of an offline-first architecture, real-time tracking features, complex monetization logic, and deep integration with third-party AI APIs.
- **Estimated architectural components:** Initial estimates suggest around 10-15 major components, including UI/View-models, Core Data stack, AI Service layer, Triage logic engine, time tracking service, monetization manager, and background sync services.

### Technical Constraints & Dependencies
- **Platform:** iOS 16+ native development is required.
- **Frameworks:** Must use Swift/SwiftUI for the UI, Core Data for persistence, and StoreKit 2 for payments.
- **External APIs:** The project is dependent on OpenAI's Whisper and GPT-4 APIs. The choice of GPT-4 is specified in the PRD and any change would require a formal review.
- **Design:** Must adhere to an offline-first architecture.

### Cross-Cutting Concerns Identified
- **AI Integration:** A consistent strategy is needed for managing API keys, handling network latency, queuing requests, and processing results from Whisper and GPT-4.
- **State Management:** A robust solution is required to manage the global state, especially the "one task in progress" rule and the timer's status across the entire application.
- **Data Synchronization:** Logic for queuing offline audio and processing it upon reconnection is a major concern.
- **Security & Privacy:** Encryption of voice data at rest and in transit, plus secure handling of API keys, must be implemented across all relevant components.
- **Error Handling & Resilience:** A unified strategy is needed for handling API failures, network issues, and data validation.

## Starter Template Evaluation

### Primary Technology Domain
Based on the project requirements and your preferences, the primary technology domain is a **Native iOS Mobile App**.

### Starter Options Considered
Instead of using a generic public template, we are adopting the existing project structure you provided at `2square/`. This is an excellent approach as it respects the work already done.

### Selected Starter: Existing '2square' Xcode Project

**Rationale for Selection:**
Using the existing project is the most efficient path forward. It provides a clean, well-organized foundation based on standard Apple technologies and recommended architectural patterns, perfectly aligning with the goal of building a native iOS application.

**Initialization Command:**
Not applicable. The project already exists and should be opened in Xcode.

**Architectural Decisions Provided by Starter:**

**Language & Runtime:**
- **Swift:** The project is configured to use Swift, the modern, standard language for iOS development.
- **SwiftUI:** The UI is built with SwiftUI, Apple's declarative framework for creating user interfaces across all Apple platforms.

**Styling Solution:**
- **Native SwiftUI Styling:** The project will use standard SwiftUI modifiers and Asset Catalogs (`Assets.xcassets`) for managing colors, fonts, and images.

**Build Tooling:**
- **Xcode Build System:** The project relies on the standard Xcode build system for compiling, linking, and packaging the application.

**Testing Framework:**
- **XCTest:** The default setup includes Apple's native testing framework, XCTest, for unit and UI tests.

**Code Organization:**
- **MVVM (Model-View-ViewModel):** The folder structure (`Models/`, `Views/`, `ViewModels/`, `Services/`) strongly indicates the use of the MVVM pattern. This is a robust pattern that separates UI logic from business logic, making the app easier to test and maintain.

**Development Experience:**
- **Xcode:** The development environment is Apple's standard Xcode IDE, providing debugging, interface building, and performance analysis tools.

**Note:** The project is currently a skeleton. We will need to add dependencies for backend services (like Supabase/Firebase) and other integrations as we define the architecture further.

## Core Architectural Decisions

### Decision Priority Analysis

**Critical Decisions (Block Implementation):**
*   **Backend Database:** Supabase
*   **Data Sync Strategy:** Real-time Sync (Live Sync)
*   **Authentication Methods:** Sign in with Apple, Sign in with Google, Email/Password
*   **Authorization Patterns:** Ownership Checks + Role-Based Access Control
*   **Backend Communication:** Supabase SDK
*   **OpenAI Communication:** Through Backend Functions (Supabase Edge Functions)
*   **State Management (Frontend):** Pure SwiftUI + MVVM (built-in SwiftUI tools)
*   **CI/CD Pipeline:** Xcode Cloud

**Important Decisions (Shape Architecture):
*   The selection of an existing Xcode project as the starter template (Swift, SwiftUI, MVVM)

**Deferred Decisions (Post-MVP):**
*   Specific details of environment configuration.
*   Advanced monitoring and logging solutions beyond basic crash reporting.
*   Detailed application-level scaling optimizations (handled by managed services initially).

### Data Architecture

*   **Backend Database:** **Supabase**.
    *   **Wersja:** Najnowsza stabilna oferowana przez Supabase (oparta na PostgreSQL).
    *   **Uzasadnienie:** Przewidywalne koszty, brak blokady dostawcy (open source), relacyjna baza danych dobrze skalująca się pod przyszłe integracje, natywny Swift SDK.
*   **Data Sync Strategy:** **Real-time Sync (Live Sync)**.
    *   **Uzasadnienie:** Najlepsze doświadczenie użytkownika, natychmiastowa aktualizacja danych na wszystkich urządzeniach (gotowość na przyszłe platformy), wspierane przez Supabase.

### Authentication & Security

*   **Authentication Methods:** **Sign in with Apple, Sign in with Google, Email/Password**.
    *   **Uzasadnienie:** Wymóg Apple dla iOS (Sign in with Apple), szerokie pokrycie użytkowników, elastyczność i przyszły rozwój na Androida, wsparcie Supabase.
*   **Authorization Patterns:** **Ownership Checks + Role-Based Access Control**.
    *   **Uzasadnienie:** Bezpieczeństwo danych użytkownika (każdy widzi tylko swoje dane), efektywne zarządzanie dostępem do funkcji (plany Free/Basic/Pro), łatwe do wdrożenia z Row-Level Security (RLS) w Supabase.

### API & Communication Patterns

*   **Backend Communication:** **Supabase SDK**.
    *   **Uzasadnienie:** Specjalnie zaprojektowane dla Supabase, upraszcza rozwój, zoptymalizowane pod Swift/iOS.
*   **OpenAI Communication:** **Through Backend Functions (Supabase Edge Functions)**.
    *   **Uzasadnienie:** Kluczowe dla bezpieczeństwa API (klucze OpenAI ukryte na serwerze), scentralizowane zarządzanie limitami i błędami API, wspiera elastyczność w przyszłości.

### Frontend Architecture

*   **State Management:** **Pure SwiftUI + MVVM (relying on built-in SwiftUI tools)**.
    *   **Uzasadnienie:** Unika dodawania zewnętrznych zależności, prostota, wbudowane narzędzia SwiftUI są wystarczające i dojrzałe, zachowuje pełną swobodę tworzenia niestandardowych elementów UI.

### Infrastructure & Deployment

*   **CI/CD Pipeline:** **Xcode Cloud**.
    *   **Uzasadnienie:** Optymalne dla projektu iOS-first, łatwość integracji z ekosystemem Apple, prostota konfiguracji dla osoby nietechnicznej, wspiera szybkie i niezawodne dostarczanie aplikacji.

### Decision Impact Analysis

**Implementation Sequence:**
1.  Setup Supabase project and integrate Supabase SDK into the iOS project.
2.  Implement Authentication methods using Supabase.
3.  Define Supabase RLS policies for Authorization (Ownership Checks + Roles).
4.  Develop Supabase Edge Functions for secure OpenAI API communication.
5.  Implement data models and UI with SwiftUI and MVVM, leveraging Live Sync.
6.  Configure Xcode Cloud for automated builds and deployments.

**Cross-Component Dependencies:**
*   **Supabase choice** impacts Authentication, API Communication, Data Sync, and part of CI/CD.
*   **SwiftUI/MVVM** dictates Frontend Architecture and influences State Management.
*   **Offline-first PRD requirement** drives Core Data usage and Live Sync strategy.

## Implementation Patterns & Consistency Rules

### Pattern Categories Defined

**Critical Conflict Points Identified:**
Multiple areas (naming, structure, format, communication, process) where AI agents could make different choices, necessitating clear patterns.

### Naming Patterns

**Database Naming Conventions (Supabase / PostgreSQL):**
- **Tables:** Plural, `snake_case` (e.g., `users`, `tasks`, `time_entries`).
- **Columns:** `snake_case` (e.g., `user_id`, `created_at`, `task_description`).

**API Naming Conventions (Supabase Edge Functions):**
- JSON field names in requests/responses for Edge Functions should use `snake_case`.

**Code Naming Conventions (Swift / SwiftUI):
- **Files/Types (structs, classes, enums):** `PascalCase` (e.g., `TaskModel`, `AuthService`, `TaskListView`).
- **Functions/Variables:** `camelCase` (e.g., `fetchTasks()`, `currentUserId`).
- **Folder Organization:** `Services`, `Models`, `ViewModels`, `Views` will contain code organized by function.

### Structure Patterns

**Project Organization:**
- **Modules:** Organize by feature/domain (e.g., `Auth/`, `Tasks/`).
- **Tests:** Separate `Tests` target, mirroring main app structure.
- **Utilities/Helpers:** `Utils` or `Helpers` directory at root level for general purpose functions and constants.
- **Static Assets:** `Assets.xcassets` for images, colors, etc.

**File Structure Patterns:**
- **Configuration:** `Constants.swift` for compile-time constants; property lists or `Config.swift` for app-level configurations.

### Format Patterns

**API Response Formats (Supabase Edge Functions):**
- Standardized wrapper: `{ "data": ..., "error": ... }`.
- Error format: `{ "code": "...", "message": "..." }`.

**Data Exchange Formats:**
- **Date/Time:** ISO 8601 strings for API communication.
- **JSON Fields:** `snake_case` for API, mapped to `camelCase` in Swift using `Codable`.

### Communication Patterns

**Event System Patterns:**
- If a custom event system is used, standardize event names (`TaskCreated`, `AuthStatusChanged`).

**State Management Patterns:**
- Utilize SwiftUI's built-in state management tools (`@Published`, `@StateObject`, `@EnvironmentObject`) within the MVVM pattern.

### Process Patterns

**Error Handling Patterns:**
- Consistent user-facing error messages (alerts, toasts).
- Global error handling for unhandled exceptions.

**Loading State Patterns:**
- Standardize representation (e.g., `enum LoadingState { case idle, loading, success = failed(Error) }`).
- Consistent UI for loading indicators.

### Enforcement Guidelines

**All AI Agents MUST:**
- Adhere to the defined naming conventions for database, API, and code elements.
- Follow the specified project and file organization structures.
- Use the standard date/time and JSON field formats for API communication.
- Implement state management using SwiftUI's built-in tools as defined.
- Apply consistent error handling and loading state patterns.

**Pattern Enforcement:**
- Regular code reviews (human or automated) will check for adherence to these patterns.
- Any new features or components should first consider existing patterns.
- Violations should be documented and corrected during development.

### Pattern Examples

**Good Examples:**
- `func fetchUserProfile(userId: String)`
- Database table `tasks` with column `user_id`
- Error message: `{"code": "AUTH_FAILED", "message": "Invalid username or password"}`

**Anti-Patterns:**
- `get_user_info()` function name.
- Database table `Users` or column `UserID`.
- Embedding API keys directly in client-side code.

## Project Structure & Boundaries

### Complete Project Directory Structure

```
2square/
├── 2square.xcodeproj/           # Główny plik projektu Xcode
│   └── ...                     # Inne pliki projektu Xcode
├── 2squareTests/               # Folder na testy jednostkowe
│   └── ...
├── 2squareUITests/             # Folder na testy interfejsu użytkownika
│   └── ...
├── Assets.xcassets/            # Zasoby statyczne (obrazy, kolory, ikony)
│   └── ...
├── Data/                       # Zarządzanie danymi (Core Data, repozytoria)
│   ├── CoreDataStack.swift     # Konfiguracja Core Data
│   └── Repositories/           # Repozytoria do obsługi danych (np. TaskRepository)
│       └── TaskRepository.swift
├── Models/                     # Definicje struktur danych
│   ├── User.swift
│   ├── Task.swift
│   └── TimeEntry.swift
├── Services/                   # Logika biznesowa, komunikacja z API, zewnętrzne integracje
│   ├── AuthService.swift       # Obsługa uwierzytelniania (Supabase)
│   ├── TaskService.swift       # Obsługa zadań (Supabase)
│   ├── AIService.swift         # Komunikacja z OpenAI (przez Supabase Edge Functions)
│   ├── MonetizationService.swift # Obsługa subskrypcji (StoreKit 2)
│   └── Utilities/              # Ogólne pomocnicze funkcje
│       └── Constants.swift     # Stałe konfiguracyjne
├── ViewModels/                 # Logika dla widoków (MVVM)
│   ├── Auth/
│   │   ├── LoginViewModel.swift
│   │   └── RegisterViewModel.swift
│   ├── Tasks/
│   │   ├── TaskListViewModel.swift
│   │   ├── TaskDetailViewModel.swift
│   │   └── BrainDumpViewModel.swift
│   ├── Stats/
│   │   └── StatsViewModel.swift
│   └── Common/                 # Ogólne ViewModel'e
│       └── BaseViewModel.swift
├── Views/                      # Widoki SwiftUI
│   ├── Auth/
│   │   ├── LoginView.swift
│   │   └── RegisterView.swift
│   ├── Tasks/
│   │   ├── TaskListView.swift
│   │   ├── TaskDetailView.swift
│   │   └── BrainDumpView.swift
│   ├── Stats/
│   │   └── StatsView.swift
│   ├── Components/             # Współdzielone, małe komponenty UI
│   │   └── TriageCheckbox.swift
│   └── Onboarding/             # Widoki onboardingowe
│       └── OnboardingView.swift
├── _squareApp.swift            # Główny punkt wejścia aplikacji SwiftUI
├── AppDelegate.swift          # Konfiguracja delegata aplikacji (np. push notifications)
└── Package.swift               # Zarządzanie zależnościami (Swift Package Manager)
```

### Architectural Boundaries

**API Boundaries:**
*   **Supabase REST API:** Interakcja z bazą danych, uwierzytelnianie, realtime. Dostęp przez `Supabase SDK`.
*   **Supabase Edge Functions:** Bezpieczne wywoływanie zewnętrznych API (OpenAI Whisper/GPT-4) z backendu.
*   **OpenAI APIs:** Rzeczywiste punkty końcowe dla Whisper i GPT-4, dostępne tylko z Supabase Edge Functions.

**Component Boundaries:**
*   Wyraźne rozdzielenie ról w architekturze MVVM:
    *   **Views:** Odpowiedzialne tylko za wyświetlanie i interakcję z użytkownikiem.
    *   **ViewModels:** Przygotowują dane dla View i obsługują logikę interakcji, komunikują się z Services.
    *   **Services:** Obsługują zewnętrzne zależności (API, baza danych) i logikę biznesową.
    *   **Models:** Definiują struktury danych.

**Service Boundaries:**
*   Każdy `Service` (np. `AuthService`, `TaskService`, `AIService`) jest niezależny i ma jasno określoną odpowiedzialność. Komunikują się ze sobą tylko, gdy jest to absolutnie konieczne.

**Data Boundaries:**
*   **Core Data:** Odpowiedzialne za trwałe przechowywanie danych offline na urządzeniu.
*   **Supabase:** Główna baza danych w chmurze, synchronizowana z Core Data za pomocą strategii "Live Sync".
*   **API OpenAI:** Dostarcza przetworzone dane (transkrypcje, wyodrębnione zadania), nie przechowuje danych użytkownika.

### Integration Points

**Internal Communication:**
*   Views komunikują się z ViewModels za pomocą `ObservableObject` i `StateObject`.
*   ViewModels komunikują się z Services.
*   Services komunikują się z innymi Services lub z warstwą `Data`.

**External Integrations:**
*   **Supabase:** Przez `Supabase SDK` w `AuthService`, `TaskService`, etc.
*   **OpenAI (Whisper/GPT-4):** Przez `AIService`, który wywołuje `Supabase Edge Functions`.
*   **StoreKit 2:** W `MonetizationService` do obsługi subskrypcji.
*   **Powiadomienia Push:** Konfiguracja w `AppDelegate` i komunikacja z Supabase.

**Data Flow:**
*   Użytkownik → Views → ViewModels → Services → Data (Core Data / Supabase) → API (OpenAI przez Edge Functions).
*   Odpowiedzi wracają tą samą ścieżką.

### File Organization Patterns

**Configuration Files:**
*   `Constants.swift`: Stałe używane w aplikacji.
*   `AppDelegate.swift`: Globalna konfiguracja aplikacji (np. Firebase/Supabase init, push notifications).
*   `Package.swift`: Lista zewnętrznych bibliotek (Swift Package Manager).

**Source Organization:**
*   Jasno zdefiniowane foldery `Models`, `Views`, `ViewModels`, `Services`, `Data` jako główna struktura.
*   Wewnątrz `Views`, `ViewModels`, `Services` organizacja według funkcji (np. `Auth/`, `Tasks/`).

**Test Organization:**
*   Dedykowane cele `2squareTests` (testy jednostkowe) i `2squareUITests` (testy interfejsu).
*   Struktura folderów w testach powinna odzwierciedlać strukturę kodu źródłowego.

**Asset Organization:**
*   `Assets.xcassets`: Wszystkie zasoby wizualne (obrazy, ikony, kolory).
*   Pliki `.lproj`: Dla lokalizacji (języki).

### Development Workflow Integration

*   **Xcode Project:** Wszystkie pliki i foldery zarządzane w ramach projektu Xcode.
*   **Swift Package Manager:** Do zarządzania zależnościami zewnętrznymi.
*   **Xcode Cloud:** Automatyzacja budowania, testowania i wdrażania aplikacji.
```
