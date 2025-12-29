# Story 3.5: Task Limits and Queue

Status: ready-for-dev

## Story

As a user,
I want the app to limit my active tasks,
so that I am not overwhelmed by an endless list.

## Acceptance Criteria

1. **Given** I have 20 active tasks, **when** I try to create a 21st task, **then** the task is added to a separate "Queue".
2. **Given** I have queued tasks, **when** I navigate to the queue view, **then** I can view my queued tasks on a separate screen or section.
3. **Given** queued tasks exist, **when** an active task slot becomes available, **then** I can promote a task from queue to active list.
4. **Given** the queue system, **when** it is implemented, **then** the active task limit is enforced globally.

## Tasks / Subtasks

- [ ] **Task 1: Add Task Limit Constants** (AC: #1, #4)
    - [ ] Add to `Constants.swift`:
        - `static let maxActiveTasks = 20`
    - [ ] Document limit in architecture notes

- [ ] **Task 2: Update Task Creation Logic** (AC: #1)
    - [ ] In `TaskService.createTask()`:
        - Count current active tasks (where `is_queued = false`)
        - If count >= 20, set `is_queued = true` on new task
        - If count < 20, set `is_queued = false`
    - [ ] Show user feedback when task added to queue

- [ ] **Task 3: Create QueueView UI** (AC: #2)
    - [ ] Create `QueueView.swift` in `Views/Tasks/` directory
    - [ ] Show list of queued tasks (where `is_queued = true`)
    - [ ] Add "Promote" button/action for each queued task
    - [ ] Add empty state when queue is empty
    - [ ] Add navigation from main task list

- [ ] **Task 4: Create QueueViewModel** (AC: #2, #3)
    - [ ] Create `QueueViewModel.swift`
    - [ ] Inject `TaskServiceProtocol`
    - [ ] Add methods:
        - `func fetchQueuedTasks() async`
        - `func promoteTask(_ task: Task) async`
    - [ ] Manage loading and error states

- [ ] **Task 5: Implement Promote Logic** (AC: #3)
    - [ ] Add to `TaskService`:
        - `func promoteTask(_ taskId: UUID) async throws`
    - [ ] Check if active task count < 20
    - [ ] If yes: set `is_queued = false`
    - [ ] If no: throw error "Active task limit reached"
    - [ ] Refresh task lists

- [ ] **Task 6: Update TaskListView** (AC: #2)
    - [ ] Add tab or section showing queue count
    - [ ] Add navigation button to QueueView
    - [ ] Show badge with queued task count

- [ ] **Task 7: Add Auto-Promote Logic** (AC: #3)
    - [ ] When active task deleted/completed:
        - Check if queue has tasks
        - If yes, auto-promote oldest queued task
        - Show notification: "Task promoted from queue"

- [ ] **Task 8: Write Unit Tests** (AC: #1, #2, #3, #4)
    - [ ] Test task creation at limit (task should be queued)
    - [ ] Test task creation under limit (task should be active)
    - [ ] Test promote logic
    - [ ] Test auto-promote on task completion

- [ ] **Task 9: Manual Testing** (AC: #1, #2, #3, #4)
    - [ ] Create 20 active tasks
    - [ ] Create 21st task - verify goes to queue
    - [ ] Navigate to queue view
    - [ ] Promote task from queue
    - [ ] Complete active task - verify auto-promote

## Dev Notes

### Architecture Requirements

**From `epics.md`:**
- Implements FR8: Maximum 20 active tasks limit
- Implements FR9: Tasks exceeding limit moved to queue
- Implements FR10: Promote queued tasks to active
- Prerequisites: Story 3.1 (task creation exists)

### Technical Specifications

**Task Limit Logic:**
```
Create Task:
├── Count active tasks (is_queued = false)
├── If count < 20: Create as active (is_queued = false)
└── If count >= 20: Create as queued (is_queued = true)
```

**Auto-Promote Logic:**
```
On Task Delete/Complete:
├── Count active tasks
├── If count < 20 AND queue not empty:
│   ├── Get oldest queued task
│   └── Set is_queued = false
└── Refresh UI
```

### File Structure

**New Files:**
```
Views/Tasks/
└── QueueView.swift

ViewModels/Tasks/
└── QueueViewModel.swift
```

### References

- [Epic 3](docs/epics.md#story-35)
- [Story 3.1](docs/sprint-artifacts/3-1-manual-task-creation-display.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
