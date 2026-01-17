# 2square - Project Brief

## Overview

**2square** is a minimalist iOS task management app designed specifically for people who struggle with **task prioritization** and suffer from **analysis paralysis**. The app uses a unique triage-based approach to help users focus on what truly matters.

---

## Target Audience

- Professionals overwhelmed by task lists
- People who struggle to decide what to work on next
- Users experiencing analysis paralysis when choosing priorities
- Anyone who needs a simpler, more focused approach to task management

---

## Core Philosophy

**"Less is more"** - Instead of managing hundreds of tasks, 2square helps users identify and focus on just 1-5 most important tasks at any given time.

---

## Key Features

### 1. Brain Dump (Input)
**Purpose:** Capture thoughts and tasks quickly without overthinking

**Features:**
- **Text Input Mode**: Quick text entry with auto-save
  - Character counter (max 5000 chars)
  - Draft saved indicator
  - Minimum 10 characters validation

- **Voice Input Mode**: Record thoughts verbally
  - Visual recording feedback (pulsing animation)
  - Duration display with progress bar
  - Session time limits based on subscription tier
  - Usage tracking (minutes and dumps per month)
  - Time warning overlay when approaching limit
  - Minimum 5 seconds validation

- **AI Analysis** (Planned):
  - "Analyze with AI" button to extract tasks from notes
  - Automatic task creation from brain dump content

- **Brain Dump History**:
  - List of all previous brain dumps
  - Detail view with edit capability
  - Delete functionality

**Navigation:**
- Accessible via microphone icon in bottom toggle
- Hamburger menu (☰) provides access to Settings, History, and Statistics

---

### 2. Prioritization (Selection)

**Purpose:** Choose 1-5 most important tasks from all available tasks

**Features:**
- **Task Selection Interface**:
  - Header showing "Select Focus Tasks"
  - Subtitle: "Choose 1-5 most important tasks for today"
  - Selection counter with visual feedback (green checkmark when valid, orange warning when empty)
  - Display format: "X / Y selected" where Y is total available tasks

- **Quick Add Task**:
  - Plus button (+) in navigation bar
  - Simple alert dialog for task title
  - Default category: Work
  - Auto-select if under 5 tasks already selected

- **Task List**:
  - Checkmark selection interface
  - Priority numbering (1, 2, 3, etc.)
  - Category icons (💼 Work, 🏠 Personal, 💪 Health, 📚 Learning, 💰 Finance)
  - Reorderable tasks (priority order matters)

- **Tabs** (when tasks are selected):
  - **Available**: All non-selected tasks
  - **Selected**: Currently chosen focus tasks (1-5)

- **Validation**:
  - Must select between 1-5 tasks
  - Visual feedback for selection status
  - Error handling for save failures

**Navigation:**
- Accessible via star icon (⭐) in bottom toggle
- Hamburger menu (☰) provides access to Settings, History, and Statistics
- Plus button (+) for quick task addition

---

### 3. Focus (Execution)

**Purpose:** Display and work on the 1-5 selected priority tasks only

**Features:**
- **Minimalist Design**:
  - Clean, white background
  - NO top navigation bar (completely minimal)
  - Only task cards and bottom toggle visible

- **Task Cards**:
  - Priority number (1-5)
  - Task title and description
  - Category icon
  - Triage checkbox with three states:
    - ⬜ Not Started (white square)
    - ◧ In Progress (half-filled square)
    - ◼ Completed (black square)
  - Time tracking integration
  - Swipe actions for quick operations

- **Empty State**:
  - "No Focus Tasks" message
  - Instructions: "Select 1-5 tasks to focus on from the prioritization screen"
  - Vertically centered layout

- **Task Detail View**:
  - Full task information
  - Edit title, description, category
  - State management
  - Time tracking display
  - Delete option (context menu)

- **Pull to Refresh**: Reload focus tasks
- **Automatic Refresh**: When returning to Focus tab

**Navigation:**
- Accessible via checkmark icon (✓) in bottom toggle
- No top navigation (clean, distraction-free)

