# 📐 Measurement Adventure LMS — Architecture & User Stories

---

## 🏗️ System Architecture Overview

The **Measurement Adventure** app is a bilingual (English/Spanish) gamified Learning Management System (LMS) designed to teach children (ages 3–11) measurement concepts through interactive gameplay. The architecture below imagines a full-stack system with a cloud backend supporting the existing Flutter frontend.

> **Architecture Diagram:** See `architecture_diagram.png` in the project artifacts.

---

## 🧱 Three-Tier Architecture

### 1. Presentation Layer — Flutter Mobile App

The Flutter app is the primary client. It handles all UI rendering, animations, audio, and user interactions.

| Screen | Responsibilities |
|---|---|
| **Home Screen** | Language selection (🇺🇸/🇪🇸), age group picker (`earlyLearners`, `foundationLearners`, `advancedLearners`), measurement system toggle (Metric/Imperial), navigation to game modes |
| **Pathway Screen** | Visual level map with world themes (Playground, School, Market, Science Lab), mascot animation, level unlocking logic, world-based color theming |
| **Game Screen** | Core gameplay — supports **Learn**, **Practice**, **Quiz**, **Matching**, **Slicing**, and **Lab** modes. Includes TTS, confetti, score tracking, drag-and-drop, interactive tape measure, pizza slicing, and step-by-step explanations |
| **Settings Screen** | Language toggle, sound/music preferences, difficulty settings |

**Key Frontend Technologies:**
- `flutter_animate` — Micro-animations and transitions
- `audioplayers` — Sound effects and background music
- `flutter_tts` — Text-to-speech (with web/stub conditional imports)
- `confetti` — Celebration effects on correct answers
- `google_fonts` — Typography
- `shimmer` — Loading states
- `lottie` — Rich animations
- `animated_text_kit` — Animated text effects

---

### 2. Backend Layer — REST API / Cloud Functions

An imagined backend built with **Node.js + Express** (or **Supabase Edge Functions**) providing the following microservices:

| Service | Description | Key Endpoints |
|---|---|---|
| **API Gateway** | Central entry point; handles authentication (JWT), rate limiting, request routing | `POST /auth/login`, `POST /auth/register`, `GET /health` |
| **User Service** | Manages user profiles, preferences, age group, language, measurement system | `GET /users/:id`, `PUT /users/:id/preferences`, `POST /users` |
| **Progress Service** | Tracks level completion, scores, streaks, time spent per level | `GET /progress/:userId`, `POST /progress/complete-level`, `GET /progress/streak` |
| **Content Service** | Serves level data, measurement units, translations, fun facts | `GET /levels?ageGroup=&system=`, `GET /units`, `GET /translations/:lang` |
| **Analytics Service** | Collects learning metrics, quiz accuracy, time-on-task, drop-off points | `POST /analytics/event`, `GET /analytics/dashboard/:userId` |
| **Gamification Service** | Awards badges, manages XP, leaderboards, achievements | `GET /badges/:userId`, `POST /rewards/claim`, `GET /leaderboard` |
| **TTS / Media Service** | Generates and caches TTS audio, serves static media assets | `POST /tts/generate`, `GET /media/sounds/:filename` |
| **Notification Service** | Sends push notifications for streaks, new content, reminders | `POST /notifications/send`, `PUT /notifications/preferences` |

---

### 3. Data Layer — Database & Storage

| Store | Technology | Data |
|---|---|---|
| **Primary DB** | PostgreSQL (via Supabase) | Users, Progress, Scores, Levels, Badges |
| **Cache** | Redis | Translations, Session data, Leaderboard rankings |
| **Object Storage** | Cloud Storage (S3/Supabase Storage) | Audio files (`correct.mp3`, `wrong.mp3`, `background_music.mp3`), images, Lottie animations |
| **Analytics** | Firebase Analytics | Usage metrics, funnel analysis, A/B test results |

---

### Data Model (ERD Summary)

