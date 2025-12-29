# Story 4.3: Secure AI Processing via Edge Functions

Status: ready-for-dev

## Story

As a developer,
I want all AI processing to happen through a secure backend function,
so that my OpenAI API keys are never exposed on the client.

## Acceptance Criteria

1. **Given** a locally saved audio file, **when** the device is online, **then** the `AIService` uploads the audio file to a Supabase Edge Function named `process-braindump`.
2. **Given** the Edge Function, **when** it receives audio, **then** it handles the transcription via the Whisper API and task extraction via the GPT-4 API.
3. **Given** the AI processing, **when** it completes, **then** the client-side `AIService` receives a structured list of tasks back from the Edge Function.
4. **Given** API keys, **when** the Edge Function is deployed, **then** they are managed as secure environment variables within Supabase and are never in the iOS app.

## Tasks / Subtasks

- [ ] **Task 1: Create Supabase Edge Function** (AC: #1, #2, #4)
    - [ ] Create new Edge Function: `supabase/functions/process-braindump/index.ts`
    - [ ] Import Supabase Deno client
    - [ ] Import OpenAI SDK for Deno
    - [ ] Set up CORS headers for iOS app
    - [ ] Define request/response types (TypeScript)

- [ ] **Task 2: Implement Audio Upload Handler** (AC: #1)
    - [ ] Accept multipart/form-data request with audio file
    - [ ] Validate file:
        - Format: .m4a or .mp3
        - Max size: 25 MB
        - Duration: Max 15 minutes
    - [ ] Extract user ID from auth token
    - [ ] Generate temporary file path in Edge Function

- [ ] **Task 3: Implement Whisper Integration** (AC: #2)
    - [ ] Call OpenAI Whisper API:
        - Model: `whisper-1`
        - Language: auto-detect or specify
        - Response format: JSON with text
    - [ ] Pass audio file as FormData
    - [ ] Handle Whisper API errors:
        - Invalid audio format
        - File too large
        - API rate limit
        - Network errors
    - [ ] Return transcription text

- [ ] **Task 4: Implement GPT-4 Task Extraction** (AC: #2, #3)
    - [ ] Create GPT-4 prompt for task extraction:
        - System: "You are a task extraction assistant. Extract individual tasks from the user's brain dump."
        - User: [Transcription text]
        - Expected output: JSON array of tasks with titles and categories
    - [ ] Call OpenAI GPT-4 API:
        - Model: `gpt-4-turbo-preview` or `gpt-4`
        - Temperature: 0.3 (more deterministic)
        - Max tokens: 1000
        - Response format: JSON
    - [ ] Parse GPT-4 response into structured task array

- [ ] **Task 5: Define Task Extraction Schema** (AC: #3)
    - [ ] TypeScript interface:
        ```typescript
        interface ExtractedTask {
          title: string;
          description?: string;
          category: 'work' | 'personal' | 'health';
          confidence: number; // 0-1 score
        }
        ```
    - [ ] Validate GPT-4 output matches schema
    - [ ] Filter tasks with confidence < 0.5 (optional)

- [ ] **Task 6: Implement Error Handling** (AC: #2, #3)
    - [ ] Try-catch blocks for all API calls
    - [ ] Return structured error responses:
        ```typescript
        {
          success: false,
          error: {
            code: "WHISPER_API_ERROR",
            message: "Failed to transcribe audio"
          }
        }
        ```
    - [ ] Log errors for debugging (Supabase logs)
    - [ ] Don't expose API errors to client

- [ ] **Task 7: Configure Environment Variables** (AC: #4)
    - [ ] Set up in Supabase dashboard:
        - `OPENAI_API_KEY`: OpenAI API key
        - `OPENAI_ORG_ID`: OpenAI organization ID (if applicable)
    - [ ] Access in Edge Function: `Deno.env.get("OPENAI_API_KEY")`
    - [ ] Never commit keys to git
    - [ ] Document key setup in deployment guide

- [ ] **Task 8: Implement Response Formatting** (AC: #3)
    - [ ] Return success response:
        ```typescript
        {
          success: true,
          data: {
            transcription: string,
            tasks: ExtractedTask[],
            processingTime: number
          }
        }
        ```
    - [ ] Include metadata (processing time, token usage)

- [ ] **Task 9: Create AIService Client** (AC: #1, #3)
    - [ ] Create `AIService.swift` in `Services/` directory
    - [ ] Inject Supabase client
    - [ ] Add method:
        - `func processBrainDump(audioURL: URL) async throws -> BrainDumpResult`
    - [ ] Upload file to Edge Function via multipart request
    - [ ] Parse JSON response into Swift models
    - [ ] Handle network and API errors

- [ ] **Task 10: Create Swift Response Models** (AC: #3)
    - [ ] Create `BrainDumpResult.swift` in `Models/`
    - [ ] Define structs:
        ```swift
        struct BrainDumpResult: Codable {
            let transcription: String
            let tasks: [ExtractedTask]
            let processingTime: Double
        }

        struct ExtractedTask: Codable {
            let title: String
            let description: String?
            let category: TaskCategory
            let confidence: Double
        }
        ```

- [ ] **Task 11: Implement File Upload** (AC: #1)
    - [ ] Use `URLSession` to upload encrypted audio
    - [ ] Decrypt file before upload (backend expects plain audio)
    - [ ] Set multipart/form-data content type
    - [ ] Include auth token in Authorization header
    - [ ] Show upload progress (optional)

- [ ] **Task 12: Deploy Edge Function** (AC: #4)
    - [ ] Run `supabase functions deploy process-braindump`
    - [ ] Verify deployment in Supabase dashboard
    - [ ] Test function via Supabase function URL
    - [ ] Configure function permissions (authenticated users only)

- [ ] **Task 13: Write Unit Tests** (AC: #1, #2, #3, #4)
    - [ ] Edge Function tests (Deno test framework):
        - Test Whisper API call with mock audio
        - Test GPT-4 task extraction with mock transcription
        - Test error handling
    - [ ] iOS tests:
        - Create `AIServiceTests.swift`
        - Test `processBrainDump()` with mock response
        - Test error handling (network, API errors)
        - Mock Supabase client

- [ ] **Task 14: Integration Testing** (AC: #1, #2, #3)
    - [ ] Record test audio on device
    - [ ] Upload to Edge Function
    - [ ] Verify transcription returned
    - [ ] Verify tasks extracted correctly
    - [ ] Test error cases:
        - Invalid audio file
        - Very short audio (< 1 second)
        - Very long audio (> 15 minutes)
        - Network interruption
    - [ ] Verify API keys never exposed in client

## Dev Notes

### Architecture Requirements

**From `architecture.md`:**
- OpenAI communication through backend functions (Supabase Edge Functions)
- API keys managed as secure environment variables
- Client never has direct access to OpenAI APIs

**From `epics.md`:**
- Implements FR41: Transcribe voice recordings via Whisper API
- Implements FR42: Support 90+ languages
- Implements FR43: Detect language automatically
- Implements FR45: Parse transcriptions to tasks via GPT-4
- Prerequisites: Story 4.2 (audio recording exists)

### Technical Specifications

**Edge Function Flow:**
```
iOS App → Upload Audio
    ↓
Supabase Edge Function
    ↓
Whisper API (Transcription)
    ↓
GPT-4 API (Task Extraction)
    ↓
Return JSON Response
    ↓
iOS App Processes Tasks
```

**OpenAI API Calls:**

**Whisper:**
```typescript
const transcription = await openai.audio.transcriptions.create({
  file: audioFile,
  model: "whisper-1",
  language: "auto", // or specific language code
  response_format: "json"
});
```

**GPT-4:**
```typescript
const completion = await openai.chat.completions.create({
  model: "gpt-4-turbo-preview",
  messages: [
    {
      role: "system",
      content: "Extract tasks from this brain dump. Return JSON array with title, description, and category (work/personal/health)."
    },
    {
      role: "user",
      content: transcription.text
    }
  ],
  temperature: 0.3,
  response_format: { type: "json_object" }
});
```

### File Structure

**New Files:**
```
supabase/functions/
└── process-braindump/
    ├── index.ts (main handler)
    ├── types.ts (TypeScript types)
    └── prompts.ts (GPT prompts)

Services/
└── AIService.swift

Models/
├── BrainDumpResult.swift
└── ExtractedTask.swift

2squareTests/
└── AIServiceTests.swift
```

### Previous Story Intelligence

**From Story 1.1 (Project Setup):**
- ✅ Supabase SDK integrated
- ✅ Environment for Supabase Edge Functions

**From Story 4.2 (Voice Recording):**
- ✅ Audio files stored locally with encryption
- ✅ Files ready for upload
- Pattern: Decrypt before upload, backend handles plaintext audio

### Security Best Practices

**API Key Security:**
- Keys stored as Supabase secrets (encrypted at rest)
- Never logged or exposed in responses
- Edge Functions run in isolated Deno runtime
- Rotate keys periodically

**Request Validation:**
- Verify auth token on every request
- Check user ID matches file ownership
- Validate file size and format
- Rate limit requests per user

### Cost Optimization

**OpenAI API Costs (as of 2024):**
- Whisper: $0.006 per minute of audio
- GPT-4 Turbo: ~$0.01 per task extraction
- Example: 5 min audio + extraction = ~$0.04

**Optimization Strategies:**
- Use Whisper for transcription (cheaper than GPT-4 transcription)
- Use GPT-4 Turbo (cheaper than standard GPT-4)
- Cache transcriptions (avoid re-processing same audio)
- Enforce audio duration limits per tier

### Error Handling

**Client-Side Errors:**
```swift
enum AIError: LocalizedError {
    case uploadFailed(Error)
    case processingFailed(String)
    case invalidResponse
    case rateLimitExceeded
    case audioTooLong
    case networkError(Error)

    var errorDescription: String? {
        switch self {
        case .uploadFailed:
            return "Failed to upload audio. Please try again."
        case .processingFailed(let message):
            return "AI processing failed: \(message)"
        case .invalidResponse:
            return "Received invalid response from server."
        case .rateLimitExceeded:
            return "You've reached your monthly limit. Upgrade to continue."
        case .audioTooLong:
            return "Recording too long. Maximum 15 minutes."
        case .networkError:
            return "Network error. Check your connection and try again."
        }
    }
}
```

### Testing Strategy

**Edge Function Tests:**
- Unit tests for each function component
- Integration tests with OpenAI sandbox
- Mock OpenAI responses for consistent testing

**iOS Tests:**
- Mock Edge Function responses
- Test success and error paths
- Test network interruption handling

**Manual Tests:**
- End-to-end flow with real audio
- Test various audio qualities and lengths
- Test different languages (if supporting multi-language)

### Performance Considerations

- Whisper transcription: ~1-2 seconds per minute of audio
- GPT-4 task extraction: ~2-5 seconds
- Total processing time: ~5-15 seconds for typical brain dump
- Show progress indicator during processing
- Allow user to cancel during processing

### References

- [Epic 4](docs/epics.md#story-43)
- [Architecture](docs/architecture.md#api--communication-patterns)
- [Story 4.2 - Voice Recording](docs/sprint-artifacts/4-2-voice-recording-and-local-storage.md)
- [Supabase Edge Functions](https://supabase.com/docs/guides/functions)
- [OpenAI Whisper API](https://platform.openai.com/docs/guides/speech-to-text)
- [OpenAI GPT-4 API](https://platform.openai.com/docs/guides/gpt)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