---

### 4. Time Tracking

**Purpose:** Track time spent on tasks automatically

**Features:**
- **Automatic Timer**:
  - Starts when task moves to "In Progress" (◧)
  - Stops when completed (◼) or paused (⬜)
  - Recovery dialog if app was closed during active timer

- **Timer Recovery**:
  - Detects incomplete timer sessions
  - Shows elapsed time
  - Options to accept or reject recovered time
  - Non-dismissible dialog (prevents data loss)

- **Time Display**:
  - Active timer shown on task card
  - Total time per task
  - Weekly summary in Statistics

- **Rules**:
  - Only ONE task can be in progress at a time
  - Alert shown if attempting to start another task
  - Automatic save on completion

---

### 5. Statistics & Analytics

**Purpose:** Provide insights into productivity and progress

**Features:**
- **Weekly Summary**:
  - Date range display
  - Tasks completed this week
  - Hours tracked (formatted)
  - Current streak (consecutive days)

- **Stat Cards**:
  - Checkmark icon - Tasks Completed (green)
  - Clock icon - Hours Tracked (blue)
  - Flame icon - Current Streak (orange)

- **Overdue Tasks Section**:
  - Red warning indicator
  - List of overdue tasks
  - Task creation dates
  - Count badge

- **Export Functionality**:
  - "Export Summary" button
  - Share sheet integration
  - Text format export

**Navigation:**
- Accessible via hamburger menu from Brain Dump and Prioritize tabs

---

### 6. Settings & Configuration

**Purpose:** Manage app preferences and account settings

**Features:**
- **Account Management**:
  - User profile information
  - Authentication status
  - Logout option

- **Subscription Management** (Planned):
  - Current tier display (Free/Premium/Pro)
  - Upgrade options
  - Feature comparison

- **App Settings**:
  - Notification preferences
  - Data management
  - Privacy settings

**Navigation:**
- Accessible via hamburger menu from Brain Dump and Prioritize tabs

---

## UI/UX Design Principles

### Navigation Structure

**Bottom Toggle Bar** (Always visible):
- ✓ **Focus** (left): Main execution screen - minimal, clean
- 🎤 **Brain Dump** (center): Input and capture
- ⭐ **Prioritize** (right): Task selection and management

**Top Navigation**:
- **Focus Tab**: NO navigation bar (completely minimal)
- **Brain Dump Tab**: Title + hamburger menu (☰)
- **Prioritize Tab**: Title + hamburger menu (☰) + plus button (+)

### Visual Design