```
┌─────────────┐     ┌──────────────────┐     ┌────────────────┐
│   users      │────►│  user_progress   │────►│    levels      │
├─────────────┤     ├──────────────────┤     ├────────────────┤
│ id (PK)      │     │ id (PK)          │     │ id (PK)        │
│ email         │     │ user_id (FK)     │     │ age_group      │
│ display_name  │     │ level_id (FK)    │     │ topic          │
│ age_group     │     │ score            │     │ title_key      │
│ language      │     │ stars_earned     │     │ game_mode      │
│ meas_system   │     │ time_spent_sec   │     │ difficulty     │
│ created_at    │     │ completed_at     │     │ systems[]      │
└─────────────┘     └──────────────────┘     │ allowed_units[]│
       │                                       └────────────────┘
       │             ┌──────────────────┐
       └────────────►│  user_badges     │
                     ├──────────────────┤
                     │ id (PK)          │
                     │ user_id (FK)     │
                     │ badge_type       │
                     │ earned_at        │
                     └──────────────────┘
```

---

## 📖 User Stories

The following user stories are organized by **Epic** and mapped to the app's existing features + imagined backend capabilities.

---

### Epic 1: Onboarding & Profile Setup

| ID | Story | Acceptance Criteria | Priority |
|---|---|---|---|
| **US-1.1** | As a **parent**, I want to create an account for my child so that their progress is saved across devices. | ✅ Email/password or social login<br>✅ Profile created with display name<br>✅ Data persisted to User Service | P0 |
| **US-1.2** | As a **parent**, I want to select my child's age group (3–5, 6–8, 9–11) so that content is age-appropriate. | ✅ Age group picker on home screen<br>✅ Maps to `AgeGroup` enum (`earlyLearners`, `foundationLearners`, `advancedLearners`)<br>✅ Level content filters by age group | P0 |
| **US-1.3** | As a **learner**, I want to choose my preferred language (English/Spanish) so that all instructions and content appear in my language. | ✅ Language toggle on Home & Settings screens<br>✅ `AppLocalizations` provides all bilingual text<br>✅ `TranslationService` caches translations<br>✅ TTS speaks in selected language | P0 |
| **US-1.4** | As a **parent**, I want to select the measurement system (Metric/Imperial) so that my child learns units relevant to their region. | ✅ System toggle (`MeasurementSystem.metric` / `.imperial`)<br>✅ Levels filter by system (or show `universal`)<br>✅ Units data filters accordingly | P0 |

---

### Epic 2: Learning Pathway & Level Progression

| ID | Story | Acceptance Criteria | Priority |
|---|---|---|---|
| **US-2.1** | As a **learner**, I want to see a visual map of all levels so that I understand my learning journey. | ✅ `PathwayScreen` shows a scrollable level map<br>✅ Levels grouped by world themes (Playground 🧸, School 🎒, Market 🛒, Science Lab 🧪)<br>✅ Animated mascot shows current position | P0 |
| **US-2.2** | As a **learner**, I want levels to unlock sequentially so that I build knowledge progressively. | ✅ Only the next level is tappable<br>✅ Completed levels show ✅ state<br>✅ Locked levels are greyed out<br>✅ Progress Service tracks completion | P0 |
| **US-2.3** | As a **learner**, I want each level to have a Learn → Practice → Quiz flow so that I master concepts before being tested. | ✅ `GameScreen` supports all three modes<br>✅ Learn mode shows expandable unit cards, fun facts, comparison tools<br>✅ Practice mode has step-by-step explanations<br>✅ Quiz mode has multiple-choice with hints | P1 |
| **US-2.4** | As a **learner**, I want to see which "world" I'm in (Playground, School, etc.) so that the game feels like an adventure. | ✅ World titles from `TranslationService` (`w_playground`, `w_school`, `w_market`, `w_lab`)<br>✅ World-specific color themes<br>✅ Background decorations change per world | P1 |
| **US-2.5** | As a **learner**, I want to replay completed levels to improve my score. | ✅ Completed levels remain tappable<br>✅ New score replaces old only if higher<br>✅ Progress Service updates accordingly | P2 |

