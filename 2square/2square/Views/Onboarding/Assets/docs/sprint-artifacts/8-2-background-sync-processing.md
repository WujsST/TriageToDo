# Story 8.2: Background Sync Processing

Status: ready-for-dev

## Story

As a user,
I want my queued recordings to upload automatically when I'm back online,
so that I don't have to manage it manually.

## Acceptance Criteria

1. **Given** I have voice recordings queued for upload, **when** my device reconnects to the internet, **then** the `AIService` automatically begins uploading the queued files to the `process-braindump` Edge Function.
2. **Given** uploads are processing, **when** a recording is successfully processed, **then** the new tasks appear in my task list.
3. **Given** processing completes, **when** it finishes, **then** I receive a notification that "Your offline brain dump has been processed."
4. **Given** upload failures, **when** they occur, **then** the system retries with exponential backoff up to 3 times.

## Tasks / Subtasks

- [ ] **Task 1: Implement Network Monitoring** (AC: #1)
    - [ ] Use `NWPathMonitor` to detect connectivity changes
    - [ ] Trigger upload when connection restored
    - [ ] Start background URL session

- [ ] **Task 2: Implement Background Upload** (AC: #1, #4)
    - [ ] Use `URLSession` background configuration
    - [ ] Upload queued recordings sequentially
    - [ ] Handle background app refresh
    - [ ] Implement retry logic with exponential backoff

- [ ] **Task 3: Process Upload Results** (AC: #2)
    - [ ] Parse Edge Function response
    - [ ] Create tasks from extracted data
    - [ ] Update queue status to completed
    - [ ] Remove processed files

- [ ] **Task 4: Implement Push Notifications** (AC: #3)
    - [ ] Request notification permission (from Story 1.4)
    - [ ] Send local notification on completion
    - [ ] Include task count in notification
    - [ ] Handle notification tap (navigate to tasks)

- [ ] **Task 5: Implement Retry Logic** (AC: #4)
    - [ ] Track retry count in queue entity
    - [ ] Exponential backoff: 5s, 15s, 45s
    - [ ] Max 3 retries
    - [ ] Mark as failed after max retries

- [ ] **Task 6: Handle Edge Cases** (AC: #1-#4)
    - [ ] App terminated during upload
    - [ ] Network lost during upload
    - [ ] Duplicate uploads (idempotency)
    - [ ] Partial failures (some tasks created)

- [ ] **Task 7: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 8: Manual Testing** (AC: #1-#4)
    - [ ] Queue recording while offline
    - [ ] Go online, verify auto-upload
    - [ ] Verify notification appears
    - [ ] Verify tasks created
    - [ ] Test retry on failure

## Dev Notes

**From `epics.md`:**
- Implements FR40, FR87-FR89: Background sync and processing
- Prerequisites: Story 8.1 (upload queue)

### Technical Specifications

**Background Upload Flow:**
```
Network Restored
    ↓
Fetch Queued Recordings (status = pending)
    ↓
For each recording:
    ├── Upload to Edge Function
    ├── Await processing
    ├── Create tasks from results
    ├── Send notification
    └── Mark as completed
```

**Retry Strategy:**
```
Attempt 1: Immediate
Attempt 2: Wait 5 seconds
Attempt 3: Wait 15 seconds
Attempt 4: Wait 45 seconds
Failed: Mark as failed, notify user
```

### References

- [Epic 8](docs/epics.md#story-82)
- [Story 8.1](docs/sprint-artifacts/8-1-queue-offline-voice-recordings.md)
- [Story 4.3](docs/sprint-artifacts/4-3-secure-ai-processing-via-edge-functions.md)
- [Background Tasks](https://developer.apple.com/documentation/backgroundtasks)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
