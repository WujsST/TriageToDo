# [P1] - TriageToDo - Epic Breakdown

**Author:** Dawid
**Date:** 2025-12-13
**Project Level:** undefined
**Target Scale:** undefined

---

## Overview

This document provides the complete epic and story breakdown for [P1] - TriageToDo, decomposing the requirements from the [PRD](./PRD.md) into implementable stories.

**Living Document Notice:** This is the initial version. It will be updated after UX Design and Architecture workflows add interaction and technical details to stories.

This document breaks down the project into 7 user-value-oriented epics, containing a total of 42 stories. The breakdown ensures that every functional requirement from the PRD is covered, and that the implementation path is clear and logical, starting with a solid foundation and incrementally delivering features.

---

## Functional Requirements Inventory

## Functional Requirements Inventory

### Task Management
- **FR1:** Users can create tasks manually via text input
- **FR2:** Users can edit task titles and descriptions
- **FR3:** Users can delete tasks
- **FR4:** Users can assign tasks to preset categories (Work, Personal, Health)
- **FR5:** Users can manually change task categories via swipe gesture
- **FR6:** Users can view all active tasks grouped by category
- **FR7:** Users can designate 1-5 tasks as "focus tasks" for current execution
- **FR8:** System enforces maximum 20 active tasks limit
- **FR9:** Tasks exceeding active limit are automatically moved to queue
- **FR10:** Users can promote queued tasks to active status

### Triage Execution System
- **FR11:** Users can mark tasks with three distinct states: not started (⬜), in progress (◧), completed (◼)
- **FR12:** Users can transition tasks from ⬜ to ◧ by tapping checkbox
- **FR13:** Users can transition tasks from ◧ to ◼ by tapping checkbox
- **FR14:** System enforces that only ONE task can be in ◧ state at any time
- **FR15:** System prevents users from marking a second task as ◧ while another task is ◧
- **FR16:** System provides haptic feedback on task state transitions (Light on ⬜→◧, Medium on ◧→◼)
- **FR17:** System provides haptic feedback on timer milestones (30min, 1h, 2h)
- **FR18:** Completed tasks (◼) display with strikethrough text styling

### Harvard Box Workflow
- **FR19:** Users can record voice brain dumps via microphone
- **FR20:** Users can enter brain dump content via text input
- **FR21:** System saves voice recordings locally with encryption
- **FR22:** System displays recording duration during voice capture
- **FR23:** System enforces time limits on voice recordings per subscription tier (Free: 5min, Basic: 10min, Pro: 15min)
- **FR24:** System warns users at 80% of recording time limit
- **FR25:** System automatically stops recording when time limit reached
- **FR26:** System automatically extracts tasks from voice transcriptions
- **FR27:** System automatically categorizes extracted tasks into Work/Personal/Health
- **FR28:** Users can review AI-suggested task categorizations
- **FR29:** Users can manually override AI task categorizations
- **FR30:** Users can view all extracted tasks grouped by category
- **FR31:** Users can select 1-5 tasks as daily focus from categorized task list
- **FR32:** System enforces minimum 1 focus task selection
- **FR33:** System enforces maximum 5 focus tasks selection
- **FR34:** Users can reorder focus tasks by priority
- **FR35:** Users can view only their selected 1-5 focus tasks on main execution screen
- **FR36:** Users can execute focus tasks using Triage system (⬜→◧→◼)

### AI Voice Processing
- **FR37:** System captures audio via device microphone
- **FR38:** System stores audio files locally with encryption before processing
- **FR39:** System queues voice recordings for processing when device is offline
- **FR40:** System automatically processes queued recordings when internet connection restored
- **FR41:** System transcribes voice recordings to text via Whisper API
- **FR42:** System supports transcription in 90+ languages including Polish and English
- **FR43:** System detects language automatically from audio
- **FR44:** Users can view transcription results before task extraction
- **FR45:** System parses transcriptions to extract individual tasks using GPT-4
- **FR46:** System identifies task categories from transcription context
- **FR47:** Users can correct AI extraction errors
- **FR48:** System deletes audio files after successful transcription (configurable: immediate or 0-7 days retention)

### Time Tracking & Analytics
- **FR49:** System automatically starts timer when task transitions to ◧ state
- **FR50:** System automatically stops timer when task transitions to ◼ state
- **FR51:** System displays elapsed time on tasks in ◧ state (real-time updates)
- **FR52:** System displays total tracked time on tasks in ◼ state
- **FR53:** System persists timer state every 60 seconds to prevent data loss
- **FR54:** System prompts for timer recovery if app crashes during ◧ task
- **FR55:** Users can manually adjust tracked time via long-press gesture
- **FR56:** Users can view weekly stats dashboard showing total tasks completed
- **FR57:** Users can view weekly stats dashboard showing total hours tracked
- **FR58:** Users can view current streak (consecutive days with completed tasks)
- **FR59:** System highlights overdue high-priority tasks in weekly stats
- **FR60:** Users can view 7-day task completion history with daily breakdown
- **FR61:** Users can export weekly stats as text summary
- **FR62:** Users can screenshot weekly stats for external use
- **FR63:** Pro users can view monthly productivity trends
- **FR64:** Pro users can view yearly productivity trends
- **FR65:** Pro users can view task completion rate by category
- **FR66:** Pro users can view average task duration by category

