---
stepsCompleted: [1, 2, 3, 4, 6, 7, 8, 9, 10]
inputDocuments: ['/Users/dawidstepien/Desktop/Project/[P1] - TriageToDo/docs/analysis/research/market-triagetodo-research-2025-12-03.md', '/Users/dawidstepien/Desktop/Project/[P1] - TriageToDo/docs/analysis/brainstorming-session-2025-12-02.md', '/Users/dawidstepien/Desktop/Project/[P1] - TriageToDo/docs/analysis/product-brief-TriageToDo-2025-12-03.md']
workflowType: 'prd'
lastStep: 11
project_name: '[P1] - TriageToDo'
user_name: 'Dawid'
date: '2025-12-03'
technical_context: 'iOS/Swift development in Xcode, files transferred to IDE'
project_type: 'mobile_app'
domain: 'general'
complexity: 'low-medium'
---

# Product Requirements Document - [P1] - TriageToDo

**Author:** Dawid
**Date:** 2025-12-03

---

## Executive Summary

TriageToDo is an AI-powered mobile productivity app (iOS-first, later Android and desktop) that accelerates the proven Harvard Box Method through intelligent voice capture while preventing self-deception through its unique Triage execution system.

### Vision & Problem

**The Productivity Paradox:**
Most TODO apps create false productivity - users add trivial tasks just to check them off, feeling accomplished while avoiding what truly matters. Traditional task managers overwhelm with endless lists, lack clear prioritization frameworks, and make time invisible.

**TriageToDo solves three core problems:**

1. **Slow Setup Time** - Traditional Harvard Box takes 18+ minutes (manual brain dump → categorization → prioritization). TriageToDo reduces this to 5 minutes through AI-powered voice capture and auto-categorization.

2. **Self-Deception** - Simple checkboxes enable fake productivity ("check email" added 10x just to feel accomplished). The Triage system (⬜ → ◧ → ◼) makes honest progress visible and prevents lying to yourself.

3. **Invisible Time** - Users don't know how long tasks actually take, making planning impossible and billable hours guesswork. Auto time tracking (triggered by Triage state changes) captures every minute with zero effort.

### Target Users

**Primary: Freelancers** (1.57 billion globally, 46.7% of workforce)
- **Pain:** Tracking billable hours manually is tedious and inaccurate
- **Need:** Automatic time tracking + fast task capture while working
- **Win:** Auto time tracking + voice brain dump = perfect billable hours with zero overhead

**Secondary: Business Professionals** (Executives, Managers)
- **Pain:** Overwhelmed by priorities, unclear what matters most today
- **Need:** Clear daily focus using proven methodology
- **Win:** Harvard Box structure + AI speed = 5 min daily planning vs 18+ min manual

**Tertiary: Task Executors** (Action-oriented individuals)
- **Pain:** Procrastination through avoiding "scary" tasks
- **Need:** System that shows real progress, not fake checkboxes
- **Win:** Triage system forces honesty + 1-5 focus prevents overwhelm

### What Makes This Special

**Three Pillars of Differentiation:**

#### **1. Proven Methodology: Harvard Box Method**

The Harvard Box is a battle-tested productivity framework with 4 phases:
- **Brain Dump:** Capture everything on your mind
- **Categorization:** Organize into logical groups (Work, Personal, Health)
- **Prioritization:** Select 1-5 most important for today
- **Execution:** Do the work with focus

**TriageToDo Implementation:**
- Each phase = separate screen (Typeform-style one-action-per-screen UI)
- Clear progression through methodology
- No confusion about "what do I do next"

#### **2. AI Acceleration: 3-4x Faster Setup**

**Dual Input Mode (Voice Primary + Text Always Available):**

**Voice Brain Dump (Recommended):**
- Record 2-5 minute stream-of-consciousness monologue
- Audio saved locally encrypted (offline capture, no lost thoughts)
- When online: Whisper API transcribes (90+ languages including Polski)
- AI agent extracts tasks + auto-categorizes
- **Time saved:** 3 min voice → AI processing vs 10+ min manual typing/organizing

**Manual Text Input (Always Available):**
- Traditional text entry for quiet environments
- Quick-add single task
- Full brain dump text mode
- AI categorization still available for text

**AI Learning:**
- User corrections → AI learns patterns
- "client" keyword → Work category (learns from context)
- Manual override always available (swipe to change category)
- 80% AI accuracy + user refinement = best of both worlds

**Technical Implementation:**
- Whisper API: $0.006/minute = $0.012-$0.018 per 2-3 min session
- User cost: ~$0.60/month (1-2 brain dumps daily)
- Premium pricing: $4.99/month = $4.39/user profit margin

#### **3. Honest Execution: Triage System + Auto Time Tracking**

**Triage System (⬜ → ◧ → ◼):**
- **⬜ Empty:** Task not started
- **◧ Half-filled:** Task IN PROGRESS (only ONE task can be ◧ at a time)
- **◼ Full:** Task completed + strikethrough

**Why This Prevents Self-Deception:**
- Can't have multiple tasks ◧ simultaneously = forced focus on ONE thing
- Half-filled state = visible commitment ("I'm IN this task now")
- Can't add trivial tasks just to check them off = honest work only

**Automatic Time Tracking (Zero UI Complexity):**
- Tap ⬜ → ◧: Timer starts automatically
- Tap ◧ → ◼: Timer stops, total time saved
- No separate time tracking app
- No "forgot to start/stop timer" problems
- Perfect for freelancer billable hours

**iOS Native Integration:**
- Live Activity: Lock screen shows current ◧ task name + running timer
- Persistent awareness of active focus task
- Can't forget what you're working on

### Competitive Differentiation

**vs Todoist / Things 3 / Any.do:**
- **They:** Endless task lists that overwhelm
- **We:** 1-5 focus tasks maximum (anti-overwhelm by design)
- **They:** Simple checkbox = done (enables fake productivity)
- **We:** Triage (⬜ → ◧ → ◼) = honest progress tracking
- **They:** Manual time tracking or external integrations
- **We:** Auto time tracking built into execution flow

**vs Notion AI / ChatGPT Task Extraction:**
- **They:** Text-based, desktop-first, no execution system
- **We:** Voice-first mobile-native, Triage execution, auto time tracking
- **They:** General workspace tools
- **We:** Laser-focused execution tool (can export to Notion via cloud integration)

**vs Voice Assistants (Google/Siri):**
- **They:** Single task commands ("add buy milk")
- **We:** Stream-of-consciousness analysis (2-5 min monologue → extract ALL tasks)
- **They:** No categorization, no prioritization framework
- **We:** Full Harvard Box methodology with AI acceleration

**Unique Value Proposition:**
"The only productivity app that combines proven Harvard Box methodology with AI voice acceleration (3-4x faster setup) and honest progress tracking (Triage system) - helping you focus on what matters while capturing billable hours automatically."

### Additional Differentiators

**River Flow Philosophy:**
- "Flow Through Your Day" - work with nature, not against it
- Task limit (20 max + queue) = freedom through constraint
- 30-day inactive task → forced decision (no zombie tasks)
- Anti-stagnation by design

**Cloud Integration for Knowledge Capture:**
- Brain dump notes → Swipe gesture export
- Save to Google Drive, Dropbox, or iCloud as text files
- Generate reports from brain dump history
- Use case: Freelancers export brain dumps as client meeting notes/project documentation

**Privacy-First Architecture:**
- Audio encrypted at rest (iOS Keychain)
- Audio auto-deleted after transcription (configurable: keep 0-7 days)
- No cloud storage of audio files
- Only transcription synced (optional iCloud sync for cross-device)

**Multilingual Support:**
- Whisper supports 90+ languages (including Polski, English, Spanish, etc.)
- Auto language detection
- Mixed language support ("Zadzwoń do client about projekt" works)

## Project Classification

**Technical Type:** mobile_app
**Domain:** general (productivity/task management)
**Complexity:** low-medium

### Platform Strategy

**Phase 1 (MVP - 8 weeks): iOS Native**
- Swift/SwiftUI development in Xcode
- Target: iOS 15.0+ (tested on iOS 15, 16, 17)
- Files transferred to IDE for collaborative development
- Core features: Triage, Time Tracking, Harvard Box flow, AI Voice

**Phase 2 (Q1 2026): Android**
- 6 months post-iOS launch
- Native Android (Kotlin) or React Native (TBD based on iOS learnings)
- Feature parity with iOS

**Phase 3 (Q2 2026): Desktop**
- macOS and Windows applications
- Cross-device sync via iCloud (premium feature)
- Larger screen = enhanced stats dashboards

### Technical Architecture

**Offline-First Design:**
- Core Data local persistence
- Works completely offline (except AI features)
- Audio recordings saved locally encrypted
- Queue AI processing when connectivity returns

**Cloud Components:**
- Whisper API for voice transcription (when online)
- Optional iCloud sync for cross-device (premium)
- Cloud export integration (Google Drive, Dropbox APIs)

**AI Implementation:**
- Voice transcription: Whisper API (cloud-based, premium feature)
- Task extraction: GPT-4 API for parsing transcription into structured tasks
- Categorization: Local rules + cloud AI (hybrid approach for speed + accuracy)
- Learning: User corrections stored locally, improve suggestions over time

**Key Technical Requirements:**
- Device permissions: Microphone, notifications, calendar access, cloud storage APIs
- Push notifications: Smart supportive notifications ("Still working on [task]?")
- Live Activity: Lock screen integration (iOS 16+)
- Performance targets: App launch <2s, time tracking accuracy ±5s
- Battery optimization: Background time tracking with minimal battery drain

### Business Model

**Monetization Strategy:**

**Free Tier (Acquisition & Validation):**
- 1-3 focus tasks (Harvard Box basic)
- 10 active tasks maximum
- Manual text input (unlimited)
- 5 AI voice brain dumps per month
- Basic time tracking
- Weekly stats only
- Triage system (⬜ → ◧ → ◼)

**Premium ($4.99/month or $19.99/year one-time):**
- 1-5 focus tasks
- 20 active tasks + queue system
- Unlimited AI voice brain dumps
- Cloud export (Google Drive, Dropbox, iCloud)
- Advanced stats (monthly, yearly trends)
- Billable hours report generation
- iCloud cross-device sync
- Priority support

**Pricing Rationale:**
- Whisper cost: $0.60/month/user (2 brain dumps/day)
- Premium: $4.99/month = $4.39 profit per user
- Target conversion: 5-10% free → premium (industry benchmark)
- Free tier valuable enough to retain users, premium essential for power users

**Revenue Projection (Conservative):**
- Year 1: 10,000 users, 5% premium = 500 paying = $2,495/month = ~$30K/year
- Year 2: 50,000 users, 7% premium = 3,500 paying = $17,465/month = ~$210K/year

### MVP Scope Definition

**v1.0 MVP (8 Weeks) - Core Features Only:**

**Must-Have:**
1. Harvard Box workflow (4 screens: Brain Dump → Categorize → Prioritize → Schedule)
2. Triage system (⬜ → ◧ → ◼) with tap interactions
3. Auto time tracking (start on ◧, stop on ◼)
4. Manual text input (quick-add + full brain dump)
5. AI voice brain dump (Whisper transcription + GPT-4 task extraction)
6. Preset categories (Work, Personal, Health) - no custom
7. 1-5 focus tasks main screen (Typeform-style UI)
8. Task limit (20 active + queue system)
9. iOS Live Activity (lock screen integration)
10. Basic weekly stats dashboard
11. Onboarding tutorial (Triage system education)
12. Core Data local storage (offline-first)

**v1.1 Post-Launch (Based on User Feedback):**
- Cloud export (Google Drive, Dropbox, iCloud)
- Advanced stats (monthly/yearly trends)
- Billable hours report generation
- AI learning from user corrections
- 30-day inactive task force decision
- Smart supportive notifications
- Calendar integration (time block scheduling)

**v1.2+ Future:**
- Android version
- Desktop apps (macOS, Windows)
- Team collaboration features (if market demands)
- Project context tracking
- Streak tracking, gamification

### Risk Mitigation & Success Factors

**Technical Quality Standards:**
- Architecture Decision Records (ADR) for all major technical choices
- Unit test coverage >80% for critical features (Triage logic, time tracking)
- iOS version support matrix: 15.0+ with testing on 15, 16, 17
- Performance: App launch <2s, time tracking accuracy ±5s
- Code reviews: Self-review checklist even for solo development
- Documentation: All technical decisions documented for future Android/Desktop ports

**MVP Scope Discipline:**
- Ship v1.0 in 8 weeks with core features only
- Resist feature creep: Cloud export, advanced stats → v1.1 POST-LAUNCH
- Validate with real users before building premium features
- Iterate based on feedback, not assumptions

**User Onboarding Strategy:**
- First-run tutorial: 30-second video "Why Triage > Checkbox"
- Interactive demo: 3 pre-populated tasks showing ⬜/◧/◼ states
- Tooltips: Context-sensitive help for each Triage interaction
- Onboarding quiz: Generates first 3 focus tasks from user answers
- Success metric: 70%+ users complete first task with Triage system

**Privacy & Security:**
- Audio encryption at rest (iOS Keychain)
- Auto-delete audio after transcription (default: immediate, configurable 0-7 days)
- No cloud storage of raw audio files
- Transparent privacy policy (what data goes where)
- GDPR compliance for EU users

