# Story 1.4: Basic App Permissions

Status: ready-for-dev

## Story

As a user,
I want the app to request necessary permissions upfront,
so that I understand why it needs access to my microphone and notifications.

## Acceptance Criteria

1. **Given** the app is launched for the first time, **when** the onboarding process begins, **then** the system prompts for Microphone access with a clear explanation for the AI Voice Brain Dump feature.
2. **Given** the onboarding process, **when** notification permission is requested, **then** the system prompts for Notification access with a clear explanation for timer alerts and reminders.
3. **Given** permission requests, **when** the user grants or denies permissions, **then** the app handles both states gracefully without crashing.
4. **Given** denied microphone permission, **when** the user attempts to use voice recording, **then** the app displays a clear message explaining how to enable the permission in Settings.

## Tasks / Subtasks

- [ ] **Task 1: Configure Info.plist for Permission Descriptions** (AC: #1, #2)
    - [ ] Add `NSMicrophoneUsageDescription` key to `Info.plist`
    - [ ] Set value to clear, user-friendly explanation: "TriageToDo uses your microphone to record voice brain dumps. These recordings are transcribed by AI to create tasks automatically."
    - [ ] Add `NSUserNotificationsUsageDescription` key to `Info.plist` (iOS 17+)
    - [ ] Set value to: "TriageToDo sends notifications for timer alerts and task reminders to help you stay focused."

- [ ] **Task 2: Create PermissionManager Service** (AC: #1, #2, #3)
    - [ ] Create `PermissionManager.swift` file in `Services/` directory
    - [ ] Implement protocol `PermissionManagerProtocol` with methods:
        - `func requestMicrophonePermission() async -> Bool`
        - `func requestNotificationPermission() async -> Bool`
        - `func checkMicrophonePermissionStatus() -> PermissionStatus`
        - `func checkNotificationPermissionStatus() async -> PermissionStatus`
        - `func openAppSettings()`
    - [ ] Define `PermissionStatus` enum with cases: `.authorized`, `.denied`, `.notDetermined`, `.restricted`
    - [ ] Implement concrete `PermissionManager` class conforming to protocol
    - [ ] Use `AVFoundation.AVCaptureDevice.requestAccess(for: .audio)` for microphone
    - [ ] Use `UNUserNotificationCenter.current().requestAuthorization()` for notifications
    - [ ] Handle all permission states correctly (authorized, denied, not determined, restricted)

- [ ] **Task 3: Implement Permission UI Components** (AC: #1, #2, #4)
    - [ ] Create `PermissionRequestView.swift` in `Views/Onboarding/` directory
    - [ ] Design view with:
        - Permission icon (microphone/notification bell)
        - Clear headline explaining why permission is needed
        - Bullet points with specific use cases
        - "Allow" button that triggers permission request
        - "Not Now" button that defers permission (graceful degradation)
    - [ ] Create `PermissionDeniedAlertView.swift` for showing alerts when permission denied
    - [ ] Alert should include:
        - Explanation of feature limitation
        - "Open Settings" button using `PermissionManager.openAppSettings()`
        - "Cancel" button to dismiss

- [ ] **Task 4: Integrate Permissions into Onboarding Flow** (AC: #1, #2, #3)
    - [ ] Modify onboarding flow to show permission requests at appropriate times
    - [ ] **IMPORTANT:** Request microphone permission ONLY when user taps "Record Voice" for first time (not on app launch)
    - [ ] Request notification permission during onboarding tutorial after explaining timer feature
    - [ ] Store permission request state in UserDefaults to avoid repeated prompts
    - [ ] Implement graceful degradation:
        - If microphone denied: disable voice recording button, show info tooltip
        - If notifications denied: disable notification features, continue app normally

- [ ] **Task 5: Add Permission Check to Voice Recording Feature** (AC: #4)
    - [ ] Before allowing voice recording (Story 4.2), check microphone permission status
    - [ ] If permission is `.notDetermined`, request permission
    - [ ] If permission is `.denied` or `.restricted`, show `PermissionDeniedAlertView`
    - [ ] If permission is `.authorized`, proceed with recording
    - [ ] Add visual indicator on record button when microphone permission is denied (e.g., disabled state)

- [ ] **Task 6: Write Unit Tests for PermissionManager** (AC: #1, #2, #3)
    - [ ] Create `PermissionManagerTests.swift` in `2squareTests` target
    - [ ] Mock permission requests for testing (use protocol for dependency injection)
    - [ ] Test `requestMicrophonePermission()` - verify correct AVFoundation call
    - [ ] Test `requestNotificationPermission()` - verify correct UNUserNotificationCenter call
    - [ ] Test `checkMicrophonePermissionStatus()` - verify all status cases handled
    - [ ] Test `checkNotificationPermissionStatus()` - verify async status check
    - [ ] Test `openAppSettings()` - verify correct URL scheme is used

- [ ] **Task 7: Manual Testing & Validation** (AC: #1, #2, #3, #4)
    - [ ] Reset app on simulator to trigger first-time permission flow
    - [ ] Verify microphone permission is NOT requested on app launch
    - [ ] Navigate to voice recording feature and verify permission request appears
    - [ ] Test "Allow" path - verify recording works after permission granted
    - [ ] Reset app again and test "Deny" path - verify alert appears with Settings link
    - [ ] Test notification permission during onboarding
    - [ ] Verify "Open Settings" button correctly opens app settings
    - [ ] Confirm app does not crash with any permission state

## Dev Notes

### Architecture Requirements

**From `architecture.md`:**
- **Service Layer:** Permission management is a service that ViewModels depend on
- **Dependency Injection:** `PermissionManager` must be injectable via protocol for testing
- **Swift Concurrency:** Permission requests use `async/await` patterns
- **Error Handling:** All permission operations must handle errors gracefully

**From `epic-1-context.md`:**
- **Timing:** Permission prompts should NOT be triggered on first app launch
- **Contextual Requests:** Request permissions at point of need during onboarding
- **Microphone:** Request ONLY when user taps "Record Voice" button for first time
- **Notifications:** Request when app explains features that use notifications
- **Graceful Handling:** App must handle denied permissions without breaking functionality

### Technical Specifications

**iOS Permission System:**
- **Microphone:** Uses `AVFoundation` framework (`AVCaptureDevice.authorizationStatus(for: .audio)`)
- **Notifications:** Uses `UserNotifications` framework (`UNUserNotificationCenter.current()`)
- **Info.plist Keys:** Required for permission descriptions shown in system prompts
- **Settings URL:** Use `UIApplication.openSettingsURLString` to open app settings

**Permission States:**
```swift
enum PermissionStatus {
    case authorized      // User granted permission
    case denied          // User explicitly denied permission
    case notDetermined   // Permission not yet requested
    case restricted      // Permission restricted by parental controls/MDM
}
```

**Permission Flow:**
1. App checks current permission status
2. If `.notDetermined`, show custom pre-permission UI explaining why we need it
3. User taps "Allow" → trigger system permission dialog
4. Handle result (authorized/denied)
5. If denied, provide path to Settings

### File Structure Requirements

**New Files to Create:**
```
Services/
└── PermissionManager.swift

Views/
└── Onboarding/
    ├── PermissionRequestView.swift
    └── PermissionDeniedAlertView.swift

2squareTests/
└── PermissionManagerTests.swift

Info.plist (modify)
```

### Previous Story Intelligence

**From Story 1.1 (Project Initialization):**
- ✅ Project structure verified - `Services/` directory exists
- ✅ Build pipeline works - can add new files and compile

**From Story 1.2 (Core Data Stack):**
- ✅ Service pattern established - use protocols for testability
- ✅ Dependency injection pattern - services injected into ViewModels
- ✅ Error handling pattern - custom error types for clarity

**Git Intelligence:**
- Previous stories focused on data layer and architecture
- No existing permission handling code detected
- Pattern: Create protocol first, then concrete implementation

### Info.plist Configuration

**Required Keys:**

```xml
<key>NSMicrophoneUsageDescription</key>
<string>TriageToDo uses your microphone to record voice brain dumps. These recordings are transcribed by AI to create tasks automatically.</string>

<key>NSUserNotificationsUsageDescription</key>
<string>TriageToDo sends notifications for timer alerts and task reminders to help you stay focused.</string>
```

**Note:** iOS 17+ requires `NSUserNotificationsUsageDescription`. For iOS 16, notification permission doesn't require Info.plist entry but best practice is to include it.

### Permission Request Best Practices

**Apple Human Interface Guidelines:**
- **Pre-Permission Context:** Show custom UI explaining why you need permission BEFORE showing system dialog
- **Clear Value Proposition:** Users must understand the benefit they get from granting permission
- **Graceful Degradation:** App should work (with limited features) even if permission denied
- **One Chance:** System dialog only appears once. If denied, must guide user to Settings
- **Timing:** Request permissions when user intent is clear (e.g., tapping record button)

**Anti-Patterns to Avoid:**
- ❌ Requesting all permissions on app launch
- ❌ Showing system dialog without explanation
- ❌ Blocking app functionality entirely if permission denied
- ❌ Repeatedly asking for permission (user can only grant via Settings after first denial)

### Testing Strategy

**Unit Tests:**
- Mock permission APIs to avoid actual system prompts during tests
- Test all permission status cases
- Verify correct framework methods are called
- Test Settings URL generation

**Manual Testing:**
- Test on real device (Simulator has different permission behavior)
- Reset app data between tests to see first-time flow
- Test both grant and deny paths
- Verify Settings deeplink works correctly

**Test Checklist:**
- [ ] Permission descriptions appear correctly in system dialogs
- [ ] Microphone permission NOT requested on first launch
- [ ] Microphone permission requested when user taps record button
- [ ] Notification permission requested during onboarding
- [ ] "Open Settings" button navigates correctly
- [ ] App handles all permission states without crashing
- [ ] Voice recording disabled gracefully when permission denied

### Security & Privacy

**Apple Privacy Guidelines:**
- Permission descriptions must be accurate and specific
- Cannot access device features before permission granted
- Must respect user's privacy choices
- Cannot incentivize or coerce users into granting permissions

**Data Privacy:**
- Microphone permission only used for voice brain dumps (no background recording)
- Notification permission only used for timer alerts and task reminders
- No data collected if permissions denied

### Future Compatibility Notes

- Permission manager will be reused in Story 4.2 (Voice Recording)
- Notification permission enables timer alerts (Story 6.1)
- Permission status may be synced to Supabase user profile (future enhancement)
- Support for additional permissions (camera, location) can follow same pattern

### Error Handling Patterns

**Permission Errors:**
```swift
enum PermissionError: Error {
    case denied
    case restricted
    case unknown(Error)
}
```

**Error Presentation:**
- System permission dialogs handle user choice (no custom error needed)
- Custom alerts shown only when permission denied and user tries to use feature
- All errors logged for debugging but don't crash app

### User Experience Flow

**Microphone Permission (Contextual Request):**
1. User completes onboarding tutorial
2. User navigates to Brain Dump screen
3. User taps "Record Voice" button for first time
4. App shows `PermissionRequestView` explaining microphone use
5. User taps "Allow" → System permission dialog appears
6. User grants/denies → App handles result

**Notification Permission (Onboarding Request):**
1. User completes tutorial explaining Triage system
2. App explains timer feature with automatic tracking
3. App shows `PermissionRequestView` for notifications
4. User taps "Allow" → System permission dialog appears
5. User grants/denies → App continues onboarding

### References

- [Epic 1 Technical Context](docs/epic-1-context.md#story-14-basic-app-permissions)
- [Architecture Decision Document](docs/architecture.md#frontend-architecture)
- [Apple Permission Documentation](https://developer.apple.com/documentation/avfoundation/avcapturedevice/1624584-requestaccess)
- [UserNotifications Framework](https://developer.apple.com/documentation/usernotifications)
- [Apple HIG: Accessing Private Data](https://developer.apple.com/design/human-interface-guidelines/privacy)

## Dev Agent Record

### Context Reference

- `docs/epic-1-context.md` - Story-specific technical guidance for permissions
- `docs/epics.md` - Acceptance criteria and prerequisites (FR99, FR100, FR101)
- `docs/architecture.md` - Service layer patterns and dependency injection
- `docs/sprint-artifacts/1-1-project-initialization-dependency-setup.md` - Project structure
- `docs/sprint-artifacts/1-2-core-data-stack-implementation.md` - Service pattern examples

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)

### Debug Log References

(To be filled by Dev Agent during implementation)

### Completion Notes List

(To be filled by Dev Agent during implementation)

### File List

(To be filled by Dev Agent during implementation)
