# Story 6.1: Automatic Timer on State Change

Status: ready-for-dev

## Story

As a user,
I want a timer to start and stop automatically when I change a task's Triage state,
so that my work is tracked with zero effort.

## Acceptance Criteria

1. **Given** I have a focus task in the ⬜ state, **when** I tap the checkbox to transition it to ◧, **then** a timer is automatically started and associated with that task.
2. **Given** a task in ◧ state with active timer, **when** I tap the checkbox again to transition it to ◼, **then** the timer stops, and the total duration is saved to a `TimeEntry` entity in Core Data, linked to the task.
3. **Given** the timer, **when** it is running, **then** it persists across app restarts and crashes.
4. **Given** multiple time entries, **when** a task is completed, **then** all time entries are linked to that task for reporting.

## Tasks / Subtasks

- [ ] **Task 1: Create TimeTrackingService** (AC: #1, #2, #3)
- [ ] **Task 2: Implement Timer Start Logic** (AC: #1)
- [ ] **Task 3: Implement Timer Stop Logic** (AC: #2)
- [ ] **Task 4: Create TimeEntry in Core Data** (AC: #2, #4)
- [ ] **Task 5: Persist Timer State** (AC: #3)
- [ ] **Task 6: Integrate with Triage Checkbox** (AC: #1, #2)
- [ ] **Task 7: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 8: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR49-FR50: Auto start/stop timer on state changes
- Implements FR52: Display total tracked time
- Prerequisites: Story 3.3 (Triage system), Story 1.2 (TimeEntry entity)

### Technical Specifications

**Timer Flow:**
```
⬜ → ◧: Start Timer
    ├── Create TimeEntry (start_time = now, end_time = null)
    ├── Save to Core Data
    └── Start background timer

◧ → ◼: Stop Timer
    ├── Get active TimeEntry
    ├── Set end_time = now
    ├── Calculate total_duration
    └── Save to Core Data
```

### References

- [Epic 6](docs/epics.md#epic-6-automatic-time-tracking--analytics)
- [Story 1.2](docs/sprint-artifacts/1-2-core-data-stack-implementation.md)
- [Story 3.3](docs/sprint-artifacts/3-3-implement-triage-checkbox-ui-logic.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
