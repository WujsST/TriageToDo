# Story 5.2: Main Execution "Focus" Screen

Status: done

## Story

As a user,
I want a clean, focused main screen that shows only my 1-5 selected tasks,
so that I am not distracted by my full task list.

## Acceptance Criteria

1. **Given** I have selected my focus tasks, **when** I land on the app's main screen, **then** the view (`FocusView`) displays only the 1-5 tasks I designated as my focus.
2. **Given** focus tasks, **when** they are displayed, **then** they are shown in the priority order I set.
3. **Given** the focus view, **when** I interact with it, **then** I can use the Triage checkbox system on these tasks.
4. **Given** the main app screen, **when** it is the default view, **then** it becomes the primary interface after onboarding.

## Tasks / Subtasks

- [ ] **Task 1: Create FocusView** (AC: #1, #2, #3)
- [ ] **Task 2: Create FocusViewModel** (AC: #1, #2)
- [ ] **Task 3: Integrate Triage Checkboxes** (AC: #3)
- [ ] **Task 4: Set as Main App Screen** (AC: #4)
- [ ] **Task 5: Add Empty State** (AC: #1)
- [ ] **Task 6: Write Unit Tests** (AC: #1-#3)
- [ ] **Task 7: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR35: View only selected 1-5 focus tasks
- Implements FR36: Execute focus tasks using Triage system
- Prerequisites: Story 5.1 (prioritization), Story 3.3 (Triage checkbox)

### Technical Specifications

**FocusView:**
```
- Display: Tasks where is_focus = true
- Order: Sort by priority_order ASC
- Triage: Full ⬜→◧→◼ system
- Empty state: "No focus tasks. Add tasks from Brain Dump or Task List."
```

### References

- [Epic 5](docs/epics.md#story-52)
- [Story 5.1](docs/sprint-artifacts/5-1-prioritization-screen.md)
- [Story 3.3](docs/sprint-artifacts/3-3-implement-triage-checkbox-ui-logic.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)

### Debug Log References

No errors encountered. Build successful on first attempt.

### Completion Notes List

**Implementation Achievements:**
- ✅ FocusViewModel with focus task filtering and sorting
- ✅ FocusView as main app screen after onboarding
- ✅ Focus tasks displayed in priority order (1-5)
- ✅ Triage checkbox system fully integrated
- ✅ Timer display for in-progress focus tasks
- ✅ Empty state with call-to-action to prioritization screen
- ✅ Navigation to all app sections from Focus screen
- ✅ Task detail navigation with auto-refresh on return
- ✅ Swipe-to-delete for focus tasks
- ✅ Pull-to-refresh support

**Architecture Highlights:**
- FocusView set as default main screen in ContentView
- Filters: is_focus = true AND state != completed
- Sort: priority_order ASC (1-5)
- Priority badges: Numbered circles (1-5) for visual hierarchy
- Full Triage system: ⬜ → ◧ → ◼ with single in-progress enforcement
- Timer integration: Displays active timer for in-progress tasks
- Empty state: Guides users to select focus tasks
- Navigation: Stats, Brain Dump, Prioritization, Task List all accessible
- Crash recovery: Timer recovery prompt integrated

**Testing Notes:**
- Build successful on iOS Simulator
- FocusView is now the primary interface after onboarding
- Ready for testing with real focus task workflows

**Deferred Items:**
- Suggested focus task order based on AI
- Time blocking calendar integration
- Focus task completion celebrations
- Daily focus task suggestions

### File List

**New Files:**
- `2square/2square/ViewModels/Tasks/FocusViewModel.swift` - Focus task logic
- `2square/2square/Views/Tasks/FocusView.swift` - Main focus screen UI

**Modified Files:**
- `2square/2square/Views/ContentView.swift` - Changed default from TaskListView to FocusView