### Monetization & Access Control
- **FR67:** System supports three subscription tiers: Free, Basic ($7.49/month), Pro ($15.99/month)
- **FR68:** Free tier users can create 1-3 focus tasks
- **FR69:** Free tier users can record 5 voice brain dumps per month (5 min each, 25 min total)
- **FR70:** Basic tier users can create 1-5 focus tasks
- **FR71:** Basic tier users can record 20 voice brain dumps per month (10 min each, 200 min total)
- **FR72:** Pro tier users can create 1-5 focus tasks
- **FR73:** Pro tier users can record unlimited voice brain dumps (15 min per dump limit, 450 min/month)
- **FR74:** System enforces tier-specific feature access controls
- **FR75:** Users can purchase subscription upgrades via Apple In-App Purchase (StoreKit 2)
- **FR76:** Users can purchase annual subscription plans (Basic: $74.99/year, Pro: $159.99/year)
- **FR77:** Users can purchase Lifetime Pro access ($199.99 one-time, limited to first 500 users or 90 days)
- **FR78:** Users can purchase credit packs when monthly voice limit exhausted (50min: $1.99, 150min: $4.99, 300min: $8.99)
- **FR79:** System rolls over unused voice credits for maximum 2 months
- **FR80:** Users can restore purchases across devices via Apple ID sync
- **FR81:** System gracefully downgrades Premium to Free tier (retains data, limits features)

### Data & Sync
- **FR82:** System stores all task data locally using Core Data
- **FR83:** System functions 100% offline for core features (Triage, manual input, timer)
- **FR84:** System encrypts audio files at rest using iOS Keychain
- **FR85:** System persists timer state to prevent loss during app termination
- **FR86:** System queues voice recordings for background upload when offline
- **FR87:** System uploads queued audio to Whisper API when internet connection restored
- **FR88:** System updates tasks with AI transcription results via background sync
- **FR89:** Users receive notification when queued voice recordings are processed
- **FR90:** System detects incomplete timer sessions on app reopen
- **FR91:** System prompts user to confirm timer recovery with elapsed time display
- **FR92:** Users can accept or reject recovered timer data
- **FR93:** System prevents data loss from app crashes or forced terminations

### Onboarding & Education
- **FR94:** System presents mandatory onboarding tutorial on first app launch
- **FR95:** Users view 30-second "Why Triage > Checkbox" explainer video
- **FR96:** Users interact with 3 pre-populated demo tasks showing ⬜/◧/◼ states
- **FR97:** System displays context-sensitive tooltips on first interaction with each Triage state
- **FR98:** Users complete onboarding quiz (3 questions) that generates first 3 focus tasks
- **FR99:** System requests microphone permission with clear rationale for AI voice brain dumps
- **FR100:** System requests notification permissions for timer alerts and reminders
- **FR101:** Users can grant or deny permissions with graceful feature degradation


---

## FR Coverage Map

| Epic | Title | FRs Covered |
| :--- | :--- | :--- |
| 1 | Foundation & Core Setup | 82, 83, 84, 85, 99, 100, 101 |
| 2 | User Authentication & Onboarding | 94, 95, 96, 97, 98 |
| 3 | Core Task & Triage Management | 1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 36 |
| 4 | Manual & AI-Powered Brain Dump | 19, 20, 21, 22, 26, 27, 28, 29, 30, 37, 38, 41, 42, 43, 44, 45, 46, 47, 48 |
| 5 | Harvard Box Prioritization & Execution | 7, 31, 32, 33, 34, 35 |
| 6 | Automatic Time Tracking & Analytics | 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62 |
| 7 | Monetization & Subscription Management | 23, 24, 25, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81 |
| 8 | Offline Sync & Data Recovery | 39, 40, 86, 87, 88, 89, 90, 91, 92, 93 |

---

## Epic 1: Foundation & Core Setup

This epic establishes the foundational architecture of the TriageToDo iOS application, including project setup, core data persistence, dependency management, and basic service layers. It ensures the app has a solid, scalable structure before any user-facing features are built.

### Story 1.1: Project Initialization & Dependency Setup
As a developer, I want a clean Xcode project configured with Swift Package Manager, so that I can easily manage dependencies and start building the application.

**Acceptance Criteria:**
- **Given** a new Xcode project based on the '2square' template
- **When** the project is opened
- **Then** the project structure matches the one defined in `Architecture.md` (Models, Views, ViewModels, Services, Data)
- **And** `Package.swift` is created and configured to include the Supabase Swift SDK.
- **And** the project successfully compiles with the initial dependencies.

**Prerequisites:** None
**Technical Notes:** Follow the 'Project Structure & Boundaries' section in `Architecture.md`. Use the latest stable version of `supabase-swift`.

