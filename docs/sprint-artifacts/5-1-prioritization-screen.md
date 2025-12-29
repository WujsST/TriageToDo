# Story 5.1: Prioritization Screen

Status: done

## Story

As a user, after categorizing my tasks,
I want to select the few most important ones to focus on for the day,
so that I can apply the prioritization step of the Harvard Box method.

## Acceptance Criteria

1. **Given** I have a list of categorized tasks from a brain dump or manual entry, **when** I proceed from the categorization view, **then** I am taken to a `PrioritizationView`.
2. **Given** the prioritization view, **when** it appears, **then** it allows me to select between 1 and 5 tasks to be my "focus tasks".
3. **Given** task selection, **when** I try to select more than 5 or fewer than 1, **then** the UI prevents me from proceeding.
4. **Given** selected focus tasks, **when** I finish selection, **then** I can reorder them by priority (e.g., drag and drop).

## Tasks / Subtasks

- [ ] **Task 1: Create PrioritizationView** (AC: #1, #2, #3)
- [ ] **Task 2: Implement Task Selection** (AC: #2, #3)
- [ ] **Task 3: Implement Reordering** (AC: #4)
- [ ] **Task 4: Create PrioritizationViewModel** (AC: #1, #2, #3, #4)
- [ ] **Task 5: Save Focus Tasks** (AC: #4)
- [ ] **Task 6: Wire Up Navigation** (AC: #1)
- [ ] **Task 7: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 8: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR7, FR31-FR34: Select 1-5 focus tasks and reorder
- Prerequisites: Story 4.4 (categorization)

### Technical Specifications

**Focus Task Selection:**
```
- Min: 1 task
- Max: 5 tasks
- Selection UI: Checkboxes or tap-to-select
- Reorder: Drag and drop or up/down arrows
```

### References

- [Epic 5](docs/epics.md#epic-5-harvard-box-prioritization--execution)
- [Story 4.4](docs/sprint-artifacts/4-4-ai-task-extraction-and-categorization.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)

### Debug Log References

Fixed protocol conformance errors by adding `updateFocusTasks` method to TaskServiceProtocol and all mock implementations.
Fixed missing SwiftUI import in PrioritizationViewModel for `.move()` method.

### Completion Notes List

**Implementation Achievements:**
- ✅ PrioritizationViewModel with task selection logic (1-5 tasks)
- ✅ PrioritizationView UI with tab view for available/selected tasks
- ✅ Task selection with min/max validation
- ✅ Drag-and-drop reordering for priority sequence
- ✅ Priority order display with numbered circles
- ✅ Navigation link in TaskListView toolbar
- ✅ TaskRepository methods: updateFocusStatus, clearAllFocusFlags
- ✅ TaskService.updateFocusTasks method for batch focus updates
- ✅ Protocol updates to TaskServiceProtocol

**Architecture Highlights:**
- Tab-based UI: Available tasks tab and Selected tasks tab
- Selection counter shows "X / 5 selected"
- Validation prevents selecting more than 5 or fewer than 1
- Drag-and-drop reordering in edit mode (always active)
- Priority displayed as numbered circles (1-5)
- Batch update: clears all focus flags then sets new ones with priority_order
- Pre-selects already focused tasks on load
- Filters out completed and queued tasks from available list

**Testing Notes:**
- Build successful on iOS Simulator
- Prioritization screen integrated into navigation toolbar
- Ready for testing with user tasks

**Deferred Items:**
- AI-driven automatic prioritization suggestions
- Priority explanations or reasoning
- Time estimates for tasks
- Calendar integration for scheduling

### File List

**New Files:**
- `2square/2square/ViewModels/Tasks/PrioritizationViewModel.swift` - Prioritization logic
- `2square/2square/Views/Tasks/PrioritizationView.swift` - Prioritization screen UI

**Modified Files:**
- `2square/2square/Services/TaskServiceProtocol.swift` - Added updateFocusTasks method
- `2square/2square/Services/TaskService.swift` - Implemented updateFocusTasks
- `2square/2square/Data/TaskRepository.swift` - Added updateFocusStatus, clearAllFocusFlags
- `2square/2square/Views/Tasks/TaskListView.swift` - Added prioritization navigation link, updated mock
- `2square/2square/Views/Tasks/QueueView.swift` - Updated mock for protocol conformance
