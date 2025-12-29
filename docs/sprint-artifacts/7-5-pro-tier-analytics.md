# Story 7.5: Pro-Tier Analytics

Status: ready-for-dev

## Story

As a Pro user,
I want to access advanced analytics,
so that I can gain deeper insights into my productivity.

## Acceptance Criteria

1. **Given** I am a Pro subscriber, **when** I navigate to the `StatsView`, **then** I see additional charts and data for monthly and yearly trends.
2. **Given** the Pro analytics, **when** displayed, **then** I see task completion rates by category and average task duration by category.
3. **Given** I am a Free or Basic user, **when** I access the stats view, **then** advanced analytics are hidden with an upgrade prompt.
4. **Given** the analytics, **when** they are calculated, **then** they use historical data from Core Data time entries and completed tasks.

## Tasks / Subtasks

- [ ] **Task 1: Create Advanced Analytics Views** (AC: #1, #2)
- [ ] **Task 2: Implement Trend Calculations** (AC: #1, #4)
- [ ] **Task 3: Implement Category Analytics** (AC: #2, #4)
- [ ] **Task 4: Add Feature Gating** (AC: #3)
- [ ] **Task 5: Create Charts/Visualizations** (AC: #1, #2)
- [ ] **Task 6: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 7: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR63-FR66: Pro-tier advanced analytics
- Prerequisites: Story 6.4 (basic stats), Story 7.1 (monetization)

### Technical Specifications

**Pro Analytics:**
```
- Monthly trends: Tasks completed per week for last 12 weeks
- Yearly trends: Tasks completed per month for last 12 months
- Completion rate by category: % completed per category
- Avg duration by category: Average time per task per category
```

### References

- [Epic 7](docs/epics.md#story-75)
- [Story 6.4](docs/sprint-artifacts/6-4-basic-weekly-stats-dashboard.md)
- [Story 7.1](docs/sprint-artifacts/7-1-implement-subscription-tiers-feature-gating.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
