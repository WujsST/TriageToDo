# Story 6.3: Manual Time Adjustment & Crash Recovery

Status: ready-for-dev

## Story

As a user,
I want to be able to manually correct a tracked time entry and recover from a crash,
so that I can trust the accuracy of my billable hours.

## Acceptance Criteria

1. **Given** a completed task with a logged time entry, **when** I long-press the time entry, **then** a UI appears allowing me to manually adjust the duration.
2. **Given** the adjustment UI, **when** I save changes, **then** the time entry is updated in Core Data.
3. **Given** the app crashes or is terminated while a task is in the ◧ state, **when** the app relaunches, **then** a prompt appears asking "Were you still working on [task]? Elapsed: X minutes".
4. **Given** the crash recovery prompt, **when** I respond, **then** I can accept (save time) or reject (discard time).

## Tasks / Subtasks

- [ ] **Task 1: Create Manual Adjustment UI** (AC: #1, #2)
- [ ] **Task 2: Implement Time Entry Update** (AC: #2)
- [ ] **Task 3: Detect App Termination** (AC: #3)
- [ ] **Task 4: Create Recovery Prompt** (AC: #3, #4)
- [ ] **Task 5: Implement Recovery Logic** (AC: #4)
- [ ] **Task 6: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 7: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR55: Manually adjust tracked time
- Implements FR54, FR90-FR93: Timer recovery after crash
- Prerequisites: Story 6.1 (timer), Story 6.2 (persistence)

### Technical Specifications

**Crash Recovery:**
```
App Launch:
├── Check for active TimeEntry (end_time = null)
├── If found:
│   ├── Calculate elapsed time
│   ├── Show recovery prompt
│   └── User choice: Accept or Reject
└── If not found: Normal startup
```

### References

- [Epic 6](docs/epics.md#story-63)
- [Story 6.1](docs/sprint-artifacts/6-1-automatic-timer-on-state-change.md)
- [Story 6.2](docs/sprint-artifacts/6-2-real-time-timer-display.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