---

### Epic 3: Game Modes & Interactive Learning

| ID | Story | Acceptance Criteria | Priority |
|---|---|---|---|
| **US-3.1** | As a **learner (ages 3–5)**, I want to play the **Matching Game** so that I learn basic concepts like "Big vs Small" and "Heavy vs Light". | ✅ Drag-and-drop cards onto matching objects<br>✅ Visual feedback (green ✓ / red ✗)<br>✅ Audio feedback (`correct.mp3` / `wrong.mp3`)<br>✅ Score increments on correct match | P0 |
| **US-3.2** | As a **learner (ages 6–8)**, I want to use the **Lab Mode** with an interactive ruler/tape measure so that I can practice measuring objects. | ✅ `_buildInteractiveTapeArea` renders draggable tape<br>✅ Measurements snap to unit increments<br>✅ Visual comparison tool shows relative sizes<br>✅ TTS reads measurement values aloud | P0 |
| **US-3.3** | As a **learner**, I want to play the **Pizza Slicing Game** so that I learn fractions and measurements in a fun way. | ✅ `_buildSlicingGame` renders pizza with toppings<br>✅ Slice targets announced via TTS<br>✅ Correct slice triggers confetti 🎉<br>✅ Score based on accuracy | P1 |
| **US-3.4** | As a **learner**, I want **Practice Mode** to show step-by-step conversion explanations so that I understand how units relate. | ✅ Input field for value entry<br>✅ Unit-to-unit conversion with `MeasurementData.convert()`<br>✅ `_buildStepByStepExplanation` breaks down the math<br>✅ Visual comparison bar shows relative sizes | P0 |
| **US-3.5** | As a **learner**, I want **Quiz Mode** with multiple-choice questions and hints so that I can test my knowledge. | ✅ Questions generated from `_generateNewRound()`<br>✅ 4 answer options with shimmer loading<br>✅ Hint button available<br>✅ Detailed explanation shown after answering<br>✅ Score and level displayed in header | P0 |
| **US-3.6** | As a **learner**, I want to tap on any measurement unit to hear it spoken aloud so that I learn pronunciation. | ✅ `_speakUnit()` triggers TTS<br>✅ Works in both English and Spanish<br>✅ Web platform uses `tts_helper_web.dart`<br>✅ Native platforms use `flutter_tts` | P1 |

---

### Epic 4: Measurement Content & Curriculum

| ID | Story | Acceptance Criteria | Priority |
|---|---|---|---|
| **US-4.1** | As a **curriculum designer**, I want measurement units organized by type (Length, Weight, Volume, Temperature, Speed, Area) so that content is structured logically. | ✅ `Topic` enum covers all categories<br>✅ `MeasurementData.units` contains all units with bilingual names, symbols, emojis, descriptions<br>✅ Content Service can add new units via API | P0 |
| **US-4.2** | As a **curriculum designer**, I want levels tagged by age group, topic, and measurement system so that I can create targeted learning paths. | ✅ `Level` class has `ageGroup`, `topic`, `systems[]`<br>✅ `LevelData.getLevels()` filters by age + system<br>✅ Backend mirrors this filtering | P0 |
| **US-4.3** | As a **learner**, I want fun facts about measurements so that learning feels engaging. | ✅ `_getFunFacts()` returns age-appropriate facts<br>✅ Facts displayed in colorful cards<br>✅ Facts are bilingual | P2 |
| **US-4.4** | As a **content manager**, I want to add new levels and units via a backend admin API so that the app content can grow without app updates. | ✅ Content Service exposes `POST /levels`, `POST /units`<br>✅ Translation keys manageable via API<br>✅ App fetches latest content on launch | P1 |

---

### Epic 5: Progress Tracking & Analytics

