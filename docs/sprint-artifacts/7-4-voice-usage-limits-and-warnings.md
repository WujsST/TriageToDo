# Story 7.4: Voice Usage Limits and Warnings

Status: ready-for-dev

## Story

As a user on a limited plan,
I want to know how much of my voice brain dump quota I have used,
so that I can manage my usage.

## Acceptance Criteria

1. **Given** I am on a Free or Basic plan, **when** I am on the `BrainDumpView`, **then** the UI displays how many voice minutes I have remaining for the month.
2. **Given** I am recording, **when** I reach 80% of my per-session time limit (e.g., 4 out of 5 mins), **then** a non-intrusive warning appears.
3. **Given** I reach my time limit, **when** the limit is hit, **then** recording stops automatically.
4. **Given** I have exhausted my monthly quota, **when** I try to record, **then** an upgrade prompt with credit pack options is shown.

## Tasks / Subtasks

- [ ] **Task 1: Track Voice Usage** (AC: #1)
- [ ] **Task 2: Display Usage Indicator** (AC: #1)
- [ ] **Task 3: Implement Session Warnings** (AC: #2, #3)
- [ ] **Task 4: Handle Quota Exhaustion** (AC: #4)
- [ ] **Task 5: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 6: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR24-FR25: Voice usage limits and warnings
- Prerequisites: Story 4.2 (voice recording), Story 7.1 (monetization)

### References

- [Epic 7](docs/epics.md#story-74)
- [Story 4.2](docs/sprint-artifacts/4-2-voice-recording-and-local-storage.md)
- [Story 7.1](docs/sprint-artifacts/7-1-implement-subscription-tiers-feature-gating.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
