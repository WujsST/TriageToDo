# Story 6.4: Basic Weekly Stats Dashboard

Status: ready-for-dev

## Story

As a user,
I want to see a summary of my weekly accomplishments,
so that I can review my progress.

## Acceptance Criteria

1. **Given** I have completed tasks during the week, **when** I navigate to the `StatsView`, **then** I see a dashboard displaying total tasks completed this week, total hours tracked this week, and my current daily streak.
2. **Given** the stats dashboard, **when** it displays, **then** I see a list of any high-priority tasks that are overdue.
3. **Given** the weekly summary, **when** I view it, **then** I can export this summary as a simple text block to my clipboard or share sheet.
4. **Given** the stats view, **when** I access it, **then** the data is calculated from Core Data time entries and completed tasks.

## Tasks / Subtasks

- [ ] **Task 1: Create StatsView** (AC: #1, #2, #3)
- [ ] **Task 2: Create StatsViewModel** (AC: #1, #2, #4)
- [ ] **Task 3: Calculate Weekly Metrics** (AC: #1, #4)
- [ ] **Task 4: Calculate Streak** (AC: #1)
- [ ] **Task 5: Show Overdue Tasks** (AC: #2)
- [ ] **Task 6: Implement Export** (AC: #3)
- [ ] **Task 7: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 8: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR56-FR62: Weekly stats dashboard
- Prerequisites: Story 6.1 (time entries exist)

### Technical Specifications

**Stats Calculations:**
```
- Tasks Completed This Week: COUNT(tasks WHERE state = completed AND completed_at >= start_of_week)
- Hours Tracked: SUM(time_entries.total_duration WHERE start_time >= start_of_week)
- Streak: Consecutive days with at least 1 completed task
- Overdue Tasks: Tasks WHERE is_focus = true AND created_at < 7 days ago AND state != completed
```

### References

- [Epic 6](docs/epics.md#story-64)
- [Story 6.1](docs/sprint-artifacts/6-1-automatic-timer-on-state-change.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
