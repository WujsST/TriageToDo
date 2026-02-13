# Story 7.3: Subscription State Management

Status: ready-for-dev

## Story

As a user,
I want my subscription status to be correctly reflected across app sessions and devices, and for it to gracefully handle downgrades.

## Acceptance Criteria

1. **Given** I have an active subscription, **when** I close and reopen the app, or log in on a new device, **then** my premium status is correctly restored.
2. **Given** my subscription expires or is cancelled, **when** the expiration occurs, **then** my account gracefully downgrades to the Free tier, retaining all my data but limiting access to premium features.
3. **Given** the subscription view, **when** I access it, **then** a "Restore Purchases" button is available.
4. **Given** I tap "Restore Purchases", **when** the restore completes, **then** my subscription status is synced from Apple and updated in the app.

## Tasks / Subtasks

- [ ] **Task 1: Implement Subscription Sync** (AC: #1)
- [ ] **Task 2: Handle Expiration/Cancellation** (AC: #2)
- [ ] **Task 3: Implement Restore Purchases** (AC: #3, #4)
- [ ] **Task 4: Test Cross-Device Sync** (AC: #1)
- [ ] **Task 5: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 6: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR79-FR81: Subscription state management and restore
- Prerequisites: Story 7.2 (StoreKit implementation)

### References

- [Epic 7](docs/epics.md#story-73)
- [Story 7.2](docs/sprint-artifacts/7-2-in-app-purchase-with-storekit-2.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
