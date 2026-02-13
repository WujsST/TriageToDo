# Story 4.5: Voice Data Privacy

Status: ready-for-dev

## Story

As a user,
I want my voice recordings to be deleted after processing,
so that my privacy is protected.

## Acceptance Criteria

1. **Given** an audio file has been successfully transcribed, **when** the `AIService` confirms successful processing, **then** the local, encrypted audio file is automatically deleted from the device.
2. **Given** a user preference, **when** it exists in settings, **then** users can configure deletion behavior (e.g., "Delete immediately" vs. "Keep for 7 days").
3. **Given** the deletion policy, **when** it is executed, **then** both the encrypted audio file and metadata are removed.
4. **Given** failed processing, **when** transcription fails, **then** the audio file is retained for retry but deleted after 7 days.

## Tasks / Subtasks

- [ ] **Task 1: Implement Auto-Delete on Success** (AC: #1)
- [ ] **Task 2: Create Settings View for Retention** (AC: #2)
- [ ] **Task 3: Implement Retention Policies** (AC: #2)
- [ ] **Task 4: Handle Failed Processing** (AC: #4)
- [ ] **Task 5: Cleanup Orphaned Files** (AC: #3)
- [ ] **Task 6: Write Unit Tests** (AC: #1, #2, #3, #4)
- [ ] **Task 7: Manual Testing** (AC: #1, #2, #3, #4)

## Dev Notes

### Architecture Requirements

**From `epics.md`:**
- Implements FR48: Delete audio files after transcription
- Privacy-first approach: Minimize data retention

### Technical Specifications

**Deletion Policies:**
```
- Immediate: Delete after successful transcription (default)
- 1 day: Retain for 24 hours
- 7 days: Retain for 1 week (max)
- Failed: Retain failed recordings for retry (7 day max)
```

### References

- [Epic 4](docs/epics.md#story-45)
- [Story 4.2](docs/sprint-artifacts/4-2-voice-recording-and-local-storage.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