| ID | Story | Acceptance Criteria | Priority |
|---|---|---|---|
| **US-5.1** | As a **parent**, I want to see my child's learning progress (levels completed, scores) so that I can track their education. | ✅ Progress Service provides `GET /progress/:userId`<br>✅ Dashboard shows completed levels, scores, time spent<br>✅ Data visualized as charts/graphs | P0 |
| **US-5.2** | As a **learner**, I want to see my current score and level during gameplay so that I stay motivated. | ✅ `_buildGameHeader` shows score badge and level badge<br>✅ Score updates in real-time on correct answers<br>✅ Level indicator shows current difficulty | P0 |
| **US-5.3** | As a **parent**, I want to know how much time my child spends per topic so that I understand their learning patterns. | ✅ Analytics Service tracks `time_on_task` per topic<br>✅ Breakdowns by Length vs Weight vs Volume, etc.<br>✅ Weekly/monthly summaries available | P1 |
| **US-5.4** | As a **teacher**, I want to see class-wide analytics so that I can identify common struggles. | ✅ Analytics dashboard aggregates across students<br>✅ Highlights topics with lowest accuracy<br>✅ Exportable reports | P2 |

---

### Epic 6: Gamification & Motivation

| ID | Story | Acceptance Criteria | Priority |
|---|---|---|---|
| **US-6.1** | As a **learner**, I want to earn stars (1–3) per level so that I'm motivated to improve. | ✅ Stars based on accuracy percentage<br>✅ `_showLevelCompleteDialog` displays earned stars<br>✅ Stars stored in Progress Service | P0 |
| **US-6.2** | As a **learner**, I want confetti celebrations when I answer correctly so that learning feels rewarding. | ✅ `ConfettiController` triggers on correct answers<br>✅ Confetti widget renders rainbow particles<br>✅ Combined with correct answer sound | P0 |
| **US-6.3** | As a **learner**, I want to earn badges for milestones (first level, 10 levels, all stars) so that I collect achievements. | ✅ Gamification Service awards badges<br>✅ Badges displayed on profile<br>✅ Push notification on new badge earned | P1 |
| **US-6.4** | As a **learner**, I want a streak counter for consecutive days of play so that I build a learning habit. | ✅ Progress Service calculates streaks<br>✅ Streak displayed on Home Screen<br>✅ Streak-based rewards (bonus XP) | P1 |
| **US-6.5** | As a **learner**, I want to see a leaderboard so that I can compare my progress with friends. | ✅ Gamification Service provides `GET /leaderboard`<br>✅ Rankings by score, levels, or streaks<br>✅ Privacy controls for child safety | P2 |

---

### Epic 7: Accessibility & Localization

| ID | Story | Acceptance Criteria | Priority |
|---|---|---|---|
| **US-7.1** | As a **learner**, I want Text-to-Speech for all instructions so that I can learn even if I can't read well. | ✅ `_speak()` method with language parameter<br>✅ `_speakInstruction()` reads level instructions<br>✅ Per-unit speech via `_speakUnit()`<br>✅ Web and native TTS implementations | P0 |
| **US-7.2** | As a **learner**, I want the entire app in my language (EN/ES) so that there are no language barriers. | ✅ `AppLocalizations` provides all UI strings<br>✅ `TranslationService` handles dynamic content<br>✅ Level titles, instructions, and learn content all bilingual<br>✅ `Locale` persisted in user preferences | P0 |
| **US-7.3** | As a **product owner**, I want to add more languages in the future without major code changes. | ✅ Translation architecture (`TranslationService.register()`) supports arbitrary languages<br>✅ Content Service can serve translations via API<br>✅ `supportedLocales` easily extendable | P2 |

---

### Epic 8: Settings & Parental Controls