**Color Scheme**:
- Primary: Blue (#007AFF)
- Success: Green
- Warning: Orange
- Error: Red
- Background: White
- Text: Black/Gray

**Typography**:
- Headers: Bold, Title 2
- Subtitles: Medium, Subheadline
- Body: Regular, Body

**Spacing**:
- Consistent padding (16-20px horizontal)
- Vertical spacing (12-24px)
- Clean white backgrounds
- No unnecessary shadows or gradients

**Animations**:
- Tab switching: Haptic feedback
- State changes: Smooth transitions
- Recording: Pulsing animation
- Pull to refresh: Standard iOS behavior

---

## Technical Architecture

### Technology Stack
- **Platform**: iOS (SwiftUI)
- **Architecture**: MVVM (Model-View-ViewModel)
- **Data Persistence**: Core Data
- **Backend**: Supabase (Authentication, Cloud Sync)
- **Audio**: AVFoundation (Voice recording)

### Core Data Model

**TaskEntity**:
- `id`: UUID (required)
- `title`: String (required)
- `task_description`: String (optional)
- `category`: String (required) - "Work", "Personal", "Health", "Learning", "Finance"
- `state`: String (required) - "not_started", "in_progress", "completed"
- `is_focus`: Boolean (required) - Focus task flag
- `priority_order`: Int16 (required) - 0-4 for focus tasks
- `is_queued`: Boolean (required) - Queue status
- `user_id`: String (required) - Owner user ID
- `created_at`: Date (required)
- `updated_at`: Date (optional)
- `completed_at`: Date (optional)
- **Relationship**: `timeEntries` (one-to-many)

**TimeEntryEntity**:
- `id`: UUID (required)
- `start_time`: Date (required)
- `end_time`: Date (optional)
- `total_duration`: Float (required)
- **Relationship**: `task` (many-to-one)

**BrainDumpEntity**:
- `id`: UUID (required)
- `content`: String (required)
- `input_type`: String (required) - "text" or "voice"
- `duration`: Double (optional) - For voice recordings
- `created_at`: Date (required)
- `updated_at`: Date (optional)
- `user_id`: String (required)
- `extracted_tasks_count`: Int16 (default: 0)

### Services

**TaskService**:
- Create, read, update, delete tasks
- Focus task management
- State transitions with timer integration
- Task validation and business logic
- Automatic data migration

**AuthService**:
- User authentication (Supabase)
- Session management
- User profile

**MonetizationService**:
- Subscription tier management
- Voice usage tracking
- Feature gating

**TimeTrackingService**:
- Timer start/stop/pause
- Recovery mechanism
- Time entry persistence

### ViewModels

**FocusViewModel**:
- Focus tasks loading and refresh
- State management
- Task deletion
- Auto-refresh on tab switch

**PrioritizationViewModel**:
- Available tasks loading
- Selection management (1-5 limit)
- Quick task creation
- Auto-save with debouncing
- Validation

**BrainDumpViewModel**:
- Text/voice input modes
- Character counter
- Recording management
- Auto-save drafts
- Validation

---

## Monetization Strategy

### Free Tier
- Basic task management
- Up to 5 focus tasks
- Text brain dumps (unlimited)
- Voice brain dumps (limited)
- Local data storage

### Premium Tier (Planned)
- Unlimited voice brain dumps
- Extended recording time
- Cloud sync across devices
- Advanced statistics
- Export functionality

### Pro Tier (Planned)
- AI task extraction
- Priority recommendations
- Team collaboration
- API access
- White-label options

---

## Current Implementation Status

### ✅ Completed Features

1. **Authentication System**
   - Supabase integration
   - User login/logout
   - Session management

2. **Focus View**
   - Minimal UI (no top navigation)
   - Task card display with priority numbers
   - Three-state triage system (⬜ → ◧ → ◼)
   - Pull to refresh
   - Auto-refresh on tab switch
   - Empty state
   - Time tracking integration

3. **Prioritization View**
   - Task selection (1-5 limit)
   - Quick add task (+)
   - Selection counter with validation
   - Available/Selected tabs
   - Clean white background
   - Hamburger menu navigation

4. **Brain Dump**
   - Text input mode with auto-save
   - Voice input mode with recording
   - Character/duration limits
   - Usage tracking
   - Time warnings
   - Hamburger menu navigation
   - Brain Dump History list

5. **Time Tracking**
   - Automatic timer on state change
   - Timer recovery on app restart
   - Single task in-progress rule
   - Time entry persistence

6. **Statistics**
   - Weekly summary
   - Task completion tracking
   - Hours tracked
   - Streak calculation
   - Overdue tasks
   - Export functionality

7. **Data Management**
   - Core Data integration
   - Automatic migration for legacy tasks
   - Field validation
   - Error handling

8. **Navigation**
   - Bottom toggle (Focus/Brain Dump/Prioritize)
   - Conditional top navigation (hidden in Focus)
   - Hamburger menus
   - Tab switching with haptics

### 🚧 In Progress / Planned

1. **AI Integration**
   - Task extraction from brain dumps
   - Priority recommendations
   - Natural language processing

2. **Subscription Management**
   - Paywall implementation
   - Tier comparison screens
   - Purchase flow
   - Restore purchases

3. **Enhanced Statistics**
   - Productivity trends
   - Category breakdown
   - Time heatmaps
   - Goal tracking

4. **Cloud Sync**
   - Cross-device synchronization
   - Conflict resolution
   - Offline support

5. **Notifications**
   - Task reminders
   - Streak notifications
   - Daily planning prompts

6. **Onboarding**
   - First-time user experience
   - Feature tutorials
   - Sample tasks

---

## Design Decisions & Rationale

### Why 1-5 Tasks Only?
- **Cognitive Load**: Research shows people can effectively focus on 3-7 items
- **Decision Paralysis**: Limiting options reduces analysis paralysis
- **Clarity**: Forces users to really think about what matters most
- **Completion**: Smaller lists have higher completion rates

### Why Triage System (⬜ → ◧ → ◼)?
- **Visual Clarity**: Three simple states, easy to understand
- **Progress Tracking**: Middle state shows active work
- **Single Focus**: Enforces one task at a time in progress
- **Natural Flow**: Matches how work actually progresses

### Why Brain Dump?
- **Capture Everything**: Prevent lost ideas
- **Reduce Anxiety**: Get thoughts out of head
- **Process Later**: Separate capture from prioritization
- **Voice Option**: Faster than typing for some users

### Why Minimal Focus View?
- **Distraction-Free**: No navigation clutter
- **Clear Priority**: Just the tasks that matter
- **Reduced Overwhelm**: Simple, clean interface
- **Execution Mode**: Pure focus on doing, not organizing

---

## Known Issues & Technical Debt

### Current Issues

1. **Legacy Task Migration**
   - Old tasks may lack required fields (category, user_id, state)
   - Automatic migration runs on app start
   - May require fresh install for corrupted data

2. **Timer Recovery**
   - Edge cases with rapid app switching
   - Background time tracking limitations

3. **Data Validation**
   - Some Core Data validation errors still possible
   - Field defaults set at multiple levels

### Technical Debt

1. **Dependency Injection**
   - Some views create their own service instances
   - Should use consistent DI pattern

2. **Error Handling**
   - Generic error messages in some places
   - Could be more user-friendly

3. **Testing**
   - Limited unit test coverage
   - No UI tests yet

4. **Performance**
   - No pagination on large task lists
   - All tasks loaded at once

---

## Future Enhancements

### Short Term (1-3 months)
- Complete AI task extraction
- Implement subscription paywall
- Add notifications system
- Improve onboarding

### Medium Term (3-6 months)
- Cloud sync implementation
- Team collaboration features
- Advanced analytics
- Widget support

### Long Term (6-12 months)
- Apple Watch app
- Siri shortcuts
- Calendar integration
- Third-party integrations (Notion, Todoist, etc.)

---

## Success Metrics

### User Engagement
- Daily active users
- Tasks created per user
- Focus tasks completion rate
- Average session length
- Retention rate (D1, D7, D30)

### Product Performance
- Brain dump to task conversion rate
- Average number of focus tasks selected
- Time tracking adoption rate
- Voice vs. text usage ratio

### Business Metrics
- Free to paid conversion rate
- Monthly recurring revenue (MRR)
- Churn rate
- Customer lifetime value (LTV)

---

## Development Environment

### Requirements
- Xcode 15.0+
- iOS 16.0+ deployment target
- Swift 5.9+
- Supabase account

### Setup
1. Clone repository
2. Install dependencies (SPM)
3. Configure Supabase credentials
4. Build and run on simulator/device

### Project Structure
```
2square/
├── Models/           # Data models
├── Views/            # SwiftUI views
├── ViewModels/       # MVVM view models
├── Services/         # Business logic
├── Data/             # Core Data stack
├── Repositories/     # Data access layer
├── Design/           # Theme, constants
└── Utils/            # Helpers, extensions
```

---

## Conclusion

**2square** is a focused, opinionated task management app that helps users overcome analysis paralysis through simplicity and constraint. By limiting focus to just 1-5 tasks and using a minimalist triage system, it helps users get things done instead of getting lost in endless task lists.

The app's unique combination of brain dumping, forced prioritization, and minimal execution interface creates a workflow that reduces cognitive load while increasing productivity.

---

**Last Updated:** January 4, 2026
**Version:** 1.0 (Beta)
**Contact:** [Project Contact Info]
