# Story 7.1: Implement Subscription Tiers & Feature Gating

Status: ready-for-dev

## Story

As a developer,
I want to define subscription tiers and control feature access based on the user's current plan,
so that I can monetize the app.

## Acceptance Criteria

1. **Given** a user is on a specific subscription plan (Free, Basic, Pro), **when** they attempt to use a feature, **then** a `MonetizationService` checks if their plan allows access.
2. **Given** tier limits, **when** they are enforced, **then** Free users are limited to 1-3 focus tasks and 5 voice dumps/month, Basic users to 20 voice dumps/month, and Pro users have unlimited voice dumps.
3. **Given** a feature gate, **when** a user exceeds their limit, **then** a clear upgrade prompt is displayed.
4. **Given** the subscription system, **when** it is initialized, **then** it fetches and caches the user's current tier from Supabase.

## Tasks / Subtasks

- [ ] **Task 1: Create MonetizationService** (AC: #1, #4)
- [ ] **Task 2: Define Subscription Tiers** (AC: #2)
- [ ] **Task 3: Implement Feature Gating** (AC: #1, #3)
- [ ] **Task 4: Add Usage Tracking** (AC: #2)
- [ ] **Task 5: Create Upgrade Prompts** (AC: #3)
- [ ] **Task 6: Sync with Supabase** (AC: #4)
- [ ] **Task 7: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 8: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR23, FR67-FR74: Subscription tiers and feature gating
- Prerequisites: Story 2.2 (authentication)

### Technical Specifications

**Subscription Tiers:**
```swift
enum SubscriptionTier: String {
    case free = "free"
    case basic = "basic"
    case pro = "pro"

    var maxFocusTasks: Int {
        switch self {
        case .free: return 3
        case .basic, .pro: return 5
        }
    }

    var maxVoiceDumpsPerMonth: Int? {
        switch self {
        case .free: return 5
        case .basic: return 20
        case .pro: return nil // unlimited
        }
    }

    var maxVoiceDumpDuration: TimeInterval {
        switch self {
        case .free: return 300 // 5 minutes
        case .basic: return 600 // 10 minutes
        case .pro: return 900 // 15 minutes
        }
    }
}
```

### References

- [Epic 7](docs/epics.md#epic-7-monetization--subscription-management)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