| ID | Story | Acceptance Criteria | Priority |
|---|---|---|---|
| **US-8.1** | As a **parent**, I want to control sound effects and music so that the app isn't disruptive. | ✅ Settings Screen has sound/music toggles<br>✅ `AudioPlayer` respects settings<br>✅ Preferences persisted via User Service | P1 |
| **US-8.2** | As a **parent**, I want to set a daily time limit so that my child doesn't play too long. | ✅ Timer tracked by Analytics Service<br>✅ Gentle notification when limit approached<br>✅ App enters "rest mode" when limit hit | P2 |
| **US-8.3** | As a **parent**, I want a PIN-protected settings area so that my child can't change important settings. | ✅ 4-digit PIN to access Settings<br>✅ PIN stored securely (hashed)<br>✅ Lockout after failed attempts | P2 |

---

### Epic 9: Offline & Performance

| ID | Story | Acceptance Criteria | Priority |
|---|---|---|---|
| **US-9.1** | As a **learner**, I want to play offline so that I can learn without internet. | ✅ Level data cached locally (currently hardcoded in `LevelData`)<br>✅ Measurement units available offline (`MeasurementData`)<br>✅ Progress synced when back online | P1 |
| **US-9.2** | As a **learner**, I want the app to load quickly with smooth animations so that I don't get bored waiting. | ✅ Shimmer loading states during data fetch<br>✅ `flutter_animate` for smooth transitions<br>✅ Assets preloaded on app start<br>✅ Background music loads asynchronously | P0 |

---

## 🔗 API Contract Summary

```
BASE_URL: https://api.measurement-adventure.com/v1

Authentication:
  POST   /auth/register          → Create account
  POST   /auth/login             → Get JWT token
  POST   /auth/refresh           → Refresh token

Users:
  GET    /users/:id              → Get user profile
  PUT    /users/:id              → Update profile
  PUT    /users/:id/preferences  → Update language/system/age

Content:
  GET    /levels                 → List levels (filter: ageGroup, system)
  GET    /levels/:id             → Get level details
  GET    /units                  → List measurement units
  GET    /translations/:lang     → Get all translations for language

Progress:
  GET    /progress/:userId       → Get all progress
  POST   /progress/complete      → Record level completion
  GET    /progress/streak/:userId → Get streak info

Gamification:
  GET    /badges/:userId         → Get earned badges
  GET    /leaderboard            → Get rankings
  POST   /rewards/claim          → Claim a reward

Analytics:
  POST   /analytics/event        → Log an event
  GET    /analytics/report/:userId → Get learning report

Media:
  POST   /tts/generate           → Generate TTS audio
  GET    /media/:type/:filename  → Get media asset

Notifications:
  POST   /notifications/send     → Send push notification
  PUT    /notifications/prefs    → Update notification preferences
```

---

## 📊 Tech Stack Summary

| Layer | Technology |
|---|---|
| **Frontend** | Flutter 3.x, Dart |
| **Backend** | Node.js + Express / Supabase Edge Functions |
| **Database** | PostgreSQL (Supabase) |
| **Cache** | Redis |
| **Storage** | Supabase Storage / AWS S3 |
| **Auth** | Supabase Auth (JWT) |
| **Analytics** | Firebase Analytics |
| **Push Notifications** | Firebase Cloud Messaging |
| **CI/CD** | GitHub Actions |
| **Hosting** | Supabase / Vercel (API), App Store / Play Store (mobile) |

---

## 🎯 Story Point Estimates

| Epic | Stories | Total Story Points (est.) |
|---|---|---|
| 1. Onboarding & Profile | 4 | 13 |
| 2. Learning Pathway | 5 | 21 |
| 3. Game Modes | 6 | 34 |
| 4. Measurement Content | 4 | 13 |
| 5. Progress & Analytics | 4 | 21 |
| 6. Gamification | 5 | 21 |
| 7. Accessibility & L10n | 3 | 13 |
| 8. Settings & Parental | 3 | 8 |
| 9. Offline & Performance | 2 | 8 |
| **Total** | **36** | **~152** |

---

*Generated from codebase analysis of the Measurement Adventure Flutter project on 2026-02-15.*