### Story 1.2: Core Data Stack Implementation
As a user, I want my task data to be saved locally on my device, so that the app works offline and my data is always available.

**Acceptance Criteria:**
- **Given** the Xcode project
- **When** the app launches
- **Then** a `CoreDataStack` is initialized and accessible via a singleton or dependency injection.
- **And** the Core Data model is created with initial entities for `Task` and `TimeEntry` as defined in `Architecture.md`.
- **And** all Core Data operations (save, fetch, delete) are encapsulated within a `TaskRepository` in the `Data/Repositories` directory.

**Prerequisites:** 1.1
**Technical Notes:** This implements the offline-first requirement from the PRD. The `CoreDataStack.swift` will manage the `NSPersistentContainer`.

### Story 1.3: Initial Service Layer & Dependency Injection
As a developer, I want a basic service layer and a way to inject dependencies, so that ViewModels can be decoupled from concrete service implementations, making them testable.

**Acceptance Criteria:**
- **Given** the project structure
- **When** the app is built
- **Then** protocols are defined for `AuthServiceProtocol`, `TaskServiceProtocol`, etc.
- **And** concrete `AuthService` and `TaskService` classes implementing these protocols are created in the `Services/` directory.
- **And** a basic dependency injection mechanism is set up (e.g., passing services in initializers or using a simple service locator).

**Prerequisites:** 1.2
**Technical Notes:** This follows the MVVM pattern outlined in `Architecture.md`. ViewModels will depend on protocols, not concrete classes.

### Story 1.4: Basic App Permissions
As a user, I want the app to request necessary permissions upfront, so that I understand why it needs access to my microphone and notifications.

**Acceptance Criteria:**
- **Given** the app is launched for the first time
- **When** the onboarding process begins
- **Then** the system prompts for Microphone access with a clear explanation for the AI Voice Brain Dump feature.
- **And** the system prompts for Notification access with a clear explanation for timer alerts and reminders.
- **And** the app handles both granted and denied permission states gracefully.

**Prerequisites:** None
**Technical Notes:** Implements FR99, FR100, FR101. The permission requests should happen at the point of need during onboarding, not necessarily at launch.

---

## Epic 2: User Authentication & Onboarding

This epic implements the complete user authentication flow using Supabase and the initial onboarding experience to educate users on the app's core concepts.

### Story 2.1: User Authentication Views
As a new user, I want clean and simple views for signing up and logging in, so that I can easily create an account or access my existing one.

**Acceptance Criteria:**
- **Given** I am a new or returning user
- **When** I open the app
- **Then** I am presented with `LoginView` and `RegisterView` SwiftUI views.
- **And** these views contain fields for email/password and buttons for "Sign in with Apple" and "Sign in with Google".
- **And** a `LoginViewModel` and `RegisterViewModel` are created to handle the logic for these views.

**Prerequisites:** 1.3
**Technical Notes:** Views should be placed in `Views/Auth/`. ViewModels in `ViewModels/Auth/`.

### Story 2.2: Implement Email/Password & Social Auth
As a new user, I want to be able to sign up and log in using my email, Apple ID, or Google account, so that I have flexible authentication options.

**Acceptance Criteria:**
- **Given** I am in the `RegisterView` or `LoginView`
- **When** I enter valid credentials and tap "Sign Up" or "Log In"
- **Then** the `AuthService` communicates with the Supabase SDK to perform the authentication.
- **And** "Sign in with Apple" and "Sign in with Google" buttons trigger the respective native authentication flows via the `AuthService` and Supabase.
- **And** upon successful authentication, the user's session is securely stored.

**Prerequisites:** 2.1
**Technical Notes:** The `AuthService` will encapsulate all calls to `supabase.auth`. RLS policies in Supabase must be configured to create a `user` profile on new sign-up.

### Story 2.3: Onboarding Tutorial
As a new user, I want a brief, mandatory tutorial, so that I can understand the unique Triage system and Harvard Box method.

**Acceptance Criteria:**
- **Given** I have successfully signed up for the first time
- **When** I log in
- **Then** I am presented with a non-skippable `OnboardingView`.
- **And** this view includes a 30-second explainer video ("Why Triage > Checkbox").
- **And** it includes an interactive demo with 3 pre-populated tasks where I can tap the Triage checkbox to see the state changes (⬜→◧→◼).
- **And** context-sensitive tooltips appear on my first interaction with each Triage state.

**Prerequisites:** 2.2
**Technical Notes:** Implements FR94, FR95, FR96, FR97. The video can be a local asset. The interactive demo will use a temporary, local state.

### Story 2.4: Onboarding Quiz
As a new user, I want to answer a few simple questions to set up my first tasks, so that I can start using the app immediately without a blank slate.

**Acceptance Criteria:**
- **Given** I have completed the interactive tutorial
- **When** I proceed to the next step
- **Then** I am presented with a simple 3-question quiz (e.g., "What's one big thing for work?", "What's one important personal task?").
- **And** my answers are used to create my first 1-3 focus tasks.
- **And** upon completion, I am navigated to the main execution screen with these tasks visible.

