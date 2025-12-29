# Story 6.2: Real-time Timer Display

Status: ready-for-dev

## Story

As a user,
I want to see the running timer for my active task,
so that I am aware of how long I've been working.

## Acceptance Criteria

1. **Given** a task is in the ◧ state, **when** I view the task in the `FocusView`, **then** a real-time updating timer is displayed next to the task, showing the elapsed time.
2. **Given** the timer, **when** it updates, **then** the state is persisted every 60 seconds to prevent data loss.
3. **Given** the app restarts, **when** a timer is active, **then** the timer resumes from the correct elapsed time.
4. **Given** timer milestones (30min, 1h, 2h), **when** reached, **then** haptic feedback is triggered.

## Tasks / Subtasks

- [ ] **Task 1: Create Timer Display Component** (AC: #1)
- [ ] **Task 2: Implement Real-time Updates** (AC: #1)
- [ ] **Task 3: Persist Timer State** (AC: #2)
- [ ] **Task 4: Implement Timer Recovery** (AC: #3)
- [ ] **Task 5: Add Milestone Haptics** (AC: #4)
- [ ] **Task 6: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 7: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR51: Display elapsed time on ◧ tasks
- Implements FR53: Persist timer state every 60 seconds
- Implements FR17: Haptic feedback on timer milestones
- Prerequisites: Story 6.1 (timer service)

### Technical Specifications

**Timer Display:**
```
Format: HH:MM:SS (hours:minutes:seconds)
Update: Every 1 second
Persistence: Every 60 seconds
```

### References

- [Epic 6](docs/epics.md#story-62)
- [Story 6.1](docs/sprint-artifacts/6-1-automatic-timer-on-state-change.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
