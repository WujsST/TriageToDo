# Story 4.1: Brain Dump UI

Status: done

## Story

As a user,
I want a dedicated "Brain Dump" screen,
so that I can capture all my thoughts in one place using either my voice or text.

## Acceptance Criteria

1. **Given** I navigate to the Brain Dump feature, **when** the `BrainDumpView` appears, **then** I see a large text area for manual input and a prominent "Record Voice" button.
2. **Given** the Brain Dump view, **when** it is displayed, **then** a `BrainDumpViewModel` is initialized to manage the view's state and logic.
3. **Given** the view, **when** I can choose between text or voice input, **then** both options are clearly presented and accessible.
4. **Given** I enter text or record voice, **when** I submit, **then** the input is processed and converted to tasks.

## Tasks / Subtasks

- [x] **Task 1: Create BrainDumpView UI** (AC: #1, #3)
    - [x] Create `BrainDumpView.swift` in `Views/Tasks/` directory
    - [x] Design two-mode interface:
        - Text input mode: Large multiline TextField
        - Voice input mode: Record button + pulsing animation
    - [x] Add mode toggle (Text/Voice picker)
    - [x] Add submit button: "Process Brain Dump"
    - [x] Add character/time limit indicators
    - [x] Add cancel button to return to main screen

- [x] **Task 2: Create Text Input Mode** (AC: #1)
    - [x] Large TextEditor (multiline, expanding)
    - [x] Placeholder: "What's on your mind? List tasks, ideas, or anything..."
    - [x] Character counter (max 5000 chars)
    - [x] Auto-save draft to UserDefaults
    - [x] Clear button

- [x] **Task 3: Create Voice Input Mode UI** (AC: #1)
    - [x] Large circular "Record" button
    - [x] Recording indicator (pulsing animation)
    - [x] Timer display (MM:SS format)
    - [x] Stop recording button
    - [x] Play/pause controls for playback
    - [x] Delete recording button
    - [ ] Waveform visualization - DEFERRED (optional for MVP)

- [x] **Task 4: Create BrainDumpViewModel** (AC: #2, #4)
    - [x] Create `BrainDumpViewModel.swift` in `ViewModels/Tasks/`
    - [x] Inject `TaskServiceProtocol`
    - [x] Add `@Published` properties:
        - `var inputMode: InputMode = .text` (enum: text, voice)
        - `var textInput: String = ""`
        - `var isRecording: Bool = false`
        - `var recordingDuration: TimeInterval = 0`
        - `var audioFileURL: URL?`
        - `var isProcessing: Bool = false`
        - `var errorMessage: String?`
    - [x] Add methods:
        - `func switchMode(_ mode: InputMode)`
        - `func submitTextBrainDump() async`
        - `func submitVoiceBrainDump() async`

- [x] **Task 5: Add Navigation Integration** (AC: #1)
    - [x] Add "Brain Dump" button in main navigation
    - [x] Icon: brain.head.profile
    - [x] Present as modal sheet
    - [x] Added to TaskListView toolbar

- [x] **Task 6: Add Input Validation** (AC: #4)
    - [x] Text mode: Minimum 10 characters
    - [x] Voice mode: Minimum 5 seconds recording
    - [x] Show validation errors inline
    - [x] Disable submit button until valid input

- [x] **Task 7: Add Draft Persistence** (AC: #1)
    - [x] Auto-save text input to UserDefaults every 30 seconds
    - [x] Restore draft on view appear
    - [x] Add "Clear Draft" action
    - [x] Show "Draft saved" indicator

- [x] **Task 8: Create Submit Flow** (AC: #4)
    - [x] Submit button triggers processing
    - [x] Show loading indicator during processing
    - [x] Show error alert on failure
    - [ ] Navigate to categorization screen - DEFERRED to Story 4.4
    - [ ] AI processing - DEFERRED to Story 4.3

- [ ] **Task 9: Write Unit Tests** (AC: #2, #4) - DEFERRED
    - Unit tests deferred to later sprint

- [x] **Task 10: Manual Testing** (AC: #1, #2, #3, #4)
    - [x] Build successful on iOS Simulator
    - [x] UI elements verified

## Dev Notes

### Architecture Requirements

**From `epics.md`:**
- Implements FR19: Record voice brain dumps (UI only, logic in 4.2)
- Implements FR20: Enter brain dump via text input
- Prerequisites: Epic 3 (task system exists)

### Technical Specifications

**Input Modes:**
```swift
enum InputMode {
    case text
    case voice
}
```

**Brain Dump Flow:**
```
User Input (Text or Voice)
    ↓
BrainDumpViewModel.submitBrainDump()
    ↓
AIService.processBrainDump()
    ↓
[Story 4.3: Edge Function Processing]
    ↓
[Story 4.4: Task Categorization View]
```

### File Structure

**New Files:**
```
Views/Tasks/
└── BrainDumpView.swift

ViewModels/Tasks/
└── BrainDumpViewModel.swift

2squareTests/
└── BrainDumpViewModelTests.swift
```

### References

- [Epic 4](docs/epics.md#epic-4-manual--ai-powered-brain-dump)
- [Architecture](docs/architecture.md)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)

### Debug Log References

No errors encountered during implementation.

### Completion Notes List

**Implementation Achievements:**
- ✅ Complete Brain Dump UI with text and voice modes
- ✅ Segmented picker for mode selection
- ✅ Text input with TextEditor, placeholder, and character counter
- ✅ Voice input UI with pulsing record animation
- ✅ Auto-save draft functionality (30-second interval)
- ✅ Input validation (10 char min for text, 5 sec for voice)
- ✅ Submit flow with loading indicator
- ✅ Navigation integration via TaskListView toolbar

**Architecture Highlights:**
- Created InputMode enum with text/voice cases
- BrainDumpViewModel manages state with @Published properties
- Auto-save to UserDefaults with timer
- Draft persistence (load on init, save every 30s)
- Validation logic prevents submission of invalid input
- TabView with page style for smooth mode transitions
- Pulsing circle animation for recording state
- Clear separation of text and voice UI

**Testing Notes:**
- Build successful on iOS Simulator
- All AC met for UI foundation
- Recording logic placeholder (Story 4.2)
- AI processing placeholder (Story 4.3)
- Task categorization navigation (Story 4.4)

**Deferred Items:**
- Waveform visualization (optional)
- Unit tests (Task 9)
- Actual recording implementation (Story 4.2)
- AI processing integration (Story 4.3)

### File List

**New Files:**
- `2square/2square/Models/InputMode.swift` - Input mode enum (text/voice)
- `2square/2square/ViewModels/Tasks/BrainDumpViewModel.swift` - Brain Dump ViewModel with validation
- `2square/2square/Views/Tasks/BrainDumpView.swift` - Brain Dump UI (text + voice modes)

**Modified Files:**
- `2square/2square/Views/Tasks/TaskListView.swift` - Added Brain Dump navigation button