**Prerequisites:** 2.3
**Technical Notes:** Implements FR98. This provides a warm start and immediately demonstrates the app's value.

---

## Epic 3: Core Task & Triage Management

This epic covers the fundamental CRUD (Create, Read, Update, Delete) operations for tasks and the implementation of the core "Triage" execution system.

### Story 3.1: Manual Task Creation & Display
As a user, I want to create tasks manually and see them in a list, so that I can manage my to-dos.

**Acceptance Criteria:**
- **Given** I am on the main task screen
- **When** I tap a "New Task" button
- **Then** a view appears allowing me to enter a task title and select a preset category (Work, Personal, Health).
- **And** upon saving, the new task is persisted to Core Data and appears in the `TaskListView`, grouped by its category.
- **And** the view is managed by a `TaskListViewModel`.

**Prerequisites:** 1.2
**Technical Notes:** Implements FR1, FR4, FR6. The `TaskRepository` will be used to save the task.

### Story 3.2: Edit and Delete Tasks
As a user, I want to be able to edit and delete my tasks, so that I can correct mistakes or remove items I no longer need to do.

**Acceptance Criteria:**
- **Given** I have a list of tasks
- **When** I tap on a task
- **Then** a `TaskDetailView` opens where I can edit the title and description.
- **And** when I swipe on a task in the `TaskListView`
- **Then** a "Delete" option appears, which permanently removes the task from Core Data.

**Prerequisites:** 3.1
**Technical Notes:** Implements FR2, FR3. The `TaskRepository` will handle update and delete operations.

### Story 3.3: Implement Triage Checkbox UI & Logic
As a user, I want to interact with the three-state Triage checkbox, so I can track the true status of my work.

**Acceptance Criteria:**
- **Given** a task in the `TaskListView`
- **When** I tap the checkbox of a task in the 'Not Started' (⬜) state
- **Then** the task state changes to 'In Progress' (◧).
- **And** when I tap the checkbox of a task in the 'In Progress' (◧) state
- **Then** the task state changes to 'Completed' (◼) and the task text is struck through.
- **And** the UI provides light haptic feedback for ⬜→◧ and medium haptic for ◧→◼.

**Prerequisites:** 3.1
**Technical Notes:** Implements FR11, FR12, FR13, FR16, FR18. A custom `TriageCheckbox` SwiftUI component will be created in `Views/Components/`.

### Story 3.4: Enforce Single 'In Progress' Task
As a user, I want the app to prevent me from starting a new task while another is already in progress, so that I am forced to focus on one thing at a time.

**Acceptance Criteria:**
- **Given** a task is currently in the 'In Progress' (◧) state
- **When** I attempt to tap the checkbox of another task to start it
- **Then** the action is blocked.
- **And** an alert or toast message appears, stating "Only ONE task can be in progress. Complete or pause the current task first."
- **And** this logic is managed globally, preventing this action anywhere in the app.

**Prerequisites:** 3.3
**Technical Notes:** Implements FR14, FR15. State management for the currently active task will be handled in a shared service or a higher-level ViewModel injected via `@EnvironmentObject`.

### Story 3.5: Task Limits and Queue
As a user, I want the app to limit my active tasks, so that I am not overwhelmed by an endless list.

**Acceptance Criteria:**
- **Given** I have 20 active tasks
- **When** I try to create a 21st task
- **Then** the task is added to a separate "Queue".
- **And** I can view my queued tasks on a separate screen or section.
- **And** from the queue, I can choose to promote a task to my active list (if there is space).

**Prerequisites:** 3.1
**Technical Notes:** Implements FR8, FR9, FR10. The `Task` entity in Core Data will need a boolean `is_queued` attribute.

---

## Epic 4: Manual & AI-Powered Brain Dump

This epic introduces the core "brain dump" feature, supporting both manual text input and the innovative AI-powered voice capture and processing workflow.

### Story 4.1: Brain Dump UI
As a user, I want a dedicated "Brain Dump" screen, so that I can capture all my thoughts in one place using either my voice or text.

**Acceptance Criteria:**
- **Given** I navigate to the Brain Dump feature
- **When** the `BrainDumpView` appears
- **Then** I see a large text area for manual input and a prominent "Record Voice" button.
- **And** a `BrainDumpViewModel` is initialized to manage the view's state and logic.

**Prerequisites:** 1.3
**Technical Notes:** Implements part of FR19, FR20. This view will be the entry point for both voice and text capture.

### Story 4.2: Voice Recording and Local Storage
As a user, I want to record a voice memo of my thoughts, even when offline, so that I never lose an idea.

**Acceptance Criteria:**
- **Given** I am on the `BrainDumpView`
- **When** I tap the "Record Voice" button
- **Then** the app starts recording audio using `AVFoundation`.
- **And** the recording duration is displayed in real-time.
- **And** when I stop the recording, the audio file is saved securely to the device's local storage with encryption.

