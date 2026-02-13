# Story 4.4: AI Task Extraction and Categorization

Status: ready-for-dev

## Story

As a user, after my voice memo is processed,
I want to see a list of automatically extracted and categorized tasks,
so that I can quickly review and organize them.

## Acceptance Criteria

1. **Given** the `AIService` has received processed tasks from the backend, **when** the user navigates to the categorization screen, **then** a list of tasks extracted from the voice memo is displayed, grouped by AI-suggested categories (Work, Personal, Health).
2. **Given** the categorization screen, **when** I view the tasks, **then** I can manually change the category of any task with a simple gesture (e.g., swipe).
3. **Given** extracted tasks, **when** I review them, **then** I can edit or delete any of the suggested tasks before finalizing them.
4. **Given** I have reviewed all tasks, **when** I tap "Add to Task List", **then** all tasks are saved to Core Data and appear in my task list.

## Tasks / Subtasks

- [ ] **Task 1: Create TaskCategorizationView** (AC: #1)
- [ ] **Task 2: Create TaskCategorizationViewModel** (AC: #1, #4)
- [ ] **Task 3: Implement Category Change Gesture** (AC: #2)
- [ ] **Task 4: Implement Edit Task** (AC: #3)
- [ ] **Task 5: Implement Delete Task** (AC: #3)
- [ ] **Task 6: Implement Save All Tasks** (AC: #4)
- [ ] **Task 7: Wire Up Navigation** (AC: #1, #4)
- [ ] **Task 8: Write Unit Tests** (AC: #1, #2, #3, #4)
- [ ] **Task 9: Manual Testing** (AC: #1, #2, #3, #4)

## Dev Notes

### Architecture Requirements

**From `epics.md`:**
- Implements FR26-FR30: AI task extraction and categorization
- Implements FR44: View transcription results
- Implements FR46-FR47: Task categories and error correction
- Prerequisites: Story 4.3 (AI processing)

### Technical Specifications

**Navigation Flow:**
```
BrainDumpView (Submit)
    ↓
AIService.processBrainDump()
    ↓
TaskCategorizationView (Review & Edit)
    ↓
Save to Core Data
    ↓
Navigate to TaskListView
```

### References

- [Epic 4](docs/epics.md#story-44)
- [Story 4.3](docs/sprint-artifacts/4-3-secure-ai-processing-via-edge-functions.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
