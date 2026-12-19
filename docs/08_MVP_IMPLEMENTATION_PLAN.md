# 08 — MVP Implementation Plan

> **Goal:** Deliver a working, end-to-end hackathon MVP of **Yugmora — Hidden in Plain Sight** aligned with `01_PRODUCT_REQUIREMENTS.md` through `07_DEVELOPMENT_WORKFLOW.md`.  
> **Rule:** Build incrementally as a Serverpod modular monolith; keep `main` working and never hardcode secrets in Flutter.

---

## 1. Current Baseline (Done)

- [x] Serverpod App Studio workspace scaffolded (`yugmora_client`, `yugmora_server`, `yugmora_flutter`).
- [x] Local development configured for Docker PostgreSQL 16 (`database.dataPath` removed in `config/development.yaml`).
- [x] Serverpod Auth (`EmailIdpEndpoint`, `JwtRefreshEndpoint`) and Cloud Storage (`ServerpodCloudProvider`) already wired in `yugmora_server/lib/server.dart`.
- [x] CI/CD workflow templates in `.github/workflows/{analyze,format,tests,deploy}.yml`.
- [x] Architecture baseline documented in `docs/01`–`08`.

---

## 2. Phase 1 — Schema, Models & Auth Foundation

- [ ] Add `.spy.yaml` table models in `yugmora_server` for all core entities from `04_DATABASE_DESIGN.md`:
  - `users`, `places`, `stories`, `story_sources`, `story_translations`, `media_assets`, `contributions`, `corroborations`, `moderation_records`, `saved_stories`.
- [ ] Run `serverpod generate` and create/apply the initial PostgreSQL migration.
- [ ] Implement `UserProfileEndpoint` (Module 1) with multi-role helpers (`explorer`, `producer`, `moderator`, `admin`).
- [ ] Seed a small curated demo dataset of places and stories spanning all five content types (`documented_history`, `personal_memory`, `community_story`, `local_legend`, `living_culture`) with real citations.

*Maps to:* FR-03, FR-06, FR-14.

---

## 3. Phase 2 — Places, Stories, Sources & Flutter Shell

- [ ] Add planned packages to `yugmora_flutter/pubspec.yaml`: `flutter_riverpod`, `go_router`, `google_maps_flutter`, `geolocator`, `just_audio`, and Flutter localization (`gen-l10n` + ARB files).
- [ ] Implement `PlaceEndpoint` (Module 2) and `StoryEndpoint` (Modules 3 & 4) including bounding-box nearby query, story detail with sources, `saved_stories`, and `corroborations`.
- [ ] Build core Flutter screens:
  - Interactive map view with nearby place pins (with manual fallback if location permission is denied).
  - Place detail view with distinct visual badges for `documented_history`, `personal_memory`, `community_story`, `local_legend`, and `living_culture`.
  - Story reader with source citations, save/bookmark toggle, and corroboration control.
  - Auth sign-in flow using the existing `SignInScreen` / `EmailIdpEndpoint`.

*Maps to:* FR-01, FR-02, FR-03, FR-04, FR-06, FR-15.

---

## 4. Phase 3 — Local Discovery & Reference Enrichment

- [ ] Implement server-side `DiscoveryEndpoint` (Module 10):
  - Google Places API (New) adapter using server-side secret for nearby food, markets, attractions, and experiences.
  - Wikimedia/MediaWiki API adapter with proper `User-Agent` and license attribution.
- [ ] Wire the **Nearby** tab in Flutter place detail view with graceful error states if an external API is unavailable or unconfigured.

*Maps to:* FR-11, FR-12.

---

## 5. Phase 4 — Community Contributions, Media & Moderation

- [ ] Implement `MediaEndpoint` (Module 11) wrapping existing `ServerpodCloudProvider` (`private` for pending uploads, `public` for published assets).
- [ ] Implement `ContributionEndpoint` (Module 5): create/edit drafts, attach media/sources, submit for review.
- [ ] Implement `ModerationEndpoint` (Module 6): pending review queue, approve/reject/request-changes, reclassify `contentType`, verify sources, flag stories, append immutable `moderation_records`.
- [ ] Build Flutter **Contribute** screen and lightweight **Moderation Queue** screen (visible only to `moderator`/`admin` roles).

*Maps to:* FR-07, FR-09, FR-10.

---

## 6. Phase 5 — Gnani AI Integration (Post-Validation)

- [ ] **First complete the validation checklist in `06_AI_INTEGRATION.md`** (verify official Gnani AI endpoints, models, auth headers, audio formats, and credentials).
- [ ] Implement server-side Gnani AI adapters for:
  - **Evon** (`AiNarrativeEndpoint` — Module 9): grounded story summarization preserving epistemic labels.
  - **Prisma** (`SpeechNarrationEndpoint` — Module 8): voice contribution speech-to-text into `contributions.transcriptRaw`.
  - **Timbre** (`SpeechNarrationEndpoint` — Module 8): story narration text-to-speech cached in `public` cloud storage.
  - `TranslationEndpoint` (Module 7): store localized story translations in `story_translations`.
- [ ] Connect `just_audio` playback in Flutter story detail view and language switcher.

*Maps to:* FR-05, FR-08, FR-13, FR-15.

---

## 7. Phase 6 — Polish, Verification & Serverpod Cloud Launch

- [ ] Run `dart analyze`, `dart format`, `dart test` (`yugmora_server`), and `flutter test` (`yugmora_flutter`).
- [ ] Verify no secrets exist in Git or Flutter assets.
- [ ] Verify graceful degradation when external APIs fail or are disabled.
- [ ] Optional: configure Firebase Crashlytics if desired for crash reporting.
- [ ] Configure `scloud.yaml`, `SERVERPOD_CLOUD_TOKEN`, and server-side secrets, then deploy to Serverpod Cloud via `.github/workflows/deploy.yml` (`deploy` branch).
- [ ] Rehearse the 3-role hackathon demo: Explorer (discover + listen + nearby) → Producer (submit memory) → Moderator (verify & approve).

---

## 8. Key Risks & Mitigations

| Risk | Mitigation |
| :--- | :--- |
| Gnani AI API contract/credentials delayed | Build behind clean server-side interfaces (`06_AI_INTEGRATION.md`); seed demo narration audio/summaries so core UX remains demoable. |
| Google Places API quota/cost | Fetch server-side only; add short-lived caching (`places_discovery_cache`) if needed. |
| Windows local PG permission issues | Already mitigated by switching `config/development.yaml` to Docker PostgreSQL 16. |
| Epistemic confusion (legend shown as fact) | Enforce mandatory `contentType` badges in UI and source checks in `ModerationEndpoint`. |
| Scope creep during hackathon | Keep modular monolith; exclude Node/Python services, microservices, Sarvam, Gemini, Mappls, Supabase/Firebase DB, Vercel/Render. |