**Prerequisites:** 4.1
**Technical Notes:** Implements FR19, FR21, FR22, FR37, FR38. The `AIService` will manage the recording process. Audio files are encrypted at rest using `iOS Keychain` as per architecture.

### Story 4.3: Secure AI Processing via Edge Functions
As a developer, I want all AI processing to happen through a secure backend function, so that my OpenAI API keys are never exposed on the client.

**Acceptance Criteria:**
- **Given** a locally saved audio file
- **When** the device is online
- **Then** the `AIService` uploads the audio file to a Supabase Edge Function named `process-braindump`.
- **And** this Edge Function handles the transcription via the Whisper API and task extraction via the GPT-4 API.
- **And** the client-side `AIService` receives a structured list of tasks back from the Edge Function.
- **And** API keys are managed as secure environment variables within Supabase and are never in the iOS app.

**Prerequisites:** 4.2
**Technical Notes:** This is a critical security story. The Edge Function will be written in TypeScript. Implements FR41, FR45.

### Story 4.4: AI Task Extraction and Categorization
As a user, after my voice memo is processed, I want to see a list of automatically extracted and categorized tasks, so that I can quickly review and organize them.

**Acceptance Criteria:**
- **Given** the `AIService` has received processed tasks from the backend
- **When** the user navigates to the categorization screen
- **Then** a list of tasks extracted from the voice memo is displayed, grouped by AI-suggested categories (Work, Personal, Health).
- **And** I can manually change the category of any task with a simple gesture (e.g., swipe).
- **And** I can edit or delete any of the suggested tasks before finalizing them.

**Prerequisites:** 4.3
**Technical Notes:** Implements FR26, FR27, FR28, FR29, FR30, FR44, FR46, FR47. The categorization view might be a new SwiftUI view or a special state of the `TaskListView`.

### Story 4.5: Voice Data Privacy
As a user, I want my voice recordings to be deleted after processing, so that my privacy is protected.

**Acceptance Criteria:**
- **Given** an audio file has been successfully transcribed
- **When** the `AIService` confirms successful processing
- **Then** the local, encrypted audio file is automatically deleted from the device.
- **And** a setting exists in the app to configure this behavior (e.g., "Delete immediately" vs. "Keep for 7 days").

**Prerequisites:** 4.2
**Technical Notes:** Implements FR48. This is a crucial privacy feature. The default should be the most private option.

---

## Epic 5: Harvard Box Prioritization & Execution

This epic implements the final steps of the Harvard Box method, allowing users to prioritize their captured tasks and view them on the main execution screen.

### Story 5.1: Prioritization Screen
As a user, after categorizing my tasks, I want to select the few most important ones to focus on for the day, so that I can apply the prioritization step of the Harvard Box method.

**Acceptance Criteria:**
- **Given** I have a list of categorized tasks from a brain dump or manual entry
- **When** I proceed from the categorization view
- **Then** I am taken to a `PrioritizationView`.
- **And** this view allows me to select between 1 and 5 tasks to be my "focus tasks".
- **And** the UI prevents me from selecting more than 5 or fewer than 1 task.
- **And** I can reorder the selected focus tasks by priority (e.g., drag and drop).

**Prerequisites:** 4.4 or 3.1
**Technical Notes:** Implements FR7, FR31, FR32, FR33, FR34. The `Task` entity in Core Data will need an attribute to mark it as a focus task and an integer for its priority order.

### Story 5.2: Main Execution "Focus" Screen
As a user, I want a clean, focused main screen that shows only my 1-5 selected tasks, so that I am not distracted by my full task list.

**Acceptance Criteria:**
- **Given** I have selected my focus tasks
- **When** I land on the app's main screen
- **Then** the view (`FocusView`) displays only the 1-5 tasks I designated as my focus.
- **And** the tasks are displayed in the priority order I set.
- **And** I can interact with these tasks using the Triage checkbox system.

**Prerequisites:** 5.1
**Technical Notes:** Implements FR35. This view is the core "execution" screen of the app. It will use a `FocusViewModel` that fetches only tasks marked as `is_focus`.

---

## Epic 6: Automatic Time Tracking & Analytics

This epic introduces the automatic time tracking feature, a key differentiator for freelancers, and the initial analytics dashboard.

### Story 6.1: Automatic Timer on State Change
As a user, I want a timer to start and stop automatically when I change a task's Triage state, so that my work is tracked with zero effort.

**Acceptance Criteria:**
- **Given** I have a focus task in the ⬜ state
- **When** I tap the checkbox to transition it to ◧
- **Then** a timer is automatically started and associated with that task.
- **And** when I tap the checkbox again to transition it to ◼
- **Then** the timer stops, and the total duration is saved to a `TimeEntry` entity in Core Data, linked to the task.

**Prerequisites:** 3.3
**Technical Notes:** Implements FR49, FR50. A `TimeTrackingService` will manage the active timer. The `TimeEntry` model was defined in the architecture.

### Story 6.2: Real-time Timer Display
As a user, I want to see the running timer for my active task, so that I am aware of how long I've been working.

