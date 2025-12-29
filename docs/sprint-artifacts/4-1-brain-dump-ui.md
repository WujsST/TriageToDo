# Story 4.1: Brain Dump UI

Status: ready-for-dev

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

- [ ] **Task 1: Create BrainDumpView UI** (AC: #1, #3)
    - [ ] Create `BrainDumpView.swift` in `Views/Tasks/` directory
    - [ ] Design two-mode interface:
        - Text input mode: Large multiline TextField
        - Voice input mode: Record button + waveform visualization
    - [ ] Add mode toggle (Text/Voice tabs)
    - [ ] Add submit button: "Process Brain Dump"
    - [ ] Add character/time limit indicators
    - [ ] Add cancel button to return to main screen

- [ ] **Task 2: Create Text Input Mode** (AC: #1)
    - [ ] Large TextEditor (multiline, expanding)
    - [ ] Placeholder: "What's on your mind? List tasks, ideas, or anything..."
    - [ ] Character counter (max 5000 chars)
    - [ ] Auto-save draft to UserDefaults
    - [ ] Clear button

- [ ] **Task 3: Create Voice Input Mode UI** (AC: #1)
    - [ ] Large circular "Record" button
    - [ ] Recording indicator (pulsing animation)
    - [ ] Timer display (MM:SS format)
    - [ ] Waveform visualization (optional for MVP)
    - [ ] Stop recording button
    - [ ] Play/pause controls for playback
    - [ ] Delete recording button

- [ ] **Task 4: Create BrainDumpViewModel** (AC: #2, #4)
    - [ ] Create `BrainDumpViewModel.swift` in `ViewModels/Tasks/`
    - [ ] Inject `AIServiceProtocol` and `TaskServiceProtocol`
    - [ ] Add `@Published` properties:
        - `var inputMode: InputMode = .text` (enum: text, voice)
        - `var textInput: String = ""`
        - `var isRecording: Bool = false`
        - `var recordingDuration: TimeInterval = 0`
        - `var audioFileURL: URL?`
        - `var isProcessing: Bool = false`
        - `var errorMessage: String?`
    - [ ] Add methods:
        - `func switchMode(_ mode: InputMode)`
        - `func submitTextBrainDump() async`
        - `func submitVoiceBrainDump() async`
        - `func processBrainDump() async`

- [ ] **Task 5: Add Navigation Integration** (AC: #1)
    - [ ] Add "Brain Dump" tab or button in main navigation
    - [ ] Icon: 🧠 or 💭 brain/thought bubble
    - [ ] Present as modal sheet or navigation push
    - [ ] Add to tab bar if using TabView

- [ ] **Task 6: Add Input Validation** (AC: #4)
    - [ ] Text mode: Minimum 10 characters
    - [ ] Voice mode: Minimum 5 seconds recording
    - [ ] Show validation errors inline
    - [ ] Disable submit button until valid input

- [ ] **Task 7: Add Draft Persistence** (AC: #1)
    - [ ] Auto-save text input to UserDefaults every 30 seconds
    - [ ] Restore draft on view appear
    - [ ] Add "Clear Draft" action
    - [ ] Show "Draft saved" indicator

- [ ] **Task 8: Create Submit Flow** (AC: #4)
    - [ ] Submit button triggers processing
    - [ ] Show loading indicator during processing
    - [ ] Navigate to categorization screen on success (Story 4.4)
    - [ ] Show error alert on failure
    - [ ] Option to retry on error

- [ ] **Task 9: Write Unit Tests** (AC: #2, #4)
    - [ ] Create `BrainDumpViewModelTests.swift`
    - [ ] Test mode switching
    - [ ] Test text validation
    - [ ] Test submit flow (mock AI service)
    - [ ] Test draft persistence

- [ ] **Task 10: Manual Testing** (AC: #1, #2, #3, #4)
    - [ ] Navigate to Brain Dump view
    - [ ] Test text mode:
        - Enter text
        - Verify character counter updates
        - Verify draft auto-saves
        - Clear draft
    - [ ] Test voice mode (UI only - recording in Story 4.2):
        - Verify record button shows
        - Verify UI elements present
    - [ ] Test mode toggle
    - [ ] Test validation errors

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
