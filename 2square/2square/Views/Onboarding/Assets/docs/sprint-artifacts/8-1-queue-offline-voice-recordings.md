# Story 8.1: Queue Offline Voice Recordings

Status: ready-for-dev

## Story

As a user,
I want my voice brain dumps to be saved even if I'm offline,
so that my thoughts are captured no matter where I am.

## Acceptance Criteria

1. **Given** my device is offline, **when** I record a voice brain dump, **then** the audio file is saved locally to a queue.
2. **Given** a queued recording, **when** I view the Brain Dump screen, **then** the UI shows the recording is "Pending upload".
3. **Given** multiple queued recordings, **when** they exist, **then** they are displayed with timestamps and statuses.
4. **Given** the queue, **when** recordings are added, **then** they are persisted in Core Data for tracking.

## Tasks / Subtasks

- [ ] **Task 1: Create Upload Queue Entity** (AC: #4)
    - [ ] Add `UploadQueueEntity` to Core Data model
    - [ ] Fields: id, audioFileURL, createdAt, status, retryCount
    - [ ] Status enum: pending, uploading, failed, completed

- [ ] **Task 2: Implement Offline Detection** (AC: #1)
    - [ ] Use `NWPathMonitor` to detect network status
    - [ ] Check connectivity before upload attempt
    - [ ] If offline, add to queue instead of uploading

- [ ] **Task 3: Create Queue Management Service** (AC: #1, #2)
    - [ ] Add methods to `AIService`:
        - `func queueRecording(_ audioURL: URL) async`
        - `func getQueuedRecordings() async -> [QueuedRecording]`
        - `func removeFromQueue(_ id: UUID) async`
    - [ ] Persist queue items to Core Data

- [ ] **Task 4: Update BrainDumpView UI** (AC: #2, #3)
    - [ ] Show queued recordings list
    - [ ] Display "Pending upload" badge
    - [ ] Show upload progress when online
    - [ ] Add manual retry option

- [ ] **Task 5: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 6: Manual Testing** (AC: #1-#4)
    - [ ] Enable Airplane Mode
    - [ ] Record voice memo
    - [ ] Verify saved to queue
    - [ ] Verify shown in UI as pending

## Dev Notes

**From `epics.md`:**
- Implements FR39, FR86: Queue offline voice recordings
- Prerequisites: Story 4.2 (voice recording), Story 4.3 (AI service)

### Technical Specifications

**Queue Status Flow:**
```
Offline Recording
    ↓
Add to UploadQueue (status = pending)
    ↓
Save to Core Data
    ↓
Display in UI as "Pending upload"
    ↓
[Story 8.2: Auto-upload when online]
```

### References

- [Epic 8](docs/epics.md#epic-8-offline-sync--data-recovery)
- [Story 4.2](docs/sprint-artifacts/4-2-voice-recording-and-local-storage.md)
- [Story 4.3](docs/sprint-artifacts/4-3-secure-ai-processing-via-edge-functions.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