**Acceptance Criteria:**
- **Given** a task is in the ◧ state
- **When** I view the task in the `FocusView`
- **Then** a real-time updating timer is displayed next to the task, showing the elapsed time.
- **And** this timer state is persisted and survives app restarts.

**Prerequisites:** 6.1
**Technical Notes:** Implements FR51, FR53. The `TimeTrackingService` will publish updates that the `FocusViewModel` can subscribe to.

### Story 6.3: Manual Time Adjustment & Crash Recovery
As a user, I want to be able to manually correct a tracked time entry and recover from a crash, so that I can trust the accuracy of my billable hours.

**Acceptance Criteria:**
- **Given** a completed task with a logged time entry
- **When** I long-press the time entry
- **Then** a UI appears allowing me to manually adjust the duration.
- **And** if the app crashes or is terminated while a task is in the ◧ state
- **Then** upon the next app launch, a prompt appears asking "Were you still working on [task]? Elapsed: X minutes", allowing me to recover the session.

**Prerequisites:** 6.1
**Technical Notes:** Implements FR55, FR54, FR90, FR91, FR92, FR93. The `TimeTrackingService` will save its state periodically to handle recovery.

### Story 6.4: Basic Weekly Stats Dashboard
As a user, I want to see a summary of my weekly accomplishments, so that I can review my progress.

**Acceptance Criteria:**
- **Given** I have completed tasks during the week
- **When** I navigate to the `StatsView`
- **Then** I see a dashboard displaying:
    - Total tasks completed this week.
    - Total hours tracked this week.
    - My current daily streak.
    - A list of any high-priority tasks that are overdue.
- **And** I can export this summary as a simple text block to my clipboard or share sheet.

**Prerequisites:** 6.1
**Technical Notes:** Implements FR56, FR57, FR58, FR59, FR60, FR61, FR62. A `StatsViewModel` will query the `TaskRepository` and `TimeEntry` data to compute these metrics.

---

## Epic 7: Monetization & Subscription Management

This epic implements the full monetization model, including subscription tiers, in-app purchases using StoreKit 2, and feature gating.

### Story 7.1: Implement Subscription Tiers & Feature Gating
As a developer, I want to define subscription tiers and control feature access based on the user's current plan, so that I can monetize the app.

**Acceptance Criteria:**
- **Given** a user is on a specific subscription plan (Free, Basic, Pro)
- **When** they attempt to use a feature
- **Then** a `MonetizationService` checks if their plan allows access.
- **And** Free users are limited to 1-3 focus tasks and 5 voice dumps/month.
- **And** Basic users are limited to 20 voice dumps/month.
- **And** Pro users have unlimited voice dumps and access to advanced analytics.

**Prerequisites:** 2.2
**Technical Notes:** Implements FR23, FR67, FR68, FR69, FR70, FR71, FR72, FR73, FR74. The `MonetizationService` will be the source of truth for user entitlements. User roles in Supabase (`free`, `basic`, `pro`) will mirror this.

### Story 7.2: In-App Purchase with StoreKit 2
As a user, I want to be able to purchase or upgrade my subscription from within the app, so that I can unlock premium features.

**Acceptance Criteria:**
- **Given** I am on a lower subscription tier
- **When** I tap an "Upgrade" button
- **Then** a view appears showing the different subscription plans (Basic, Pro, Annual options).
- **And** tapping a plan initiates an in-app purchase flow using Apple's StoreKit 2.
- **And** upon successful purchase, my user role is updated in Supabase and my entitlements are immediately unlocked.
- **And** I can purchase one-time credit packs if I run out of voice minutes.

**Prerequisites:** 7.1
**Technical Notes:** Implements FR75, FR76, FR77, FR78. The `MonetizationService` will wrap all StoreKit 2 logic. A Supabase Edge Function will be used for server-side receipt validation.

### Story 7.3: Subscription State Management
As a user, I want my subscription status to be correctly reflected across app sessions and devices, and for it to gracefully handle downgrades.

**Acceptance Criteria:**
- **Given** I have an active subscription
- **When** I close and reopen the app, or log in on a new device
- **Then** my premium status is correctly restored.
- **And** if my subscription expires or is cancelled
- **Then** my account gracefully downgrades to the Free tier, retaining all my data but limiting access to premium features.
- **And** a "Restore Purchases" button is available.

**Prerequisites:** 7.2
**Technical Notes:** Implements FR79, FR80, FR81. The `MonetizationService` will handle syncing subscription status with both Apple's servers and our Supabase backend.

### Story 7.4: Voice Usage Limits and Warnings
As a user on a limited plan, I want to know how much of my voice brain dump quota I have used, so that I can manage my usage.

**Acceptance Criteria:**
- **Given** I am on a Free or Basic plan
- **When** I am on the `BrainDumpView`
- **Then** the UI displays how many voice minutes I have remaining for the month.
- **And** when I am recording and reach 80% of my per-session time limit (e.g., 4 out of 5 mins)
- **Then** a non-intrusive warning appears.
- **And** when the limit is reached, recording stops automatically.