**Go-to-Market Strategy:**

**Beta Phase (50 users, 2 weeks before launch):**
- Recruit from: r/freelance, IndieHackers, Twitter #buildinpublic
- Focus: Freelancers who track billable hours
- A/B test: Free/premium feature split for optimal conversion
- Gather: Onboarding completion rate, Triage comprehension, time tracking accuracy feedback

**Launch:**
- Product Hunt: "The honest productivity app - stop lying to yourself about progress"
- Hacker News: Technical deep-dive post "Building AI voice-first TODO with Whisper + SwiftUI"
- App Store: Target "Productivity" category featuring (innovative Triage UI angle)
- Content marketing: Blog post "Why your TODO app makes you lie to yourself" (viral potential)

**Primary Channels:**
- Freelancer communities: Reddit (r/freelance, r/digitalnomad), Indie Hackers
- Productivity communities: Product Hunt, Hacker News, r/productivity
- Social: Twitter/X (#buildinpublic, productivity influencers)
- App Store SEO: Keywords "billable hours", "time tracking", "AI productivity"

**Success Metrics (First 90 Days):**
- 10,000 downloads
- 40%+ Day 7 retention (strong for productivity apps)
- 5%+ free → premium conversion
- 4.5+ App Store rating
- <5% churn rate for premium users

---

## Success Criteria

### User Success

**Primary "Aha!" Moment: Honest Progress Revelation**
- User attempts to add trivial task just to check it off
- Triage system prevents self-deception (can't fake progress with ◧)
- User realizes: "This app won't let me lie to myself"
- **Success Metric:** 70%+ users complete first task using full Triage flow (⬜ → ◧ → ◼) during onboarding

**Secondary Success Moments:**

**For Freelancers:**
- First week using app = accurate billable hours without manual tracking effort
- Export brain dump as client report (voice → text → Google Drive)
- **Success Metric:** 60%+ freelancer users track time for 5+ days in first week

**For Business Professionals/Managers:**
- Daily clarity: Open app, see 1-5 priorities immediately, know what to do
- Harvard Box reduces daily planning from 18+ minutes to 5 minutes
- **Success Metric:** 50%+ users complete Harvard Box flow (Brain Dump → Categorize → Prioritize) 3+ times in first week

**Overall User Success Definition:**
User has successfully adopted TriageToDo when they:
1. Use Triage system honestly (not trying to game it)
2. Complete 1-5 focus tasks daily for 7+ consecutive days
3. Report feeling "less overwhelmed" and "more focused" (qualitative feedback)

### Business Success

**3-Month Milestones (End of Q1 2026):**
- **10,000 downloads** (App Store + organic growth)
- **40%+ Day 7 retention** (users still active after 1 week)
- **5%+ free → premium conversion** (500 paying users minimum)
- **Revenue target: $2,495/month** ($4.99 × 500 premium users)
- **4.5+ App Store rating** (minimum for featured placement consideration)
- **<5% churn rate** for premium users (monthly)

**12-Month Milestones (Year 1 Complete):**
- **50,000 total users** (5x growth from Q1)
- **7%+ premium conversion** (3,500 paying users)
- **Revenue: $17,465/month** (~$210K annually)
- **Product Hunt launch success:** Top 5 Product of the Day
- **Featured on App Store:** "Productivity" or "Apps We Love" section
- **Media coverage:** TechCrunch, Hacker News front page, or productivity blogs

**What "Working" Means:**
- Revenue covers costs (Whisper API + infrastructure) with 70%+ profit margin
- Organic growth >20% month-over-month (users recommending to others)
- Premium users renew at >90% rate (strong value perception)
- User testimonials citing Triage system as "game-changer"

### Technical Success

**Critical Performance Requirements (Must Work Perfectly):**

**1. App Launch Speed: <2 seconds**
- **Why Critical:** Users open TODO apps 10-20x daily, every delay = friction
- **Measurement:** Cold start from device to "Your Current" screen visible
- **Target:** 90th percentile <2s, 99th percentile <3s
- **Failure Mode:** >3s average = users abandon app

**2. Time Tracking Accuracy: ±5 seconds**
- **Why Critical:** Billable hours accuracy = trust for freelancers
- **Measurement:** Compare app-tracked time vs actual time (stopwatch validation)
- **Target:** 95% of sessions within ±5s of actual time
- **Failure Mode:** >±30s error = "this is useless for billing"

**3. Whisper Transcription Accuracy: 95%+ (English/Polski)**
- **Why Important:** Low accuracy = user has to manually fix → defeats purpose of voice
- **Measurement:** Word Error Rate (WER) on user transcriptions
- **Target:** 95%+ accuracy for clear speech, 85%+ for noisy environments
- **Acceptable:** User corrects 1-2 words per brain dump session

**4. Offline Functionality: 100% core features work offline**
- **Why Critical:** Users need to capture tasks anytime, anywhere (subway, airplane, no signal)
- **Requirement:** Triage, time tracking, manual text input, Core Data work without internet
- **Only online:** Whisper transcription (queued when offline, processed when online)

**5. Battery Impact: <5% battery drain per hour of active use**
- **Why Important:** Mobile app = battery sensitive, heavy drain = uninstall
- **Measurement:** iOS battery usage stats
- **Target:** Background time tracking uses minimal battery (<2% per 8-hour workday)

**Quality Gates (Before Launch):**
- **Zero crashes** in beta testing (50 users, 2 weeks)
- **Unit test coverage >80%** for Triage logic and time tracking
- **iOS 15, 16, 17 compatibility** tested and verified
- **App Store review compliance** (privacy policy, permissions clear)

### Measurable Outcomes

**Week 1 (Post-Launch):**
- 1,000 downloads
- 200 active users (20% activation rate)
- 50 users complete onboarding tutorial
- 10 premium conversions (early adopters)

**Week 4 (End of Month 1):**
- 3,000 total downloads
- 1,200 active users (40% activation)
- 30% Day 7 retention
- 2% premium conversion (60 paying users = $300/month)

**Week 12 (End of Q1):**
- 10,000 total downloads
- 4,000 active users
- 40% Day 7 retention
- 5% premium conversion (500 paying = $2,495/month)

**Qualitative Success Indicators:**
- User reviews mention "honest productivity" and "no more self-deception"
- Freelancers report "billable hours tracking is effortless"
- App Store reviews cite Triage system as "unique" and "needed this"
- Users recommend to friends organically (viral coefficient >0.3)

## Product Scope

### MVP - Minimum Viable Product (8 Weeks)

**Core Philosophy:** Ship the SMALLEST version that proves the core value proposition:
1. Harvard Box Method works on mobile
2. AI voice accelerates brain dump 3-4x
3. Triage system prevents self-deception
4. Auto time tracking = zero-effort billable hours

**Must-Have Features (v1.0):**

**Harvard Box Workflow:**
1. Brain Dump screen (voice OR text input)
2. Categorize screen (AI auto-categorize OR manual)
3. Prioritize screen (select 1-5 focus tasks)
4. "Your Current" main screen (Typeform-style, shows 1-5 only)

**Triage Execution System:**
5. Triage checkbox (⬜ → ◧ → ◼) with tap interactions
6. Auto time tracking (start timer on ◧, stop on ◼)
7. Only ONE task can be ◧ at a time (forced focus)

**AI Voice Integration:**
8. Record voice brain dump (offline storage, encrypted)
9. Whisper API transcription (when online)
10. GPT-4 task extraction from transcription
11. AI auto-categorization (Work/Personal/Health preset only)

**Core Data & Storage:**
12. Core Data local persistence (offline-first)
13. Task limit: 20 active tasks + queue system
14. Basic weekly stats dashboard (tasks completed, hours tracked)

**iOS Native Integration:**
15. Live Activity (lock screen: task name + timer)
16. Push notification permissions setup
17. Microphone permissions for voice

**Onboarding:**
18. First-run tutorial (30-second "Why Triage > Checkbox" video)
19. Interactive demo (3 pre-populated tasks showing states)
20. Onboarding quiz (generates first 3 tasks)

**EXPLICITLY OUT OF v1.0 MVP:**
- ❌ Cloud export (Google Drive, Dropbox, iCloud) → v1.1
- ❌ Advanced stats (monthly/yearly trends) → v1.1
- ❌ Billable hours report generation → v1.1
- ❌ AI learning from corrections → v1.1
- ❌ 30-day inactive task force decision → v1.1
- ❌ Smart supportive notifications → v1.1
- ❌ Calendar integration (time blocks) → v1.1
- ❌ Android version → Phase 2
- ❌ Desktop apps → Phase 3
- ❌ Team collaboration → Future (if market demands)

**MVP Success = Users Say:**
- "I can't fake productivity anymore - this keeps me honest"
- "Brain dump voice → tasks is magical"
- "I finally know where my hours go"

### Growth Features (Post-MVP v1.1)

**Priority 1 (Based on Beta Feedback):**
- Cloud export integration (Google Drive, Dropbox, iCloud)
- Billable hours report generation (freelancer #1 request expected)
- Advanced stats dashboard (monthly/yearly trends, streaks)
- AI learning from user corrections (improve categorization)

**Priority 2 (Retention & Engagement):**
- 30-day inactive task force decision (anti-zombie-tasks)
- Smart supportive notifications ("Still working on [task]?")
- Calendar integration (time block scheduling with swipe gesture)
- Custom categories (beyond Work/Personal/Health)

**Priority 3 (Premium Upsell):**
- Project context tracking (tasks grouped by project)
- Streak tracking & gamification (motivation)
- Dark mode (user preference)
- Multiple device sync (iCloud cross-device)

**Decision Point:** Launch v1.1 features based on:
- Beta user feedback (what they ask for most)
- Premium conversion data (what drives upgrades)
- App Store review themes (what users complain about missing)

### Vision (Future Phases)

**Phase 2 (Q1 2026): Android**
- Native Android app (Kotlin) OR React Native (TBD)
- Feature parity with iOS v1.1
- Google Play Store launch
- Cross-platform sync

**Phase 3 (Q2 2026): Desktop**
- macOS app (SwiftUI Mac Catalyst)
- Windows app (Electron OR native)
- Larger screen = enhanced stats, better brain dump editing
- Cross-device continuity (start on phone, finish on desktop)

**Long-Term Vision (Year 2+):**
- Team collaboration (IF market demands, not forcing it)
- Integrations (Slack, Notion, Google Calendar native)
- AI insights ("You spend 70% time on Work tasks but only complete 40%")
- Voice assistant ("Hey TriageToDo, what's my focus today?")
- Wearable support (Apple Watch - quick task check, timer view)

**Vision Success = TriageToDo becomes:**
- The #1 honest productivity app (vs "productivity theater" apps)
- Default choice for freelancers tracking billable hours
- Reference standard for "anti-self-deception" UI patterns (Triage system copied by others)

---

## User Journeys

### Journey 1: Alex Martinez - Freelance Developer Reclaims Control Over Billable Hours

Alex prowadzi 3 projekty jednocześnie - e-commerce dla klienta A, mobile app dla B, i landing page dla C. Każdego dnia budzi się z uczuciem, że "zapomniał czegoś ważnego". Notatki rozrzucone między Notion, Apple Notes, i papierowe sticky notes na biurku. Koniec miesiąca = koszmar: "ile godzin spędziłem na projekcie A? 20? 30? Nie mam pojęcia." Klienci kwestionują jego invoices, bo nie ma dowodów. Alex traci pieniądze, bo nie pamięta wszystkich przepracowanych godzin.

Znajomy poleca TriageToDo. Alex jest sceptyczny ("kolejna TODO app?"), ale próbuje. Pierwsze poranek: zamiast 15 minut pisania tasks, nagrywa 2-minutową głosówkę w drodze do kawiarni. "Dzisiaj muszę skończyć payment gateway dla A, review PR dla B, aha i ten landing page deadline jest jutro..." Gdy otwiera app, widzi 5 zadań auto-skategoryzowanych (Work). Wybiera 3 najważniejsze przez swipe.

Breakthrough przychodzi natychmiast: Klikając ◧ na "Implement payment gateway", timer startuje automatycznie. Alex nawet nie pomyślał o time tracking - po prostu pracuje. 2.5 godziny później kończy feature, klika ◼ = done. App pokazuje "2h 32min". Przez pierwszy raz w życiu wie DOKŁADNIE ile czasu zajęło mu zadanie. Tego samego dnia robi to samo z dwoma innymi tasks - kończy dzień wiedząc: "6h 47min billable today."

Tydzień później: Alex eksportuje weekly stats. 34 godziny tracked across 3 projects z dokładnością co do minuty. Wysyła invoice klientowi A z breakdown: "Payment Gateway Implementation: 8h 45min, API Integration: 6h 12min..." Klient odpowiada: "Wow, bardzo profesjonalne, dokładnie widzę na co szły godziny. Approved."

3 miesiące później: Alex zyskał reputację "most organized freelancer" w swoim network. Klienci polecają go innym ("Alex jest professional - zawsze dokładne timesheets"). Alex podwyższa stawkę z $80/hr do $100/hr - klienci płacą bez dyskusji, bo widzą value. Brain dump voice feature oszczędza mu 10-15 minut każdego ranka. Alex zarabia więcej pracując mniej, bo każda minuta jest tracked i billable.

**Key Moments:**
- **Pain Point:** Chaos w zadaniach + guesswork na billable hours = lost revenue
- **First Win:** Auto time tracking on ◧ click = instant accurate tracking
- **Transformation:** Professional reputation + 25% wyższa stawka dzięki accurate invoicing
- **New Reality:** Effortless billable hours, wyższa stawka, więcej klientów

---

### Journey 2: Sarah Chen - Business Manager Escapes Productivity Theater

Sarah zarządza zespołem 8 osób w firmie fintech. Każdy poranek to samo: otwiera TODO app, widzi 47 zadań, czuje się przytłoczona, zamyka app. Zamiast tego sprawdza email (200 nowych), dodaje "check email" do TODO i odznacza. "Przynajmniej coś zrobiłam" - myśli, wiedząc że to bullshit. Wieczorem patrzy na listę 12 odhaczonych tasks (email x3, slack x2, update spreadsheet x4, meeting notes x3) i czuje pustkę: "Co ja właściwie dzisiaj zrobiłam?"

Jej VP zauważa: "Sarah, wydajesz się zajęta ale kluczowe projekty nie posuwają się naprzód. Q4 budget 2 tygodnie overdue, Tom's proposal pending miesiąc." Boli. Sarah wie że problem jest w niej - dodawanie fake tasks żeby czuć się produktywną zamiast robić hard work. Szuka rozwiązania, znajduje TriageToDo. Skeptyczna ("Harvard Box? Brzmi jak MBA bullshit"), ale próbuje.

Następnego dnia rano, zamiast patrzeć na 47 zadań, otwiera Brain Dump. Dyktuje głosem (prowadząc do biura): "Finalize Q4 budget, review Tom's proposal, 1-on-1 with Maria about promotion, approve new hire for engineering, respond to CEO about roadmap, check email, update team on sprint goals..." 3 minuty, 12 zadań wyekstraktowanych i auto-kategoryzowanych.

App pokazuje: "Select 1-5 focus for today." Sarah patrzy na listę. Wie co NAPRAWDĘ ważne: Budget (overdue), Tom's proposal (blokuje jego zespół), Maria 1-on-1 (retention risk). Wybiera te 3. Impulsywnie próbuje dodać "check email" jako 4th task. App pozwala, ale gdy próbuje kliknąć ◧ na email ZANIM skończy budget, app blokuje: "Only ONE task in progress. Complete or pause current task first."

To jest moment prawdy. Sarah MUSI robić budget. Nie może uciec do email. Klika ◧ na "Finalize Q4 budget". Timer biegnie na lock screen. Sarah pracuje 90 minut, kończy budget, klika ◼. Pierwszy raz od tygodni czuje genuine accomplishment - nie fake "odhaczenie email", ale REAL high-value work done.

Breakthrough: Po 2 tygodniach Sarah dokończyła wszystkie overdue strategic tasks. VP w 1-on-1: "What changed? Suddenly everything's moving." Sarah: "Przestałam udawać że jestem zajęta. Robię teraz 3-4 rzeczy dziennie, ale to są HARD, HIGH-VALUE things. Triage system nie pozwala mi uciekać do email i fake tasks."

6 miesięcy później: Sarah jest promowana na Director. Powód w performance review: "Demonstrates clear prioritization, consistent delivery on strategic initiatives, honest about capacity constraints - doesn't over-commit." Sarah pokazuje TriageToDo całemu zespołowi. 5 z 8 jej reportów adoptuje app. Cały zespół delivery improves 40%.

**Key Moments:**
- **Pain Point:** Productivity theater (fake tasks) vs real high-value work
- **First Win:** Triage ◧ forces ONE task focus = can't escape to easy tasks
- **Transformation:** From "busy" to "effective" - strategic work consistently completed
- **New Reality:** Promotion, team adoption, reputation as "clear priorities leader"

---

### Journey 3: Mark Davis - Task Executor Confronts His Avoidance

Mark jest project coordinator w agencji marketingowej. Uwielbia działać - brainstorming, creative work, competitive research. Nienawidzi "scary tasks": dzwonienie do niezadowolonych klientów, chase payments, tough conversations z zespołem o missed deadlines.

Jego TODO lista to cmentarz unikanych zadań: "Call angry Client X about 2-week delay" - 45 dni overdue. "Request payment from Client Y" - 60 dni overdue, $8,500 outstanding. "Talk to designer about consistently missed deadlines" - 3 tygodnie overdue, blocking entire team. Mark codziennie omija te tasks i dodaje łatwe: "research competitor pricing" (done!), "update campaign spreadsheet" (done!), "organize design files" (done!). Kończy dzień z 8 odhaczonymi tasks, czuje się produktywny. Jego manager widzi inaczej: "Mark, dlaczego Client Y nadal nie zapłacił? Dlaczego designer problem isn't addressed?"

Kolega poleca TriageToDo: "Ta app nie pozwoli ci oszukiwać samego siebie. Trust me." Mark próbuje, sceptyczny - "yet another productivity app."

Następnego ranka, brain dump głosem podczas commute: "Zadzwonić do Client Y o payment, talk to designer about deadlines, research competitor campaign, update Q4 projections spreadsheet, organize Figma files..." App wyciąga 5 zadań. Mark instynktownie wybiera 3 najłatwiejsze (research, spreadsheet, Figma), całkowicie unika phone call i designer conversation.

Pierwszy tydzień: Mark ma streak - 7 dni, każdy dzień 3-4 completed tasks. Czuje się świetnie. Ale w piątek app pokazuje weekly stats: "7 days completed. High-priority tasks pending: 'Call Client Y' (7 days), 'Designer conversation' (7 days)." Mark pierwszy raz WIDZI swoje unikanie w danych. Nie może tego zignorować - liczby nie kłamią.

Breakthrough moment przychodzi w poniedziałek rano. Mark decyduje: "Fuck it, zrobię ten telefon." Klika ◧ na "Call Client Y about $8,500 payment". Timer startuje na lock screen. Mark nie może przełączyć się na research (tylko ONE ◧). Phone jest na biurku. Musi zadzwonić. Serce bije szybko. Dzwoni.

8 minut później: rozmowa skończona. Client Y przeprasza (accounting error), obiecuje payment do końca tygodnia, actually transfers $4,000 immediately as good faith. Mark klika ◼. Patrzy na timer: "8 minut. OSIEM MINUT. Unikałem tego przez 2 miesiące. To zajęło 8 fucking minut."

Tego samego dnia, rozpędzony sukcesem, Mark robi designer conversation. ◧ = timer on. 15-minutowa tough conversation. Designer przyznaje się do personal issues, prosi o help, razem tworzą plan. ◼ = done. 15 minut. Problem który blokował zespół przez 3 tygodnie - rozwiązany w 15 minut.

3 miesiące później: Mark's manager w review: "Remarkable transformation. All difficult client situations handled promptly, payments collected on time, team conflicts addressed immediately. What changed?" Mark: "Przestałem uciekać. Triage ◧ zmusza mnie do focus na ONE thing - nawet jeśli to scary thing. I odkryłem, że scary tasks zajmują 10-15 minut, nie 10 godzin jak myślałem. Mój mózg wyolbrzymiał strach."

Mark zyskuje reputację "coordinator who doesn't avoid difficult conversations" - rzadka umiejętność w agencjach. Gets promoted do Senior Project Manager z 30% raise. W nowej roli explicitly hired za "ability to handle tough client situations."

**Key Moments:**
- **Pain Point:** Unikanie scary tasks przez fake busy work na easy tasks
- **First Win:** Weekly stats pokazują avoidance pattern - can't ignore data
- **Transformation:** Triage ◧ forced focus = confronting fears, discovering tasks take minutes not hours
- **New Reality:** Promotion based on "handles difficult situations" reputation

---

### Journey Requirements Summary

These three narrative journeys reveal the following capability requirements for TriageToDo:

**Core Harvard Box Workflow Capabilities:**
- **Brain Dump:** Voice input (Whisper transcription) + text input for capturing all tasks
- **Auto-Categorization:** AI extraction of tasks from voice/text + intelligent categorization (Work/Personal/Health)
- **Prioritization Interface:** Visual selection of 1-5 focus tasks from categorized list
- **"Your Current" Screen:** Clean display showing only selected 1-5 focus tasks (Typeform-style UI)

**Triage Execution System Capabilities:**
- **Three-State Checkbox:** ⬜ (not started) → ◧ (in progress) → ◼ (completed)
- **Single Task Constraint:** Only ONE task can be ◧ at any time (forced focus enforcement)
- **Visual Progress Tracking:** Clear distinction between states, strikethrough on ◼

**Automatic Time Tracking Capabilities:**
- **Timer Auto-Start:** Clicking ◧ automatically starts timer for that task
- **Timer Auto-Stop:** Clicking ◼ automatically stops timer and saves duration
- **Lock Screen Integration:** iOS Live Activity showing current ◧ task name + running timer
- **Time Display:** Show elapsed time on ◧ tasks (updating), total time on ◼ tasks

**Statistics & Insights Capabilities:**
- **Weekly Stats Dashboard:** Total tasks completed, total hours tracked, current streak
- **Progress Visibility:** Highlight overdue/pending high-priority tasks (anti-avoidance)
- **Export/Reporting:** Generate billable hours reports for freelancers
- **Honest Metrics:** Show real progress vs fake busy work patterns

**Onboarding & Education Capabilities:**
- **Tutorial System:** "Why Triage > Checkbox" education (30-second video/interactive)
- **Demo Mode:** Pre-populated tasks showing ⬜/◧/◼ states for learning
- **Tooltips:** Context-sensitive help explaining Triage constraints

**User Types Served:**
1. **Freelancers (Primary):** Billable hours tracking, client invoicing, professional reputation
2. **Business Managers (Secondary):** Strategic priority focus, anti-productivity-theater, team leadership
3. **Task Executors (Tertiary):** Confronting avoidance, completing difficult tasks, career advancement

**Success Indicators from Journeys:**
- Users complete high-value work instead of fake busy tasks
- Freelancers increase rates due to professional invoicing reputation
- Managers get promoted for "clear priorities and consistent delivery"
- Task avoiders develop "handles difficult situations" reputation
- All users report feeling genuine accomplishment vs fake productivity

---

## Innovation & Novel Patterns

### Detected Innovation Areas

TriageToDo introduces four breakthrough innovations that fundamentally challenge how productivity apps work:

#### **1. Triage Three-State Checkbox: Forcing Honest Productivity**

**The Innovation:**
No existing TODO app uses a three-state checkbox system (⬜ → ◧ → ◼). Traditional apps use binary checkboxes (done/not done), which enable "productivity theater" - users add trivial tasks just to check them off and feel accomplished while avoiding real work.

**How It Works:**
- **⬜ Empty:** Task not started
- **◧ Half-filled:** Task IN PROGRESS (only ONE task can be ◧ at any time)
- **◼ Full:** Task completed

**The Breakthrough:**
Only ONE task can be ◧ simultaneously = **forced focus and forced honesty**. Users cannot escape to easy tasks while leaving hard tasks in ◧ state. The app physically prevents self-deception through UI constraints.

**Key Insight from Product Vision:**
"Żadna aplikacja nie zmusza do produktywności - tylko do rozkojarzenia." TriageToDo is the first app that **forces** productivity through design constraints rather than gamification or motivation.

**Validation Approach:**
- **Quantitative Metric:** Click pattern analysis - legitimate work requires 2 clicks (⬜ → ◧ → ◼), fake productivity shows excessive state changes (◧ → ⬜ → ◧ → ⬜ = task switching avoidance pattern)
- **Behavioral Signal:** Users with <3 state changes per task = honest work. Users with >5 state changes per task = treating it like traditional list (trying to game the system)
- **Qualitative Feedback:** Beta testing focus: "Can you fake productivity with this app?" Target response: "No, I tried but it won't let me."

**Risk Mitigation:**
- **Onboarding critical:** 30-second tutorial "Why Triage > Checkbox" must achieve >70% comprehension
- **A/B test readiness:** If user confusion rate >30% in beta, have traditional checkbox fallback ready
- **Learning curve:** First 3 days = learning period, measure Day 7 adoption vs Day 1

---

#### **2. Zero-UI Automatic Time Tracking via State Change**

**The Innovation:**
Time tracking happens as a **byproduct of task state changes** - no separate timer UI, no start/stop buttons, no manual tracking. This is unprecedented in productivity apps.

**How It Works:**
- Click ⬜ → ◧: Timer automatically starts for that task
- Click ◧ → ◼: Timer automatically stops, duration saved
- Lock screen Live Activity: Shows current ◧ task + running timer

**The Breakthrough:**
Eliminates the "forgot to start/stop timer" problem that plagues freelancers. Time tracking becomes **inevitable** rather than disciplined behavior.

**Validation Approach:**
- **Accuracy Target:** ±5 seconds (95% of sessions within ±5s of actual time)
- **Stopwatch validation:** Beta testers compare app-tracked time vs manual stopwatch for 20 tasks
- **Edge case handling:** App crash/kill during ◧ = timer recovery mechanism (last ◧ timestamp saved in Core Data, prompt user on reopen: "Were you still working on [task]? Elapsed: X minutes")

**Technical Innovation:**
iOS background time tracking with minimal battery drain (<2% per 8-hour workday) using efficient Core Data updates and iOS background task APIs.

**Risk Mitigation:**
- **Battery testing:** Monitor battery usage in beta - if >5% drain per hour, optimize background tracking
- **Data loss prevention:** Timer state persisted to Core Data every 60 seconds
- **User trust:** Show timer accuracy stats in settings ("95.2% of your tracked time within ±5s")

---

#### **3. Anti-Self-Deception Design Philosophy: "Honest Productivity"**

**The Innovation:**
TriageToDo is the first productivity app positioned as **"anti-productivity-theater"** - it actively prevents fake productivity rather than just tracking tasks.

**Market Positioning:**
- **Traditional apps:** Enable self-deception (add "check email" 10x, feel productive)
- **TriageToDo:** Prevents self-deception (only ONE ◧, can't add fake tasks to hide from real work)

**Category Creation:**
"Honest Productivity" vs "Productivity Theater" - TriageToDo creates a new category distinct from traditional TODO apps.

**The Psychological Insight:**
Users KNOW they're faking productivity (adding trivial tasks to feel busy). TriageToDo gives them **permission to be honest** by removing the tools of self-deception. The app becomes an "accountability partner" rather than a tracking tool.

**Validation Approach:**
- **Qualitative target:** Beta users report "I can't fake it anymore" or "This app keeps me honest"
- **Behavioral metric:** Users selecting genuinely difficult tasks for ◧ state (indicated by longer completion times: 30+ min average vs <5 min for fake tasks)
- **Weekly stats visibility:** Highlight overdue high-priority tasks to surface avoidance patterns

**Market Validation:**
- **Messaging test:** A/B test App Store screenshots: "Stop lying to yourself about progress" vs traditional "Get more done"
- **Product Hunt angle:** Launch as "The honest productivity app" - controversial positioning attracts attention
- **Competitive moat:** If Todoist copies Triage checkbox, they can't copy the "anti-self-deception" philosophy that's baked into every design decision

**Risk Mitigation:**
- **Too harsh?** Some users may reject "you're lying to yourself" messaging - soften to "honest progress tracking"
- **Patent consideration:** Research UI patent for three-state checkbox with single-task constraint (prior art search: "three-state task tracking 2025")
- **Feature creep:** Resist adding features that enable fake productivity (e.g., "quick add 10 tasks" button)

---

#### **4. AI-Accelerated Harvard Box Methodology**

**The Innovation:**
First mobile app to combine **proven productivity methodology (Harvard Box)** with **AI voice automation** to reduce setup time from 18+ minutes to 5 minutes.

**What Makes It Novel:**
Not "another AI TODO app" (generic) - it's "Harvard Box Method accelerated 3-4x by AI" (specific, credible).

**The Hybrid Approach:**
- **Foundation:** Battle-tested Harvard Box framework (Brain Dump → Categorize → Prioritize → Execute)
- **Accelerator:** Whisper transcription + GPT-4 task extraction = 3 min voice vs 15 min writing
- **Result:** Proven methodology becomes mobile-first and voice-native

**Key Differentiation:**
- **vs Traditional Harvard Box:** Paper/Notion takes 18+ min setup daily → TriageToDo 5 min via voice
- **vs Generic AI TODO apps:** No framework, just "add task with AI" → TriageToDo has structured methodology
- **Unique Value:** "The proven method, now 3-4x faster"

**Validation Approach:**
- **AI Accuracy Target:** 80%+ correct task extraction and categorization on first pass
- **User correction tracking:** If users correct >3 tasks per brain dump = AI needs improvement
- **Whisper + GPT-4 testing:** Beta test with 50 diverse voice samples (clear speech, noisy environments, accents)
- **Cost validation:** $0.60/user/month (2 brain dumps/day) at 10,000 users = $6,000/month AI cost vs $50,000/month revenue (10% cost = sustainable)

**Technical Innovation:**
- **Offline-first:** Audio saved locally encrypted, transcribed when online (no lost thoughts)
- **Multilingual:** Whisper 90+ languages including Polski = global market from day 1
- **Privacy-first:** Audio deleted post-transcription, only text stored

**Risk Mitigation:**
- **Cost scaling:** If AI costs exceed 15% of revenue, limit free tier to 5 voice brain dumps/month
- **Accuracy fallback:** Manual text input always available, AI suggestions can be overridden
- **Whisper alternatives:** If OpenAI pricing increases, evaluate Apple Speech Recognition (less accurate but free) for preview mode

---

### Market Context & Competitive Landscape

**Competitive Analysis:**

**Direct Competitors (Traditional TODO Apps):**
- **Todoist / Things 3 / Any.do:** Binary checkboxes, no time tracking, no forced focus
- **Limitation:** Enable productivity theater through infinite task lists
- **TriageToDo Advantage:** Triage system prevents fake productivity, auto time tracking, 1-5 focus limit

**Adjacent Competitors (Time Tracking Apps):**
- **Toggl / Harvest / Clockify:** Manual time tracking, separate from task management
- **Limitation:** Requires discipline to start/stop, easy to forget
- **TriageToDo Advantage:** Time tracking automatic via task state, impossible to forget

**Emerging Competitors (AI TODO Apps):**
- **Motion / Reclaim / Notion AI:** AI scheduling, task suggestions
- **Limitation:** Generic AI features, no proven methodology, still enable fake productivity
- **TriageToDo Advantage:** AI accelerates proven Harvard Box method, Triage prevents self-deception

**Unique Position in Market:**
TriageToDo occupies a **new category intersection**:
- Proven Methodology (Harvard Box) ∩ AI Acceleration (Voice) ∩ Honest Execution (Triage)
- No competitor operates in all three dimensions simultaneously

**Prior Art Research:**
- **Three-state checkboxes:** Used in programming (tri-state logic) but NOT in consumer productivity apps
- **State-based time tracking:** Some apps link timers to task status, but not as seamlessly (require separate start button)
- **Anti-self-deception design:** No productivity app explicitly positions against fake productivity

**Patent Consideration:**
Research utility patent for "Three-state task indicator with single-task enforcement for preventing productivity simulation" - potential defensive patent if Triage system proves successful and competitors attempt to copy.

---

### Validation Approach

**Beta Testing Protocol (50 Users, 2 Weeks):**

**Week 1: Innovation Comprehension**
- **Triage System:** Survey after Day 3: "Do you understand ⬜ → ◧ → ◼?" Target: >70% "completely understand"
- **Forced Focus:** Track ◧ → ⬜ → ◧ patterns - users trying to game system should decrease by Day 7
- **Time Tracking:** Users compare app-tracked time vs manual stopwatch for 5 tasks - Target: 95% within ±5s

**Week 2: Innovation Value**
- **Honest Productivity:** Interview question: "Can you fake productivity with this app?" Target response: "No" or "I tried but couldn't"
- **Voice Brain Dump:** Measure adoption rate - % of brain dumps done via voice vs text (Target: >60% voice)
- **AI Accuracy:** Track user corrections - average corrections per brain dump (Target: <2)

**Quantitative Success Metrics:**
1. **Triage Adoption:** >60% of users complete onboarding with correct ◧ usage
2. **Forced Focus Effectiveness:** Average task switches per day <5 (vs >20 in traditional apps)
3. **Time Tracking Accuracy:** 95%+ sessions within ±5s actual time
4. **AI Voice Adoption:** >50% of brain dumps via voice by Week 2
5. **Self-Deception Prevention:** Click patterns show <3 state changes per task average

**Qualitative Success Indicators:**
- Users report "I can't lie to myself anymore with this app"
- Freelancers: "First time I trust my billable hours completely"
- Managers: "I'm actually finishing high-value work instead of busy work"
- Task avoiders: "The app won't let me hide from scary tasks"

---

### Risk Mitigation

**Innovation Risk 1: Triage System Too Complex**
- **Risk:** Users don't understand three-state checkbox, abandon app
- **Mitigation:**
  - Onboarding tutorial mandatory (cannot skip)
  - Interactive demo with pre-populated tasks
  - Tooltips on every first interaction with each state
  - A/B test: Triage vs Traditional checkbox (measure Day 7 retention)
- **Fallback:** If comprehension <50% in beta, add "Classic Mode" with traditional checkbox (degraded experience)

**Innovation Risk 2: Auto Time Tracking Inaccurate**
- **Risk:** Timer bugs/crashes lose time data, users lose trust
- **Mitigation:**
  - Core Data persistence every 60 seconds
  - Timer recovery prompt on app reopen after crash
  - Manual time adjustment always available
  - Show accuracy stats in settings to build trust
- **Fallback:** If accuracy <85%, add manual start/stop buttons as optional mode

**Innovation Risk 3: "Honest Productivity" Messaging Too Harsh**
- **Risk:** Users reject "stop lying to yourself" positioning as accusatory
- **Mitigation:**
  - A/B test messaging: "Honest progress" vs "Stop lying" vs "Real productivity"
  - Beta user interviews about messaging perception
  - Soften in-app language while keeping concept
- **Fallback:** Pivot to "Focus-First Productivity" if "honest" messaging alienates users

**Innovation Risk 4: AI Costs Unsustainable at Scale**
- **Risk:** Whisper + GPT-4 costs exceed 15% of revenue
- **Mitigation:**
  - Free tier limited to 5 voice brain dumps/month
  - Premium unlimited voice = upsell driver
  - Monitor per-user AI cost weekly
  - Negotiate OpenAI volume pricing at 10K+ users
- **Fallback:** Implement Apple Speech Recognition for free tier (lower accuracy, instant transcription), Whisper for premium

**Innovation Risk 5: Competitors Copy Triage System**
- **Risk:** Todoist/Things release three-state checkbox clone
- **Mitigation:**
  - File defensive utility patent for UI pattern
  - Build brand around "anti-self-deception" philosophy (hard to copy)
  - Move fast - launch before competitors notice
  - Network effects: users invested in Triage methodology
- **Fallback:** Compete on AI voice acceleration + time tracking integration (harder to copy multiple innovations simultaneously)

---

### Innovation Validation Timeline

**Pre-Launch (Weeks 1-2):**
- Beta testing with 50 users
- Triage comprehension testing (target: >70%)
- Time tracking accuracy validation (target: 95% within ±5s)
- AI voice accuracy testing (target: 80%+ correct categorization)

**Launch Month 1:**
- Track innovation adoption metrics daily
- Triage usage rate vs traditional checkbox patterns
- Voice brain dump adoption rate
- User feedback sentiment analysis on "honest productivity" messaging

**Month 3 Checkpoint:**
- Innovation retention: Do users still use Triage correctly? (target: >60%)
- Feature stickiness: % of users using voice brain dump regularly (target: >40%)
- Competitive monitoring: Has anyone copied Triage? (file patent if traction proven)
- Cost validation: AI costs vs revenue (target: <10%)

**Month 6 Decision Point:**
- If innovation metrics strong: Double down - patent Triage, increase marketing around unique features
- If innovation metrics weak: Pivot - make innovations optional, add traditional modes
- If competitor copying: Accelerate moat-building - add features competitors can't easily replicate

---

## Mobile App Specific Requirements

### Platform Strategy

**iOS-First Approach (MVP)**
- **Primary Platform**: iOS 16+ (Swift/SwiftUI in Xcode)
- **Target Devices**: iPhone (primary), iPad (secondary - adaptive layout)
- **Android Strategy**: TBD - decision after iOS market validation
  - If strong traction → evaluate Native Android (Kotlin) vs React Native
  - Deferred to post-MVP based on iOS Premium conversion rates

### Technical Architecture Considerations

**Native iOS Development Stack**
- **Language**: Swift 5.9+
- **UI Framework**: SwiftUI (declarative UI, Live Activity support)
- **Data Persistence**: Core Data (local-first architecture)
- **Audio Processing**: AVFoundation (voice recording)
- **AI Integration**:
  - Whisper API (OpenAI) - voice transcription
  - GPT-4 API - task extraction & categorization
- **Monetization**: StoreKit 2 (In-App Purchase for Premium $9.99/month)

### Offline Mode & Sync Strategy

**Hybrid Offline/Online Architecture**
- **Core Functionality Offline**:
  - Task CRUD operations (Create, Read, Update, Delete)
  - Triage checkbox state management (⬜→◧→◼)
  - Manual timer tracking
  - Text-based task input

- **Online-Required Features**:
  - AI Voice Brain Dump (Whisper transcription)
  - Task categorization via GPT-4

- **Offline Fallback for Voice**:
  - Record audio locally (AVAudioRecorder → Core Data blob)
  - Queue for background sync when internet available
  - User sees: "Voice recorded - processing when online"
  - Background URLSession uploads audio → triggers Whisper → updates tasks

**Sync Architecture**:
- Local-first: Core Data = source of truth
- Optional cloud sync (CloudKit or custom backend) - post-MVP feature
- Conflict resolution: Last-write-wins for MVP

### Device Features & Permissions

**Required iOS Permissions**:
1. **Microphone Access** (NSMicrophoneUsageDescription)
   - Purpose: "TriageToDo uses your microphone for AI-powered voice brain dumps to quickly capture tasks"
   - Critical for Whisper voice input feature

2. **Background Audio** (if background recording needed)
   - Audio session category: `.record`

**iOS-Specific Integrations**:
1. **Live Activity (Lock Screen)**
   - Display current ◧ (in-progress) task
   - Real-time timer updates on lock screen
   - Quick actions: "Complete Task" / "Pause Timer"
   - Requires iOS 16.1+ ActivityKit

2. **Haptic Feedback**
   - **Light haptic** on ⬜ → ◧ (task start)
   - **Medium haptic** on ◧ → ◼ (task complete)
   - **Notification haptic** on timer milestones (30min, 1h, 2h)
   - Uses `UIImpactFeedbackGenerator`

**Post-MVP Device Features** (v1.1+):
- Apple Watch complications (timer on wrist)
- Siri Shortcuts ("Hey Siri, start brain dump")
- Widgets (Home Screen task list)
- Focus Mode integration (DND while ◧ task active)

### App Store Compliance

**Monetization Model**:
- **Free Tier**: 1-3 focus tasks, 5 voice brain dumps/month
- **Premium Tier**: $9.99/month (or $99.99/year - 16% discount)
  - Unlimited tasks (up to 5 focus tasks)
  - Unlimited voice brain dumps
  - Advanced analytics (honest productivity metrics)

**StoreKit 2 Implementation**:
- In-App Purchase (auto-renewable subscription)
- Apple 30% revenue share (standard App Store terms)
- Graceful downgrade: Premium → Free (retain data, limit features)
- Restore purchases across devices (Apple ID sync)

**App Store Review Compliance**:
- No external payment links (violates 3.1.1 - In-App Purchase requirement)
- Privacy Policy required (AI transcription = data processing)
- Microphone permission rationale in Info.plist
- App Privacy details: Audio data collected, used for transcription, not shared
- No misleading "productivity guarantees" in marketing copy

### Platform-Specific Design Considerations

**iOS Human Interface Guidelines**:
- Native navigation patterns (SwiftUI NavigationStack)
- SF Symbols for icons (system-native feel)
- Dynamic Type support (accessibility)
- Dark Mode compliance (color schemes adapt)
- Safe Area insets (iPhone notch/Dynamic Island)

**Performance Requirements**:
- **App Launch**: <2 seconds (cold start critical for quick task entry)
- **Voice Recording**: <200ms to start recording (tap → immediate feedback)
- **Triage Checkbox**: <50ms haptic response (tactile immediacy)
- **Timer Updates**: 1-second precision (Core Data batching to avoid battery drain)

### Implementation Considerations

**MVP Development Priorities**:
1. ✅ **Core Task Management** (local Core Data CRUD)
2. ✅ **Triage System** (three-state checkbox + haptics)
3. ✅ **Manual Timer** (UI-driven start/stop via state changes)
4. ✅ **Text Input** (manual task entry)
5. ✅ **Voice Brain Dump** (AVFoundation → Whisper API → GPT-4)
6. ✅ **Offline Queue** (local audio storage + background sync)
7. ✅ **Live Activity** (lock screen timer display)
8. ✅ **In-App Purchase** (StoreKit 2 Premium subscription)

**Post-MVP Enhancements** (v1.1+):
- Apple Watch app
- Siri Shortcuts
- Widgets
- CloudKit sync (multi-device)
- Android evaluation

---

## Project Scoping & Phased Development

### MVP Strategy & Philosophy

**MVP Approach: Revenue MVP**

TriageToDo follows a **Revenue MVP strategy** - launching with a complete monetization model to validate willingness-to-pay early while delivering core user value through the two essential differentiators: Triage system and AI Voice acceleration.

**Strategic Rationale:**
- **Fast Market Validation:** Test premium conversion rates ($7.49 Basic, $15.99 Pro) within first 30 days
- **Cost Protection:** Voice AI has real costs (Whisper API) - time-limited tiers prevent bankruptcy from power users
- **Early Adopter Revenue:** Lifetime presale ($199.99) generates immediate cash to fund Phase 2 development
- **Lean Scope:** Focus on core problem-solving features that justify premium pricing, defer polish to post-MVP

**Resource Requirements:**
- **Team Size:** Solo developer or 2-person team (1 iOS dev + 1 designer/PM)
- **Timeline:** 8 weeks from development start to App Store launch
- **Skills Needed:** Swift/SwiftUI, Core Data, API integration (Whisper/GPT-4), StoreKit 2, iOS performance optimization

### MVP Feature Set (Phase 1 - 8 Weeks)

**Core User Journeys Supported:**

TriageToDo MVP supports all three primary user journeys with focused implementations:

1. **Alex (Freelancer) - Billable Hours Tracking:**
   - Triage system (⬜→◧→◼) = automatic time tracking on task state changes
   - Weekly stats export = accurate billable hours reporting
   - Voice brain dump = fast task capture between client calls
   - **MVP Limitation:** No cloud export yet (manual screenshot/copy stats for invoicing)

2. **Sarah (Manager) - Escape Productivity Theater:**
   - Forced focus (only ONE ◧ task) = can't escape to fake easy tasks
   - Harvard Box flow = structured daily planning in 5 minutes
   - Triage prevents adding trivial tasks just to check them off
   - **MVP Limitation:** No advanced analytics showing productivity patterns yet

3. **Mark (Executor) - Confront Avoidance:**
   - Triage visual commitment (◧ = "I'm IN this task") = forced honesty
   - Weekly stats highlight overdue high-priority tasks = surface avoidance
   - Voice brain dump during commute = capture scary tasks before rationalizing avoidance
   - **MVP Limitation:** No "scary task" identification algorithms yet (manual user awareness)

**Must-Have Capabilities:**

**Core Execution System:**
- ✅ Three-state Triage checkbox (⬜ → ◧ → ◼) with single-task enforcement
- ✅ Haptic feedback (Light haptic on ◧, Medium on ◼, Notification on timer milestones)
- ✅ Automatic time tracking triggered by Triage state changes (no separate timer UI)
- ✅ Timer display: elapsed time on ◧ tasks (real-time), total time on ◼ tasks
- ✅ Task limit enforcement: 20 active tasks maximum + queue system

**Harvard Box Methodology:**
- ✅ Brain Dump screen: Dual input mode (voice recording OR manual text entry)
- ✅ Categorize screen: AI auto-categorization (Work/Personal/Health preset categories) with manual override (swipe gesture)
- ✅ Prioritize screen: Visual selection of 1-5 focus tasks from categorized list
- ✅ "Your Current" main screen: Clean Typeform-style UI showing only selected 1-5 focus tasks
- ✅ Task progression flow: Brain Dump → Categorize → Prioritize → Execute (Triage)

**AI Voice Integration:**
- ✅ Voice recording: AVFoundation audio capture with encrypted local storage
- ✅ Offline queue: Audio saved locally, background sync when internet available
- ✅ Whisper API transcription: 90+ languages including Polish/English
- ✅ GPT-4 task extraction: Parse transcription into structured tasks with categories
- ✅ Time limits per tier: Free (5 min), Basic (10 min), Pro (15 min) - hard cutoff with 80% warning
- ✅ Manual text input: Always available as fallback or preference

**Data Architecture:**
- ✅ Core Data local-first: 100% offline functionality for core features (Triage, manual input, timer)
- ✅ Encrypted audio storage: iOS Keychain for audio files, auto-delete post-transcription
- ✅ Sync strategy: Local = source of truth, cloud only for AI processing
- ✅ Data persistence: Timer state saved every 60 seconds, crash recovery on app reopen

**Monetization System:**
- ✅ StoreKit 2 implementation: Auto-renewable subscriptions + one-time purchases
- ✅ Three subscription tiers:
  - **Free:** 1-3 focus tasks, 5 voice brain dumps/month (5 min each = 25 min total), basic weekly stats
  - **Basic $7.49/month:** 1-5 focus tasks, 20 voice brain dumps/month (10 min each = 200 min total), weekly stats
  - **Pro $15.99/month:** 1-5 focus tasks, unlimited brain dumps (15 min limit per dump = 450 min/month), advanced analytics, cloud export (v1.1)
- ✅ Annual plans: Basic $74.99/year (save 17%), Pro $159.99/year (save 17%)
- ✅ **Lifetime Presale:** Pro Lifetime $199.99 one-time (limited to early adopters - first 500 users or first 90 days)
- ✅ Credit packs (IAP add-ons when monthly limit exhausted):
  - 50 minutes: $1.99
  - 150 minutes: $4.99
  - 300 minutes: $8.99
- ✅ Credit rollover: Unused credits roll over max 2 months (incentive to stay subscribed)
- ✅ Graceful degradation: Premium → Free downgrade retains data, limits features

**iOS Native Features:**
- ✅ Microphone permission: NSMicrophoneUsageDescription with clear rationale
- ✅ Haptic feedback: UIImpactFeedbackGenerator (Light/Medium/Notification)
- ✅ Native navigation: SwiftUI NavigationStack with iOS design patterns
- ✅ Dark Mode: Automatic color scheme adaptation
- ✅ Dynamic Type: Accessibility support for text scaling
- ✅ SF Symbols: System-native icons throughout UI

**Onboarding & Education:**
- ✅ First-run tutorial: 30-second "Why Triage > Checkbox" explainer (can't skip)
- ✅ Interactive demo: 3 pre-populated tasks showing ⬜/◧/◼ states with tap interactions
- ✅ Tooltips: Context-sensitive help on first interaction with each Triage state
- ✅ Onboarding quiz: 3 questions generate user's first 3 focus tasks automatically

**Statistics & Reporting:**
- ✅ Weekly stats dashboard:
  - Total tasks completed (⬜ → ◧ → ◼ count)
  - Total hours tracked (sum of ◧ → ◼ durations)
  - Current streak (consecutive days with completed tasks)
  - Overdue high-priority tasks highlighted (anti-avoidance)
- ✅ Task completion history: 7-day view with daily breakdown
- ✅ Basic export: Screenshot weekly stats or copy text summary for client invoices

**Explicitly OUT of MVP (Deferred to v1.1):**
- ❌ Live Activity (lock screen timer integration) - high value but not MVP blocker
- ❌ Cloud export (Google Drive, Dropbox, iCloud) - manual workarounds sufficient for MVP
- ❌ Advanced analytics (monthly/yearly trends, productivity patterns) - Pro feature post-launch
- ❌ AI learning from corrections (improve categorization over time) - requires usage data first
- ❌ 30-day inactive task force decision - anti-stagnation feature for mature users
- ❌ Smart notifications ("Still working on [task]?") - needs behavioral data to be smart
- ❌ Calendar integration (time block scheduling) - complex, defer to v1.1
- ❌ Custom categories (beyond Work/Personal/Health) - preset categories validate first
- ❌ Apple Watch complications - nice-to-have, not core
- ❌ Siri Shortcuts - polish feature
- ❌ Widgets - discovery feature, not execution critical

**MVP Success Criteria:**
- Users complete first task using full Triage flow (⬜ → ◧ → ◼) within onboarding: >70%
- Day 7 retention: >30% (productivity apps benchmark)
- Premium conversion within 30 days: >3% (validates pricing)
- App Store rating: >4.0 (sufficient for organic discovery)
- Zero critical bugs in beta (50 users, 2 weeks pre-launch)

### Post-MVP Features (Phase 1.1 - Months 2-4)

**Priority 1: High-Value User Requests (Based on Beta Feedback)**

These features will be prioritized based on actual user feedback during beta and first 30 days post-launch:

**Live Activity Integration:**
- Lock screen shows current ◧ task name + running timer
- Quick actions: "Complete Task" button on lock screen
- Dynamic Island support (iPhone 14 Pro+)
- **Why Post-MVP:** Requires iOS 16.1+ ActivityKit expertise, nice-to-have not blocker
- **User Value:** Persistent awareness of active task, reduces app reopens

**Cloud Export & Reporting:**
- Export brain dump transcriptions to Google Drive, Dropbox, iCloud as text files
- Generate billable hours reports (CSV, PDF formats)
- Share weekly stats via link or email
- **Why Post-MVP:** Manual screenshot/copy sufficient for MVP validation
- **User Value:** Freelancers #1 request - professional client invoicing

**Advanced Analytics Dashboard:**
- Monthly/yearly productivity trends
- Task completion rate by category (Work vs Personal vs Health)
- Average task duration by type
- Productivity patterns (best hours, worst days)
- Streak tracking with historical view
- **Why Post-MVP:** Requires accumulated usage data (30+ days)
- **User Value:** Pro tier upsell, data-driven self-improvement

**AI Learning & Personalization:**
- AI learns from user corrections (manual category changes)
- Improved task extraction accuracy over time
- Personalized category suggestions based on keywords
- Auto-detect client names, project names from voice patterns
- **Why Post-MVP:** Needs usage data corpus to train on
- **User Value:** Reduces manual corrections, faster brain dump processing

**Priority 2: Retention & Engagement Features (Months 3-4)**

**Smart Notifications:**
- "Still working on [task]?" after 2 hours in ◧ state
- "Daily brain dump reminder" at user's preferred time
- "High-priority task overdue" gentle nudge
- Configurable: frequency, tone (supportive vs strict), DND hours
- **Why Post-MVP:** Requires behavioral data to avoid annoying users
- **User Value:** Gentle accountability without nagging

**30-Day Inactive Task Force Decision:**
- Tasks untouched for 30 days = forced decision prompt
- Options: "Do it today", "Defer 30 days", "Delete forever"
- Anti-zombie-task system (prevents endless list bloat)
- **Why Post-MVP:** Only relevant after users accumulate tasks
- **User Value:** River flow philosophy - keep list fresh, no stagnation

**Calendar Integration:**
- Time block scheduling: drag tasks to calendar slots
- Sync with Apple Calendar (read events, avoid conflicts)
- Swipe gesture: brain dump note → calendar event
- **Why Post-MVP:** Complex permissions + UX, defer until core proven
- **User Value:** Advanced planning for business professionals

**Custom Categories:**
- User-defined categories beyond Work/Personal/Health
- Category icons and colors customization
- Category-based filtering and stats
- **Why Post-MVP:** Preset categories validate MVP, custom adds complexity
- **User Value:** Power users with specialized workflows

**Priority 3: Premium Upsell & Polish (Months 3-4)**

**Apple Watch App:**
- View current ◧ task on wrist
- Timer display with complications
- Quick complete button (tap ◧ → ◼ from watch)
- Voice brain dump from watch (transcribe on phone)
- **Why Post-MVP:** Requires watchOS expertise, nice-to-have
- **User Value:** Convenience for on-the-go users

**Siri Shortcuts:**
- "Hey Siri, start brain dump" → opens recording screen
- "Hey Siri, what's my focus today?" → reads current ◧ task
- "Hey Siri, complete current task" → marks ◧ → ◼
- **Why Post-MVP:** Polish feature, not core workflow
- **User Value:** Voice-assistant integration for hands-free use

**Home Screen Widgets:**
- Small widget: Current ◧ task + timer
- Medium widget: Today's 1-5 focus tasks with Triage checkboxes
- Large widget: Weekly stats summary
- **Why Post-MVP:** Discovery feature, users must find app valuable first
- **User Value:** Glanceable productivity, app stickiness

**Dark Mode Refinement:**
- Custom dark mode colors (not just system default)
- OLED black option (battery savings)
- Auto-switch based on time of day
- **Why Post-MVP:** System dark mode works for MVP
- **User Value:** Aesthetic preference, minor battery impact

**Focus Mode Integration:**
- iPhone Focus Mode triggers when ◧ task active
- Auto-enable DND, hide non-essential notifications
- Disable when task completed (◧ → ◼)
- **Why Post-MVP:** iOS 15+ Focus API, nice integration
- **User Value:** Deep work environment automation

### Vision & Future Phases

**Phase 2: Android Platform (Months 7-12, Q1-Q2 2026)**

**Decision Point (Month 6):**
- Evaluate iOS traction: 50K+ users AND 7%+ premium conversion = greenlight Android
- Technology choice: Native Android (Kotlin/Jetpack Compose) vs React Native (shared codebase)
- Recommendation: Wait for iOS data before committing resources

**Android MVP Features:**
- Feature parity with iOS v1.1 (includes Live Activity equivalent: Android persistent notifications)
- Native Android design (Material Design 3)
- Google Play In-App Billing (same pricing tiers)
- Cross-platform sync via CloudKit or custom backend
- **Timeline:** 6 months development (assuming native Android)
- **Team:** Hire Android developer OR cross-train iOS dev in Kotlin

**Phase 3: Desktop Applications (Months 13-18, Q2-Q3 2026)**

**macOS App:**
- Mac Catalyst (SwiftUI code reuse from iOS)
- Larger screen = enhanced stats dashboards, better brain dump editing
- Menu bar integration: timer always visible, quick task access
- Keyboard shortcuts for power users
- **Timeline:** 3 months (leverages iOS codebase)

**Windows App:**
- Technology decision: Electron (web-based) OR .NET MAUI (native)
- Trade-off: Electron = faster (3 months), MAUI = better performance (6 months)
- Feature parity with macOS version
- **Timeline:** 3-6 months depending on tech choice

**Cross-Device Continuity:**
- Start brain dump on iPhone (commute) → finish on desktop (office)
- iCloud sync for Apple ecosystem, custom backend for cross-platform
- Conflict resolution: Last-write-wins for MVP, operational transform for advanced

**Phase 4: Long-Term Vision (Year 2+)**

**Team Collaboration (IF Market Demands):**
- Shared team workspaces
- Task assignment and delegation
- Team stats and accountability dashboards
- **Caveat:** NOT forcing this - TriageToDo is personal productivity first, team second

**Integrations & Ecosystem:**
- Slack: Post completed tasks, brain dump summaries
- Notion: Export brain dumps as Notion pages
- Google Calendar: Native two-way sync (not just read)
- Zapier/Make: Webhook integrations for power users
- **Value:** Connect TriageToDo to existing workflows

**AI Insights & Coaching:**
- "You spend 70% time on Work but only complete 40% - why?"
- Identify procrastination patterns: "You avoid Design tasks on Mondays"
- Suggest optimal task scheduling based on historical completion rates
- **Value:** Move from tracking to coaching

**Voice Assistant Personality:**
- "Hey TriageToDo, what's my focus today?"
- Conversational AI agent (GPT-4) with personality
- Proactive suggestions: "You usually do creative work in mornings - want to prioritize Design tasks?"
- **Value:** Evolve from tool to AI productivity coach

**Wearable & IoT Expansion:**
- Apple Watch app (Phase 1.1 preview, full featured here)
- Android Wear OS
- Smart home integration: "Alexa, mark my task complete"
- **Value:** Ubiquitous productivity tracking across devices

**Market Expansion:**
- Localization: Polski, Spanish, German, French, Japanese (Whisper already supports)
- Regional pricing: Adjust tiers for purchasing power parity
- B2B sales: Enterprise licenses for teams (if traction)

**Vision Success = TriageToDo Becomes:**
- #1 "Honest Productivity" app (defining new category vs traditional TODO apps)
- Default choice for freelancers tracking billable hours (10K+ freelancer users)
- Reference standard for anti-self-deception UI patterns (Triage system adopted by others)
- Sustainable business: $500K+ annual revenue, 100K+ users, profitable without VC funding

### Risk Mitigation Strategy

**Technical Risks:**

**Risk 1: Triage System Too Complex for Users**
- **Probability:** Medium (users accustomed to binary checkboxes)
- **Impact:** High (core differentiator fails if not understood)
- **Mitigation:**
  - Mandatory onboarding tutorial (can't skip)
  - Interactive demo with 3 pre-populated tasks
  - Tooltips on every first interaction
  - A/B test in beta: Triage vs Traditional checkbox, measure Day 7 retention
- **Contingency:** If comprehension <50% in beta, add "Classic Mode" with traditional checkboxes (degraded experience fallback)

**Risk 2: AI Voice Costs Unsustainable**
- **Probability:** Low (time limits protect costs)
- **Impact:** High (bankruptcy if unlimited voice offered)
- **Mitigation:**
  - Hard time limits per tier: Free 5 min, Basic 10 min, Pro 15 min
  - Warning at 80% usage: "1 minute remaining - upgrade or buy credits"
  - Credit pack upsell: 50/150/300 min add-ons ($1.99/$4.99/$8.99)
  - Monitor per-user AI cost weekly: alert if >20% of revenue
- **Contingency:** If costs exceed 15% of revenue, reduce Pro limit to 10 min or increase Pro price to $19.99

**Risk 3: Auto Time Tracking Inaccurate**
- **Probability:** Medium (app crashes, background task limits)
- **Impact:** High (freelancers lose trust, core value prop fails)
- **Mitigation:**
  - Core Data persistence every 60 seconds
  - Timer recovery prompt on app reopen after crash: "Were you still working on [task]? Elapsed: X minutes"
  - Manual time adjustment always available (long-press timer)
  - Show accuracy stats in settings: "95.2% of tracked time within ±5s" (build trust)
- **Contingency:** If accuracy <85% in beta, add manual start/stop buttons as optional mode

**Risk 4: Whisper Transcription Accuracy Too Low**
- **Probability:** Low (Whisper is industry-leading)
- **Impact:** Medium (user frustration if >5 corrections per brain dump)
- **Mitigation:**
  - User correction tracking: monitor avg corrections per brain dump
  - Target: 95%+ accuracy for clear speech, 85%+ for noisy environments
  - Manual text input always available as fallback
  - Display confidence scores: "AI is 92% confident - review carefully"
- **Contingency:** If accuracy <80%, integrate Apple Speech Recognition for preview + Whisper for final (hybrid approach)

**Risk 5: iOS Performance Issues (Battery, Launch Speed)**
- **Probability:** Medium (background timers drain battery)
- **Impact:** High (users uninstall if heavy battery drain)
- **Mitigation:**
  - Target: <5% battery drain per hour active use
  - Core Data batching: write every 60s, not every second
  - Background task optimization: use iOS BGTaskScheduler efficiently
  - Performance testing: monitor battery usage stats in TestFlight beta
- **Contingency:** If battery drain >10% per hour, reduce timer update frequency to 5-second intervals (acceptable accuracy loss)

**Market Risks:**

**Risk 6: Users Don't Pay for Productivity Apps**
- **Probability:** Medium (freemium conversion benchmark = 2-5%)
- **Impact:** High (revenue model fails)
- **Mitigation:**
  - Free tier valuable enough to retain users (1-3 tasks, 5 voice/month)
  - Premium clear value: unlimited voice, advanced analytics, cloud export
  - Lifetime presale for early adopters: $199.99 upfront cash
  - Target: 5% conversion = 500 paying users / 10K downloads = $2,495/month
- **Contingency:** If conversion <2% after 90 days, pivot pricing: lower Pro to $9.99, add middle tier $12.99, increase free tier limits

**Risk 7: Competitors Copy Triage System**
- **Probability:** Medium (Todoist/Things could clone)
- **Impact:** Medium (moat eroded if copied)
- **Mitigation:**
  - File defensive utility patent: "Three-state task indicator with single-task enforcement for preventing productivity simulation"
  - Build brand around "anti-self-deception" philosophy (hard to copy positioning)
  - Move fast: launch before competitors notice (8-week MVP)
  - Network effects: users invested in Triage methodology unlikely to switch
- **Contingency:** Compete on AI voice acceleration + time tracking integration (harder to copy multiple innovations simultaneously)

**Risk 8: App Store Rejection**
- **Probability:** Low (following guidelines)
- **Impact:** High (launch delay)
- **Mitigation:**
  - Privacy Policy compliant: clear audio data usage disclosure
  - Microphone permission rationale in Info.plist
  - No misleading marketing claims ("guaranteed productivity")
  - No external payment links (3.1.1 violation)
  - Pre-submission review: use App Store Connect preview
- **Contingency:** If rejected, address issues within 48 hours (common: permission descriptions, metadata)

**Risk 9: Market Saturation (Too Many TODO Apps)**
- **Probability:** High (1000+ TODO apps exist)
- **Impact:** Medium (hard to get noticed)
- **Mitigation:**
  - Position in NEW category: "Honest Productivity" vs traditional TODO apps
  - Product Hunt launch: "The app that stops you lying to yourself about progress"
  - Controversial marketing: "Your TODO app makes you fake productivity - ours won't let you"
  - Target niche first: Freelancers tracking billable hours (specific pain point)
- **Contingency:** If organic growth <10% MoM, invest in paid acquisition: App Store Search Ads targeting "time tracking" keywords

**Resource Risks:**

**Risk 10: Solo Developer Burnout (8-Week Timeline Aggressive)**
- **Probability:** Medium (ambitious scope for solo dev)
- **Impact:** High (launch delay, quality suffers)
- **Mitigation:**
  - Ruthless scope discipline: MVP list is FINAL, no feature creep
  - Weekly milestone checkpoints: Week 2 (Core Data), Week 4 (Triage UI), Week 6 (AI integration), Week 8 (polish + TestFlight)
  - Pre-built components: Use open-source libraries where possible (avoid NIH syndrome)
  - Beta testing: 50 users find bugs developer misses
- **Contingency:** If Week 6 milestone missed, cut features: Live Activity → v1.1, Haptics → v1.1, focus on core Triage + Voice only

**Risk 11: AI API Pricing Increases (OpenAI)**
- **Probability:** Low (Whisper pricing stable since launch)
- **Impact:** Medium (margins compressed)
- **Mitigation:**
  - Negotiate volume pricing at 10K+ users
  - Monitor OpenAI pricing announcements
  - Time limits protect from runaway costs
  - Profit margin buffer: Pro $15.99 - $2.70 AI cost = $13.29 (83% margin)
- **Contingency:** If Whisper price doubles, reduce time limits (Pro 15 min → 10 min) or increase Pro price to $19.99

**Risk 12: Lifetime Users Outlive Profitability**
- **Probability:** Medium (lifetime $199.99 = 12.5 months Pro)
- **Impact:** Low (limited to early adopters only)
- **Mitigation:**
  - Limit lifetime sales: First 500 users OR first 90 days only
  - Assume 2-year average usage (industry churn data)
  - Lifetime users subsidized by monthly subscribers (80%+ of revenue)
  - Marketing value: "500 Lifetime spots sold out in 30 days!" = urgency for monthly
- **Contingency:** If lifetime users >30% of base (unusual), end lifetime offer early

**Validation Approach:**

**Beta Testing Protocol (50 Users, 2 Weeks Pre-Launch):**

**Week 1: Core Functionality Validation**
- Triage comprehension: Survey after Day 3 - "Do you understand ⬜ → ◧ → ◼?" Target: >70% "completely understand"
- Time tracking accuracy: Compare app vs manual stopwatch for 5 tasks - Target: 95% within ±5s
- AI Voice accuracy: Track avg corrections per brain dump - Target: <2 corrections
- Forced focus effectiveness: Monitor ◧ → ⬜ → ◧ patterns (task switching) - should decrease by Day 7

**Week 2: Value Proposition Testing**
- "Honest productivity" validation: Interview question "Can you fake productivity with this app?" - Target: "No" or "I tried but couldn't"
- Premium willingness-to-pay: Survey "Would you pay $7.49/month for unlimited voice?" - Target: >30% "Yes"
- User journey completion: % of users who complete Alex/Sarah/Mark scenarios - Target: >60%
- Net Promoter Score: "Recommend to friend?" (0-10 scale) - Target: NPS >30

**Launch Metrics (First 90 Days):**
- Week 1: 1,000 downloads, 200 active users (20% activation), 10 premium conversions
- Week 4: 3,000 downloads, 1,200 active users (40% activation), 60 premium (2% conversion)
- Week 12: 10,000 downloads, 4,000 active users, 500 premium (5% conversion = $2,495/month revenue)
- App Store rating: >4.0 by Week 4 (organic discovery threshold)
- Day 7 retention: >30% (productivity app benchmark)

**Success = Green Light for Phase 1.1:**
- 5%+ premium conversion validates pricing model
- 30%+ Day 7 retention validates core value prop
- >4.0 App Store rating validates product quality
- Qualitative feedback: "I can't lie to myself anymore" = positioning works

**Failure = Pivot Required:**
- <2% premium conversion after 90 days = pricing too high OR free tier too generous
- <20% Day 7 retention = product doesn't solve real problem OR onboarding fails
- <3.5 App Store rating = critical bugs OR UX frustration
- Qualitative feedback: "Too complicated" = Triage system failed

---

## Functional Requirements

### Task Management

**Core Task Operations:**
- **FR1:** Users can create tasks manually via text input
- **FR2:** Users can edit task titles and descriptions
- **FR3:** Users can delete tasks
- **FR4:** Users can assign tasks to preset categories (Work, Personal, Health)
- **FR5:** Users can manually change task categories via swipe gesture
- **FR6:** Users can view all active tasks grouped by category
- **FR7:** Users can designate 1-5 tasks as "focus tasks" for current execution
- **FR8:** System enforces maximum 20 active tasks limit
- **FR9:** Tasks exceeding active limit are automatically moved to queue
- **FR10:** Users can promote queued tasks to active status

### Triage Execution System

**Three-State Checkbox:**
- **FR11:** Users can mark tasks with three distinct states: not started (⬜), in progress (◧), completed (◼)
- **FR12:** Users can transition tasks from ⬜ to ◧ by tapping checkbox
- **FR13:** Users can transition tasks from ◧ to ◼ by tapping checkbox
- **FR14:** System enforces that only ONE task can be in ◧ state at any time
- **FR15:** System prevents users from marking a second task as ◧ while another task is ◧
- **FR16:** System provides haptic feedback on task state transitions (Light on ⬜→◧, Medium on ◧→◼)
- **FR17:** System provides haptic feedback on timer milestones (30min, 1h, 2h)
- **FR18:** Completed tasks (◼) display with strikethrough text styling

### Harvard Box Workflow

**Brain Dump Phase:**
- **FR19:** Users can record voice brain dumps via microphone
- **FR20:** Users can enter brain dump content via text input
- **FR21:** System saves voice recordings locally with encryption
- **FR22:** System displays recording duration during voice capture
- **FR23:** System enforces time limits on voice recordings per subscription tier (Free: 5min, Basic: 10min, Pro: 15min)
- **FR24:** System warns users at 80% of recording time limit
- **FR25:** System automatically stops recording when time limit reached

**Categorization Phase:**
- **FR26:** System automatically extracts tasks from voice transcriptions
- **FR27:** System automatically categorizes extracted tasks into Work/Personal/Health
- **FR28:** Users can review AI-suggested task categorizations
- **FR29:** Users can manually override AI task categorizations
- **FR30:** Users can view all extracted tasks grouped by category

**Prioritization Phase:**
- **FR31:** Users can select 1-5 tasks as daily focus from categorized task list
- **FR32:** System enforces minimum 1 focus task selection
- **FR33:** System enforces maximum 5 focus tasks selection
- **FR34:** Users can reorder focus tasks by priority

**Execution Phase:**
- **FR35:** Users can view only their selected 1-5 focus tasks on main execution screen
- **FR36:** Users can execute focus tasks using Triage system (⬜→◧→◼)

### AI Voice Processing

**Voice Recording:**
- **FR37:** System captures audio via device microphone
- **FR38:** System stores audio files locally with encryption before processing
- **FR39:** System queues voice recordings for processing when device is offline
- **FR40:** System automatically processes queued recordings when internet connection available

**Transcription:**
- **FR41:** System transcribes voice recordings to text via Whisper API
- **FR42:** System supports transcription in 90+ languages including Polish and English
- **FR43:** System detects language automatically from audio
- **FR44:** Users can view transcription results before task extraction

**Task Extraction:**
- **FR45:** System parses transcriptions to extract individual tasks using GPT-4
- **FR46:** System identifies task categories from transcription context
- **FR47:** Users can correct AI extraction errors
- **FR48:** System deletes audio files after successful transcription (configurable: immediate or 0-7 days retention)

### Time Tracking & Analytics

**Automatic Time Tracking:**
- **FR49:** System automatically starts timer when task transitions to ◧ state
- **FR50:** System automatically stops timer when task transitions to ◼ state
- **FR51:** System displays elapsed time on tasks in ◧ state (real-time updates)
- **FR52:** System displays total tracked time on tasks in ◼ state
- **FR53:** System persists timer state every 60 seconds to prevent data loss
- **FR54:** System prompts for timer recovery if app crashes during ◧ task
- **FR55:** Users can manually adjust tracked time via long-press gesture

**Statistics & Reporting:**
- **FR56:** Users can view weekly stats dashboard showing total tasks completed
- **FR57:** Users can view weekly stats dashboard showing total hours tracked
- **FR58:** Users can view current streak (consecutive days with completed tasks)
- **FR59:** System highlights overdue high-priority tasks in weekly stats
- **FR60:** Users can view 7-day task completion history with daily breakdown
- **FR61:** Users can export weekly stats as text summary
- **FR62:** Users can screenshot weekly stats for external use

**Advanced Analytics (Pro Tier):**
- **FR63:** Pro users can view monthly productivity trends
- **FR64:** Pro users can view yearly productivity trends
- **FR65:** Pro users can view task completion rate by category
- **FR66:** Pro users can view average task duration by category

### Monetization & Access Control

**Subscription Tiers:**
- **FR67:** System supports three subscription tiers: Free, Basic ($7.49/month), Pro ($15.99/month)
- **FR68:** Free tier users can create 1-3 focus tasks
- **FR69:** Free tier users can record 5 voice brain dumps per month (5 min each, 25 min total)
- **FR70:** Basic tier users can create 1-5 focus tasks
- **FR71:** Basic tier users can record 20 voice brain dumps per month (10 min each, 200 min total)
- **FR72:** Pro tier users can create 1-5 focus tasks
- **FR73:** Pro tier users can record unlimited voice brain dumps (15 min per dump limit, 450 min/month)
- **FR74:** System enforces tier-specific feature access controls

**In-App Purchases:**
- **FR75:** Users can purchase subscription upgrades via Apple In-App Purchase (StoreKit 2)
- **FR76:** Users can purchase annual subscription plans (Basic: $74.99/year, Pro: $159.99/year)
- **FR77:** Users can purchase Lifetime Pro access ($199.99 one-time, limited to first 500 users or 90 days)
- **FR78:** Users can purchase credit packs when monthly voice limit exhausted (50min: $1.99, 150min: $4.99, 300min: $8.99)
- **FR79:** System rolls over unused voice credits for maximum 2 months
- **FR80:** Users can restore purchases across devices via Apple ID sync
- **FR81:** System gracefully downgrades Premium to Free tier (retains data, limits features)

### Data & Sync

**Local Storage:**
- **FR82:** System stores all task data locally using Core Data
- **FR83:** System functions 100% offline for core features (Triage, manual input, timer)
- **FR84:** System encrypts audio files at rest using iOS Keychain
- **FR85:** System persists timer state to prevent loss during app termination

**Background Sync:**
- **FR86:** System queues voice recordings for background upload when offline
- **FR87:** System uploads queued audio to Whisper API when internet connection restored
- **FR88:** System updates tasks with AI transcription results via background sync
- **FR89:** Users receive notification when queued voice recordings are processed

**Data Recovery:**
- **FR90:** System detects incomplete timer sessions on app reopen
- **FR91:** System prompts user to confirm timer recovery with elapsed time display
- **FR92:** Users can accept or reject recovered timer data
- **FR93:** System prevents data loss from app crashes or forced terminations

### Onboarding & Education

**First-Run Experience:**
- **FR94:** System presents mandatory onboarding tutorial on first app launch
- **FR95:** Users view 30-second "Why Triage > Checkbox" explainer video
- **FR96:** Users interact with 3 pre-populated demo tasks showing ⬜/◧/◼ states
- **FR97:** System displays context-sensitive tooltips on first interaction with each Triage state
- **FR98:** Users complete onboarding quiz (3 questions) that generates first 3 focus tasks

**Permissions:**
- **FR99:** System requests microphone permission with clear rationale for AI voice brain dumps
- **FR100:** System requests notification permissions for timer alerts and reminders
- **FR101:** Users can grant or deny permissions with graceful feature degradation

---

## Non-Functional Requirements

### Performance

**User Interface Responsiveness:**
- **NFR1:** App cold start completes within 2 seconds (90th percentile) on iPhone 12 or newer running iOS 16+
- **NFR2:** App cold start completes within 3 seconds (99th percentile) on iPhone 12 or newer running iOS 16+
- **NFR3:** Voice recording begins within 200 milliseconds of user tapping record button
- **NFR4:** Triage checkbox state transitions (⬜→◧, ◧→◼) complete within 100 milliseconds of tap
- **NFR5:** Haptic feedback triggers within 50 milliseconds of Triage state transition
- **NFR6:** Task list scrolling maintains 60 FPS on iPhone 12 or newer with up to 20 active tasks

**Timer Accuracy:**
- **NFR7:** Automatic time tracking accuracy remains within ±5 seconds of actual elapsed time for 95% of tracking sessions
- **NFR8:** Timer display updates every 1 second with ±100ms precision during ◧ task execution
- **NFR9:** Timer state persistence occurs every 60 seconds to Core Data with <50ms write latency

**AI Processing Performance:**
- **NFR10:** Whisper API transcription completes within 30 seconds for 5-minute audio recording (network dependent)
- **NFR11:** GPT-4 task extraction completes within 15 seconds for typical transcription (10-15 tasks)
- **NFR12:** Background audio upload queue processes within 5 minutes of internet connection restoration

**Battery Efficiency:**
- **NFR13:** Active app usage (foreground with timer running) consumes <5% device battery per hour
- **NFR14:** Background timer tracking (app in background with ◧ task) consumes <2% device battery per 8-hour workday
- **NFR15:** Voice recording consumes <3% device battery per 5-minute session

### Security

**Data Protection:**
- **NFR16:** All audio files stored locally are encrypted at rest using iOS Keychain encryption (AES-256)
- **NFR17:** Audio files are automatically deleted within 24 hours of successful transcription (default), with user-configurable retention (0-7 days)
- **NFR18:** Task data stored in Core Data is protected by iOS device encryption and passcode/biometric authentication
- **NFR19:** Network communication with Whisper/GPT-4 APIs uses TLS 1.3 encryption in transit
- **NFR20:** API keys and sensitive credentials stored in iOS Keychain, never in UserDefaults or plaintext

**Payment Security:**
- **NFR21:** All payment processing handled exclusively through Apple StoreKit 2 (no custom payment handling)
- **NFR22:** Subscription status validation occurs server-side (App Store receipt validation) to prevent client-side manipulation
- **NFR23:** Payment confirmation data never logged or stored locally

**Privacy Compliance:**
- **NFR24:** App complies with Apple App Store Privacy Guidelines (audio data usage disclosed in App Privacy section)
- **NFR25:** App complies with GDPR requirements for EU users (data deletion on request, clear consent for AI processing)
- **NFR26:** Microphone permission request includes clear rationale (NSMicrophoneUsageDescription in Info.plist)
- **NFR27:** No user data shared with third parties except AI processing APIs (Whisper, GPT-4) as disclosed in Privacy Policy

**Access Control:**
- **NFR28:** Subscription tier enforcement validated on every feature access attempt (client + server-side validation)
- **NFR29:** Premium feature access immediately revoked upon subscription cancellation (grace period: 0 days)
- **NFR30:** Credit pack purchases validated against Apple receipt before granting voice time

### Scalability

**User Growth Capacity:**
- **NFR31:** System architecture supports 10x user growth (10K → 100K users) with <10% performance degradation
- **NFR32:** Core Data local storage scales to 10,000+ tasks per user with <500ms query time
- **NFR33:** Background sync queue handles up to 50 pending voice recordings per user without data loss

**AI Cost Scalability:**
- **NFR34:** Whisper API costs remain <15% of monthly revenue at target 5% premium conversion rate
- **NFR35:** Time limit enforcement (Free: 5min, Basic: 10min, Pro: 15min) prevents runaway AI costs from power users
- **NFR36:** Credit rollover mechanism (2-month max) prevents unlimited credit accumulation abuse

**Infrastructure Scalability:**
- **NFR37:** Background URLSession upload handles concurrent audio uploads from 1,000+ users without throttling
- **NFR38:** StoreKit 2 transaction processing handles 100+ simultaneous subscription purchases without failure

### Reliability

**Data Integrity:**
- **NFR39:** Timer state persistence prevents data loss in 99.9% of app crashes or forced terminations
- **NFR40:** Core Data transaction handling ensures atomic writes (all-or-nothing) for task state changes
- **NFR41:** Audio file corruption rate <0.1% during recording or storage

**Crash Recovery:**
- **NFR42:** App detects incomplete timer sessions on reopen and prompts user for recovery in 100% of cases
- **NFR43:** Timer recovery prompt displays accurate elapsed time within ±10 seconds
- **NFR44:** User can accept or reject recovered timer data without data loss in either case

**Offline Reliability:**
- **NFR45:** Core task operations (create, edit, delete, Triage state changes) function 100% offline
- **NFR46:** Voice recording queue stores unlimited recordings locally (limited only by device storage) during extended offline periods
- **NFR47:** Background sync automatically retries failed uploads up to 3 times with exponential backoff (1min, 5min, 15min)

**Network Resilience:**
- **NFR48:** Whisper API failures trigger graceful error message with option to retry or save for later
- **NFR49:** GPT-4 API failures fall back to "review transcription manually" mode (transcription shown, no auto-categorization)
- **NFR50:** Network timeout for API calls set to 60 seconds (Whisper) and 30 seconds (GPT-4) with user-facing timeout message

**App Store Stability:**
- **NFR51:** Zero critical crashes (app termination) in TestFlight beta testing (50 users, 2 weeks)
- **NFR52:** Crash-free rate >99.5% in production (App Store Analytics metric)
- **NFR53:** StoreKit 2 purchase flow completion rate >95% (abandoned transactions <5%)

### Accessibility

**Visual Accessibility:**
- **NFR54:** App supports iOS Dynamic Type with 7 text size levels (XS to XXXL) without UI layout breaking
- **NFR55:** Triage checkbox states (⬜/◧/◼) remain distinguishable with minimum 4.5:1 contrast ratio (WCAG AA standard)
- **NFR56:** All interactive elements (buttons, checkboxes, swipe gestures) meet minimum 44x44pt touch target size
- **NFR57:** Dark Mode color schemes maintain minimum 3:1 contrast ratio for non-text elements

**Screen Reader Support:**
- **NFR58:** All UI elements have descriptive accessibility labels for VoiceOver users
- **NFR59:** Triage checkbox state changes announced via VoiceOver ("Task marked in progress", "Task completed")
- **NFR60:** Timer values announced via VoiceOver every 5 minutes during ◧ task execution
- **NFR61:** Voice recording status announced via VoiceOver ("Recording started", "1 minute remaining")

**Motor Accessibility:**
- **NFR62:** All gestures (tap, swipe, long-press) have alternative accessible actions via VoiceOver rotor
- **NFR63:** Haptic feedback can be disabled in iOS Settings (system-level control) without breaking functionality
- **NFR64:** Voice recording supports external switch control for users with motor impairments

**WCAG Compliance:**
- **NFR65:** App meets WCAG 2.1 Level AA standards for perceivable, operable, understandable, and robust content
- **NFR66:** Color is not used as the only visual means of conveying information (Triage states use shape + color)

### Integration

**AI API Integration:**
- **NFR67:** Whisper API integration supports API version changes with backward compatibility for 90 days
- **NFR68:** GPT-4 API integration includes fallback to GPT-3.5 if GPT-4 unavailable (cost optimization)
- **NFR69:** API rate limiting handled gracefully with user-facing retry prompts (avoid silent failures)

**Apple Ecosystem Integration:**
- **NFR70:** StoreKit 2 integration supports subscription offer codes for promotions and partnerships
- **NFR71:** iCloud Key-Value Storage (future v1.1) syncs user preferences across devices within 5 minutes
- **NFR72:** iOS Share Sheet integration (future v1.1) supports exporting brain dump transcriptions to 10+ apps

**Third-Party Service Integration (Future v1.1):**
- **NFR73:** Google Drive API integration uploads files with OAuth 2.0 authentication (no password storage)
- **NFR74:** Dropbox API integration follows same security standards as Google Drive (OAuth 2.0)
- **NFR75:** Cloud export failures trigger local file retention with manual retry option

---

---

## Non-Functional Requirements

### Performance

**User Interface Responsiveness:**
- **NFR1:** App cold start completes within 2 seconds (90th percentile) on iPhone 12 or newer running iOS 16+
- **NFR2:** App cold start completes within 3 seconds (99th percentile) on iPhone 12 or newer running iOS 16+
- **NFR3:** Voice recording begins within 200 milliseconds of user tapping record button
- **NFR4:** Triage checkbox state transitions (⬜→◧, ◧→◼) complete within 100 milliseconds of tap
- **NFR5:** Haptic feedback triggers within 50 milliseconds of Triage state transition
- **NFR6:** Task list scrolling maintains 60 FPS on iPhone 12 or newer with up to 20 active tasks

**Timer Accuracy:**
- **NFR7:** Automatic time tracking accuracy remains within ±5 seconds of actual elapsed time for 95% of tracking sessions
- **NFR8:** Timer display updates every 1 second with ±100ms precision during ◧ task execution
- **NFR9:** Timer state persistence occurs every 60 seconds to Core Data with <50ms write latency

**AI Processing Performance:**
- **NFR10:** Whisper API transcription completes within 30 seconds for 5-minute audio recording (network dependent)
- **NFR11:** GPT-4 task extraction completes within 15 seconds for typical transcription (10-15 tasks)
- **NFR12:** Background audio upload queue processes within 5 minutes of internet connection restoration

**Battery Efficiency:**
- **NFR13:** Active app usage (foreground with timer running) consumes <5% device battery per hour
- **NFR14:** Background timer tracking (app in background with ◧ task) consumes <2% device battery per 8-hour workday
- **NFR15:** Voice recording consumes <3% device battery per 5-minute session

### Security

**Data Protection:**
- **NFR16:** All audio files stored locally are encrypted at rest using iOS Keychain encryption (AES-256)
- **NFR17:** Audio files are automatically deleted within 24 hours of successful transcription (default), with user-configurable retention (0-7 days)
- **NFR18:** Task data stored in Core Data is protected by iOS device encryption and passcode/biometric authentication
- **NFR19:** Network communication with Whisper/GPT-4 APIs uses TLS 1.3 encryption in transit
- **NFR20:** API keys and sensitive credentials stored in iOS Keychain, never in UserDefaults or plaintext

**Payment Security:**
- **NFR21:** All payment processing handled exclusively through Apple StoreKit 2 (no custom payment handling)
- **NFR22:** Subscription status validation occurs server-side (App Store receipt validation) to prevent client-side manipulation
- **NFR23:** Payment confirmation data never logged or stored locally

**Privacy Compliance:**
- **NFR24:** App complies with Apple App Store Privacy Guidelines (audio data usage disclosed in App Privacy section)
- **NFR25:** App complies with GDPR requirements for EU users (data deletion on request, clear consent for AI processing)
- **NFR26:** Microphone permission request includes clear rationale (NSMicrophoneUsageDescription in Info.plist)
- **NFR27:** No user data shared with third parties except AI processing APIs (Whisper, GPT-4) as disclosed in Privacy Policy

**Access Control:**
- **NFR28:** Subscription tier enforcement validated on every feature access attempt (client + server-side validation)
- **NFR29:** Premium feature access immediately revoked upon subscription cancellation (grace period: 0 days)
- **NFR30:** Credit pack purchases validated against Apple receipt before granting voice time

### Scalability

**User Growth Capacity:**
- **NFR31:** System architecture supports 10x user growth (10K → 100K users) with <10% performance degradation
- **NFR32:** Core Data local storage scales to 10,000+ tasks per user with <500ms query time
- **NFR33:** Background sync queue handles up to 50 pending voice recordings per user without data loss

**AI Cost Scalability:**
- **NFR34:** Whisper API costs remain <15% of monthly revenue at target 5% premium conversion rate
- **NFR35:** Time limit enforcement (Free: 5min, Basic: 10min, Pro: 15min) prevents runaway AI costs from power users
- **NFR36:** Credit rollover mechanism (2-month max) prevents unlimited credit accumulation abuse

**Infrastructure Scalability:**
- **NFR37:** Background URLSession upload handles concurrent audio uploads from 1,000+ users without throttling
- **NFR38:** StoreKit 2 transaction processing handles 100+ simultaneous subscription purchases without failure

### Reliability

**Data Integrity:**
- **NFR39:** Timer state persistence prevents data loss in 99.9% of app crashes or forced terminations
- **NFR40:** Core Data transaction handling ensures atomic writes (all-or-nothing) for task state changes
- **NFR41:** Audio file corruption rate <0.1% during recording or storage

**Crash Recovery:**
- **NFR42:** App detects incomplete timer sessions on reopen and prompts user for recovery in 100% of cases
- **NFR43:** Timer recovery prompt displays accurate elapsed time within ±10 seconds
- **NFR44:** User can accept or reject recovered timer data without data loss in either case

**Offline Reliability:**
- **NFR45:** Core task operations (create, edit, delete, Triage state changes) function 100% offline
- **NFR46:** Voice recording queue stores unlimited recordings locally (limited only by device storage) during extended offline periods
- **NFR47:** Background sync automatically retries failed uploads up to 3 times with exponential backoff (1min, 5min, 15min)

**Network Resilience:**
- **NFR48:** Whisper API failures trigger graceful error message with option to retry or save for later
- **NFR49:** GPT-4 API failures fall back to "review transcription manually" mode (transcription shown, no auto-categorization)
- **NFR50:** Network timeout for API calls set to 60 seconds (Whisper) and 30 seconds (GPT-4) with user-facing timeout message

**App Store Stability:**
- **NFR51:** Zero critical crashes (app termination) in TestFlight beta testing (50 users, 2 weeks)
- **NFR52:** Crash-free rate >99.5% in production (App Store Analytics metric)
- **NFR53:** StoreKit 2 purchase flow completion rate >95% (abandoned transactions <5%)

### Accessibility

**Visual Accessibility:**
- **NFR54:** App supports iOS Dynamic Type with 7 text size levels (XS to XXXL) without UI layout breaking
- **NFR55:** Triage checkbox states (⬜/◧/◼) remain distinguishable with minimum 4.5:1 contrast ratio (WCAG AA standard)
- **NFR56:** All interactive elements (buttons, checkboxes, swipe gestures) meet minimum 44x44pt touch target size
- **NFR57:** Dark Mode color schemes maintain minimum 3:1 contrast ratio for non-text elements

**Screen Reader Support:**
- **NFR58:** All UI elements have descriptive accessibility labels for VoiceOver users
- **NFR59:** Triage checkbox state changes announced via VoiceOver ("Task marked in progress", "Task completed")
- **NFR60:** Timer values announced via VoiceOver every 5 minutes during ◧ task execution
- **NFR61:** Voice recording status announced via VoiceOver ("Recording started", "1 minute remaining")

**Motor Accessibility:**
- **NFR62:** All gestures (tap, swipe, long-press) have alternative accessible actions via VoiceOver rotor
- **NFR63:** Haptic feedback can be disabled in iOS Settings (system-level control) without breaking functionality
- **NFR64:** Voice recording supports external switch control for users with motor impairments

**WCAG Compliance:**
- **NFR65:** App meets WCAG 2.1 Level AA standards for perceivable, operable, understandable, and robust content
- **NFR66:** Color is not used as the only visual means of conveying information (Triage states use shape + color)

### Integration

**AI API Integration:**
- **NFR67:** Whisper API integration supports API version changes with backward compatibility for 90 days
- **NFR68:** GPT-4 API integration includes fallback to GPT-3.5 if GPT-4 unavailable (cost optimization)
- **NFR69:** API rate limiting handled gracefully with user-facing retry prompts (avoid silent failures)

**Apple Ecosystem Integration:**
- **NFR70:** StoreKit 2 integration supports subscription offer codes for promotions and partnerships
- **NFR71:** iCloud Key-Value Storage (future v1.1) syncs user preferences across devices within 5 minutes
- **NFR72:** iOS Share Sheet integration (future v1.1) supports exporting brain dump transcriptions to 10+ apps

**Third-Party Service Integration (Future v1.1):**
- **NFR73:** Google Drive API integration uploads files with OAuth 2.0 authentication (no password storage)
- **NFR74:** Dropbox API integration follows same security standards as Google Drive (OAuth 2.0)
- **NFR75:** Cloud export failures trigger local file retention with manual retry option

---
