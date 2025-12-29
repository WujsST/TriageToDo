# Story 7.2: In-App Purchase with StoreKit 2

Status: ready-for-dev

## Story

As a user,
I want to be able to purchase or upgrade my subscription from within the app,
so that I can unlock premium features.

## Acceptance Criteria

1. **Given** I am on a lower subscription tier, **when** I tap an "Upgrade" button, **then** a view appears showing the different subscription plans (Basic, Pro, Annual options).
2. **Given** the subscription view, **when** I tap a plan, **then** an in-app purchase flow is initiated using Apple's StoreKit 2.
3. **Given** a successful purchase, **when** it completes, **then** my user role is updated in Supabase and my entitlements are immediately unlocked.
4. **Given** the subscription options, **when** displayed, **then** I can purchase one-time credit packs if I run out of voice minutes.

## Tasks / Subtasks

- [ ] **Task 1: Configure App Store Connect** (AC: #1, #2)
- [ ] **Task 2: Create StoreKit Configuration File** (AC: #2)
- [ ] **Task 3: Implement StoreKitManager** (AC: #2, #3)
- [ ] **Task 4: Create Subscription View** (AC: #1, #4)
- [ ] **Task 5: Implement Purchase Flow** (AC: #2, #3)
- [ ] **Task 6: Server-Side Receipt Validation** (AC: #3)
- [ ] **Task 7: Update User Entitlements** (AC: #3)
- [ ] **Task 8: Write Unit Tests** (AC: #1-#4)
- [ ] **Task 9: Manual Testing** (AC: #1-#4)

## Dev Notes

**From `epics.md`:**
- Implements FR75-FR78: In-app purchases with StoreKit 2
- Prerequisites: Story 7.1 (subscription tiers)

### Technical Specifications

**StoreKit 2 Products:**
```
Subscriptions:
- com.triagetodo.basic.monthly ($7.49/month)
- com.triagetodo.basic.annual ($74.99/year)
- com.triagetodo.pro.monthly ($15.99/month)
- com.triagetodo.pro.annual ($159.99/year)
- com.triagetodo.pro.lifetime ($199.99 one-time)

Consumables (Credit Packs):
- com.triagetodo.credits.50min ($1.99)
- com.triagetodo.credits.150min ($4.99)
- com.triagetodo.credits.300min ($8.99)
```

### References

- [Epic 7](docs/epics.md#story-72)
- [StoreKit 2 Documentation](https://developer.apple.com/documentation/storekit)

## Dev Agent Record

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)