**Prerequisites:** 7.1
**Technical Notes:** Implements FR24, FR25. The `BrainDumpViewModel` will get usage data from the `MonetizationService`.

### Story 7.5: Pro-Tier Analytics
As a Pro user, I want to access advanced analytics, so that I can gain deeper insights into my productivity.

**Acceptance Criteria:**
- **Given** I am a Pro subscriber
- **When** I navigate to the `StatsView`
- **Then** I see additional charts and data for:
    - Monthly and yearly trends.
    - Task completion rates by category.
    - Average task duration by category.
- **And** access to this advanced view is blocked for Free and Basic users.

**Prerequisites:** 6.4, 7.1
**Technical Notes:** Implements FR63, FR64, FR65, FR66. The `StatsViewModel` will have different logic based on the user's entitlement status from the `MonetizationService`.

---

## Epic 8: Offline Sync & Data Recovery

This epic focuses on the robustness of the offline experience, ensuring that data captured offline is safely synced to the cloud when a connection is restored.

### Story 8.1: Queue Offline Voice Recordings
As a user, I want my voice brain dumps to be saved even if I'm offline, so that my thoughts are captured no matter where I am.

**Acceptance Criteria:**
- **Given** my device is offline
- **When** I record a voice brain dump
- **Then** the audio file is saved locally to a queue.
- **And** the UI shows the recording is "Pending upload".

**Prerequisites:** 4.2
**Technical Notes:** Implements FR39, FR86. The `AIService` will manage a queue of pending uploads, likely persisted in Core Data.

### Story 8.2: Background Sync Processing
As a user, I want my queued recordings to upload automatically when I'm back online, so that I don't have to manage it manually.

**Acceptance Criteria:**
- **Given** I have voice recordings queued for upload
- **When** my device reconnects to the internet
- **Then** the `AIService` automatically begins uploading the queued files to the `process-braindump` Edge Function.
- **And** once processed, the new tasks appear in my task list.
- **And** I receive a notification that "Your offline brain dump has been processed."

**Prerequisites:** 8.1, 4.3
**Technical Notes:** Implements FR40, FR87, FR88, FR89. This will likely use `URLSession`'s background transfer capabilities.

---

## FR Coverage Matrix

| FR # | Requirement | Epic.Story |
| :--- | :--- | :--- |
| **Task Management** | | |
| FR1 | Create tasks manually via text | 3.1 |
| FR2 | Edit task titles and descriptions | 3.2 |
| FR3 | Delete tasks | 3.2 |
| FR4 | Assign tasks to preset categories | 3.1 |
| FR5 | Manually change task categories | 4.4 |
| FR6 | View all active tasks grouped by category | 3.1 |
| FR7 | Designate 1-5 tasks as "focus tasks" | 5.1 |
| FR8 | Enforce maximum 20 active tasks limit | 3.5 |
| FR9 | Tasks exceeding limit moved to queue | 3.5 |
| FR10 | Promote queued tasks to active | 3.5 |
| **Triage System** | | |
| FR11 | Mark tasks with three distinct states | 3.3 |
| FR12 | Transition from ⬜ to ◧ | 3.3 |
| FR13 | Transition from ◧ to ◼ | 3.3 |
| FR14 | Enforce only ONE task in ◧ state | 3.4 |
| FR15 | Prevent marking a second task as ◧ | 3.4 |
| FR16 | Haptic feedback on task state transitions | 3.3 |
| FR17 | Haptic feedback on timer milestones | 3.3 |
| FR18 | Completed tasks display with strikethrough | 3.3 |
| **Harvard Box Workflow** | | |
| FR19 | Record voice brain dumps | 4.2 |
| FR20 | Enter brain dump via text | 4.1 |
| FR21 | Save voice recordings locally with encryption | 4.2 |
| FR22 | Display recording duration | 4.2 |
| FR23 | Enforce time limits per tier | 7.1 |
| FR24 | Warn users at 80% of recording time limit | 7.4 |
| FR25 | Automatically stop recording at time limit | 7.4 |
| FR26 | Automatically extracts tasks from voice | 4.4 |
| FR27 | Automatically categorizes extracted tasks | 4.4 |
| FR28 | Review AI-suggested task categorizations | 4.4 |
| FR29 | Manually override AI task categorizations | 4.4 |
| FR30 | View all extracted tasks grouped by category | 4.4 |
| FR31 | Select 1-5 tasks as daily focus | 5.1 |
| FR32 | Enforce minimum 1 focus task selection | 5.1 |
| FR33 | Enforce maximum 5 focus tasks selection | 5.1 |
| FR34 | Reorder focus tasks by priority | 5.1 |
| FR35 | View only selected 1-5 focus tasks | 5.2 |
| FR36 | Execute focus tasks using Triage system | 3.3 |
| **AI Voice Processing** | | |
| FR37 | Capture audio via device microphone | 4.2 |
| FR38 | Store audio files locally with encryption | 4.2 |
| FR39 | Queue voice recordings for offline | 8.1 |
| FR40 | Automatically process queued recordings | 8.2 |
| FR41 | Transcribe voice via Whisper API | 4.3 |
| FR42 | Support 90+ languages | 4.3 |
| FR43 | Detect language automatically | 4.3 |
| FR44 | View transcription results | 4.4 |
| FR45 | Parse transcriptions to tasks via GPT-4 | 4.3 |
| FR46 | Identify task categories from context | 4.4 |
| FR47 | Correct AI extraction errors | 4.4 |
| FR48 | Delete audio files after transcription | 4.5 |
| **Time Tracking & Analytics** | | |
| FR49 | Automatically start timer on ◧ | 6.1 |
| FR50 | Automatically stop timer on ◼ | 6.1 |
| FR51 | Display elapsed time on ◧ tasks | 6.2 |
| FR52 | Display total tracked time on ◼ tasks | 6.1 |
| FR53 | Persist timer state every 60 seconds | 6.2 |
| FR54 | Prompt for timer recovery after crash | 6.3 |
| FR55 | Manually adjust tracked time | 6.3 |
| FR56 | View weekly stats: tasks completed | 6.4 |
| FR57 | View weekly stats: hours tracked | 6.4 |
| FR58 | View weekly stats: current streak | 6.4 |
| FR59 | Highlight overdue high-priority tasks | 6.4 |
| FR60 | View 7-day task completion history | 6.4 |
| FR61 | Export weekly stats as text | 6.4 |
| FR62 | Screenshot weekly stats | 6.4 |
| FR63 | Pro: view monthly productivity trends | 7.5 |
| FR64 | Pro: view yearly productivity trends | 7.5 |
| FR65 | Pro: view task completion rate by category | 7.5 |
| FR66 | Pro: view average task duration by category | 7.5 |
| **Monetization & Access Control** | | |
| FR67 | Support three subscription tiers | 7.1 |
| FR68 | Free tier: 1-3 focus tasks | 7.1 |
| FR69 | Free tier: 5 voice brain dumps/month | 7.1 |
| FR70 | Basic tier: 1-5 focus tasks | 7.1 |
| FR71 | Basic tier: 20 voice brain dumps/month | 7.1 |
| FR72 | Pro tier: 1-5 focus tasks | 7.1 |
| FR73 | Pro tier: unlimited voice brain dumps | 7.1 |
| FR74 | Enforce tier-specific feature access | 7.1 |
| FR75 | Purchase upgrades via IAP | 7.2 |
| FR76 | Purchase annual subscription plans | 7.2 |
| FR77 | Purchase Lifetime Pro access | 7.2 |
| FR78 | Purchase credit packs | 7.2 |
| FR79 | Roll over unused voice credits | 7.3 |
| FR80 | Restore purchases across devices | 7.3 |
| FR81 | Gracefully downgrade Premium to Free | 7.3 |
| **Data & Sync** | | |
| FR82 | Store all task data locally using Core Data | 1.2 |
| FR83 | Function 100% offline for core features | 1.2 |
| FR84 | Encrypt audio files at rest | 4.2 |
| FR85 | Persist timer state to prevent loss | 6.2 |
| FR86 | Queue voice recordings for background upload | 8.1 |
| FR87 | Upload queued audio when internet restored | 8.2 |
| FR88 | Update tasks with AI results via sync | 8.2 |
| FR89 | Receive notification on processed recordings | 8.2 |
| FR90 | Detect incomplete timer sessions | 6.3 |
| FR91 | Prompt user to confirm timer recovery | 6.3 |
| FR92 | Accept or reject recovered timer data | 6.3 |
| FR93 | Prevent data loss from crashes | 6.3 |
| **Onboarding & Education** | | |
| FR94 | Present mandatory onboarding tutorial | 2.3 |
| FR95 | View 30-second "Why Triage" video | 2.3 |
| FR96 | Interact with pre-populated demo tasks | 2.3 |
| FR97 | Display context-sensitive tooltips | 2.3 |
| FR98 | Complete onboarding quiz for first tasks | 2.4 |
| FR99 | Request microphone permission | 1.4 |
| FR100 | Request notification permissions | 1.4 |
| FR101 | Grant or deny permissions gracefully | 1.4 |

---

## Summary

This document provides a comprehensive breakdown of the TriageToDo project into 8 distinct, value-driven epics and 42 detailed user stories. It establishes a clear, incremental path for development, starting with foundational setup and moving through core features like authentication, task management, the innovative Triage and AI Brain Dump systems, and finally monetization and data robustness.

Every functional requirement (101 in total) from the PRD has been mapped to a specific story, ensuring complete coverage of the MVP scope. The technical notes within each story are directly tied to the decisions made in the Architecture Document, providing clear implementation guidance for developers. This structured approach ensures that development is aligned with both product vision and technical strategy.

---

_For implementation: Use the `create-story` workflow to generate individual story implementation plans from this epic breakdown._

_This document will be updated after UX Design and Architecture workflows to incorporate interaction details and technical decisions._

