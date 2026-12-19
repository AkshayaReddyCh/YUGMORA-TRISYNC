# 01 — Product Requirements Document (PRD)

> **Status:** Draft Architecture Baseline  
> **Problem Statement:** Hidden in Plain Sight  
> **Product:** Yugmora  
> **Repository:** `AkshayaReddyCh/YUGMORA-TRISYNC`

---

## 1. Problem Statement

**Hidden in Plain Sight**

People stand somewhere ordinary and the app shows them what is hidden there: history, stories, memories, and life of that exact place. The content is tied to location, and the place feels different after using the app.

---

## 2. Problem Background

Everyday urban and rural spaces—markets, intersections, railway stations, old lanes, tea stalls, ghats, neighborhood parks, and unremarkable buildings—carry decades or centuries of history, oral traditions, craftsmanship, and personal memories. Most digital maps optimize for navigation, ratings, and commercial transactions rather than meaning and memory. Existing encyclopedic platforms cover only famous monuments and rarely capture hyper-local community narratives, living traditions, or everyday heritage.

As cities redevelop and generations pass, unrecorded oral histories and neighborhood memories vanish quietly. Even when documented facts exist, they are scattered across archives, blogs, and regional languages—disconnected from the exact physical spot where a person is standing.

---

## 3. Why the Problem Matters

- **Preservation of intangible heritage:** Local stories, crafts, songs, and memories disappear if they are not recorded and linked to places.
- **Sense of belonging:** Discovering the layered history of a neighborhood fosters civic pride, empathy, and stewardship.
- **Inclusive cultural discovery:** Travellers and residents alike discover authentic places, food, markets, and community life beyond top-10 tourist checklists.
- **Epistemic integrity:** Separating documented history from personal memories, community stories, and local legends prevents misinformation while honoring lived human experience.

---

## 4. Target Users & User Roles

Yugmora defines **three primary roles**. A single user account **may hold multiple roles simultaneously** (for example, a local historian who is both an Explorer and a Producer, or a community lead who is an Explorer, Producer, and Moderator).

| Role | Description | Key Capabilities |
| :--- | :--- | :--- |
| **1. Explorer / Consumer** | Visitors, commuters, students, and curious locals discovering places around them. | View nearby places on map, read/listen to stories by category, filter by layer (`history`, `memory`, `story`, `legend`, `living_culture`), switch languages, discover nearby food/markets/attractions. |
| **2. Producer / Contributor** | Residents, storytellers, elders, historians, students, and cultural practitioners. | Submit text or voice contributions tied to a location, attach photos/audio/sources, propose corrections, track review status of submissions, manage own drafts. |
| **3. Organizer / Administrator / Moderator** | Community stewards, heritage curators, event organizers, and platform admins. | Review and moderate community contributions, verify historical sources, assign content-type labels and trust status, manage featured trails/places, handle flags/reports, manage roles and permissions. |

---

## 5. User Personas

### Persona A — Ananya (Explorer / Consumer)
- **Profile:** 22-year-old university student exploring a new city by bus and on foot.
- **Goal:** Understand the story behind an ordinary street or market she passes daily, ideally through quick audio narration in her preferred language.
- **Pain point:** Map apps only show star ratings and opening hours; Wikipedia only covers major forts and museums.

### Persona B — Ramesh (Producer / Contributor)
- **Profile:** 58-year-old retired teacher and longtime neighborhood resident.
- **Goal:** Record oral memories and family stories about old cinemas, bakeries, and festivals before they are forgotten.
- **Pain point:** Typing long essays on a phone is tiring; prefers speaking in his native language.

### Persona C — Meera (Organizer / Administrator / Moderator)
- **Profile:** 34-year-old local heritage volunteer organizing walking tours.
- **Goal:** Curate reliable, place-tied narratives where documented facts cite sources and legends/memories are clearly labeled.
- **Pain point:** Social media mixes rumor with fact, making moderation and attribution time-consuming.

---

## 6. User Needs

- **Hyper-local relevance:** Discover stories anchored to the user's current or selected coordinates.
- **Clear truth labeling:** Immediately distinguish documented history, personal memory, community story, and local legend.
- **Multilingual & voice-first access:** Listen to stories via audio narration and contribute via voice in regional languages (powered by Gnani AI, subject to API verification).
- **Rich local context:** Pair cultural narratives with nearby attractions, food, markets, and everyday experiences.
- **Low-friction contribution:** Submit stories easily from mobile without needing academic writing skills.
- **Trustworthy moderation:** Ensure contributions are reviewed, sourced when factual, and safe for the public.

---

## 7. Product Vision

> Make every ordinary street corner, market, and landmark come alive with trustworthy, multilingual, community-powered stories—so the place you stand in never feels ordinary again.

---

## 8. Core Features

1. **Location-Aware Cultural Map & Feed:** Interactive Google Maps view showing nearby curated places and story pins using device location (`Geolocator`).
2. **Layered Content Classification:** Every story carries an explicit content type:
   - `documented_history` (backed by verifiable sources)
   - `personal_memory` (first-hand lived experience)
   - `community_story` (shared neighborhood narrative)
   - `local_legend` (folklore / oral tradition, never presented as established fact)
   - `living_culture` (ongoing traditions, crafts, markets, festivals, food)
3. **Sources & Evidence Attribution:** Attach references (including Wikimedia/MediaWiki links, archival citations, books, or oral source notes) to stories.
4. **Community Contributions Pipeline:** Authenticated users submit text/audio stories, media, and source links tied to a location; submissions enter a moderation workflow before public release.
5. **Multilingual Reading & Translation:** UI localization via Flutter ARB/`gen-l10n`, plus server-side story translations stored per language.
6. **Voice Input & Audio Narration:** Speech-to-text transcription and text-to-speech narration (intended via Gnani AI Prisma and Timbre, subject to API verification) with client playback via `just_audio`.
7. **Grounded AI Summarization & Narrative Assistance:** Server-side summarization and grounded narrative generation (intended via Gnani AI Evon, subject to API verification) that preserves epistemic labels and cites attached sources.
8. **Local Discovery:** Nearby food, markets, attractions, and everyday experiences fetched server-side via Google Places API (New).
9. **Trust & Moderation Console:** Review queue, source verification status, content-type confirmation, flagging, and audit history for moderators/admins.

---

## 9. Functional Requirements

| ID | Requirement | Role(s) | Priority |
| :--- | :--- | :--- | :--- |
| FR-01 | Users can view a map centered on their current location (or manually chosen area) showing nearby places with stories. | Explorer | MVP |
| FR-02 | Users can open a place detail view displaying place metadata, categorized stories, sources, media, and nearby discovery items. | Explorer | MVP |
| FR-03 | Every story MUST display a clear, non-ambiguous label distinguishing documented history, personal memory, community story, local legend, or living culture. | All | MVP |
| FR-04 | Users can filter stories by content category and language. | Explorer | MVP |
| FR-05 | Users can play audio narration for a story using `just_audio`. | Explorer | MVP |
| FR-06 | Authenticated users can sign in/out using Serverpod Auth (Email OTP already wired in `yugmora_server`). | All | MVP |
| FR-07 | Contributors can submit a new story or memory linked to a place (or new coordinates) with optional media and source references. | Producer | MVP |
| FR-08 | Contributors can dictate a draft contribution using voice (speech-to-text via server-side Gnani AI Prisma, pending API validation). | Producer | MVP / Post-validation |
| FR-09 | Moderators can approve, reject, request edits, reclassify content type, and mark verification status on contributions. | Moderator / Admin | MVP |
| FR-10 | Users can report/flag inaccurate, mislabeled, or inappropriate content. | Explorer, Producer | MVP |
| FR-11 | Server fetches nearby attractions, food, markets, and experiences via Google Places API (New) and caches/returns sanitized results. | Explorer | MVP |
| FR-12 | Server enriches eligible historical places with reference metadata from Wikimedia/MediaWiki APIs with clear attribution. | System / Moderator | MVP |
| FR-13 | Server generates grounded summaries/narratives without inventing facts or conflating legends with history (via Gnani AI Evon, pending API validation). | System / Explorer | MVP / Post-validation |
| FR-14 | One user account can hold multiple roles (e.g., `explorer`, `producer`, `moderator`, `admin`). | All | MVP |
| FR-15 | App supports localized UI strings via Flutter ARB files and `gen-l10n`. | All | MVP |

---

## 10. Non-Functional Requirements

- **Security & Secret Hygiene:** Privileged API keys (Gnani AI, Google Places API (New), database credentials) MUST live exclusively on the Serverpod backend / Serverpod Cloud secrets, never in the Flutter app.
- **Epistemic Integrity:** Unverified memories or legends MUST never be presented as established historical fact in UI copy or AI-generated summaries.
- **Performance:** Nearby place queries should respond promptly using PostgreSQL indexing on coordinates/radius and appropriate caching of external API responses.
- **Reliability & Graceful Degradation:** If Gnani AI, Google Places, or Wikimedia is unavailable or unconfigured, core browsing of stored PostgreSQL stories continues to work cleanly with clear error states.
- **Privacy & Permissions:** Location permission (`Geolocator`) is requested with clear rationale; users can browse by manual map pan/search if permission is denied.
- **Maintainability:** Modular monolith backend in Serverpod with strict generated client/server contracts (`yugmora_client`).
- **Observability:** Structured server logs via Serverpod; crash reporting via Firebase Crashlytics if configured.
- **Accessibility:** Readable typography, semantic labels, and audio narration support for diverse literacy and accessibility needs.

---

## 11. User Journeys

### Journey 1 — Discovering a Hidden Story While Walking (Explorer)
1. Ananya opens Yugmora and grants location permission.
2. Map centers on her neighborhood and shows nearby place pins.
3. She taps an ordinary intersection pin and sees layered tabs: **Documented History**, **Memories**, **Legends**, and **Living Culture**.
4. She taps Play to hear a concise audio narration in her preferred language.
5. She opens **Nearby** to discover a traditional tea stall and market two streets away.

### Journey 2 — Sharing a Neighborhood Memory (Producer)
1. Ramesh signs in with Email OTP.
2. He taps **Contribute**, pins the location of an old cinema hall, and records or types his memory.
3. He selects the category **Personal Memory**, optionally attaches a photo, and submits.
4. The submission enters `pending_review` status until a moderator approves it.

### Journey 3 — Curating & Verifying a Contribution (Moderator)
1. Meera opens the moderation queue.
2. She reviews Ramesh's submission, checks that it is properly tagged as `personal_memory` (not `documented_history`), and confirms community guidelines are met.
3. She approves the contribution; it becomes visible to explorers at that location.

---

## 12. MVP Scope (Hackathon)

- Interactive map with nearby places and story pins (Google Maps + Geolocator).
- Place detail screen with distinct content-type badges and source citations.
- Story browsing, category filtering, and audio playback (`just_audio`).
- Email OTP authentication via existing Serverpod Auth setup.
- Multi-role user model (`explorer`, `producer`, `moderator`, `admin`).
- Community contribution submission + basic moderation approval flow.
- Google Places API (New) server-side nearby discovery integration.
- Wikimedia/MediaWiki reference enrichment.
- Gnani AI integration endpoints (Evon, Prisma, Timbre) **behind server-side service interfaces**, pending API credential and endpoint validation.
- Flutter ARB/`gen-l10n` localization scaffold (English + initial regional language).
- Deployment targeting Serverpod Cloud.

---

## 13. Future Scope

- Curated thematic walking trails and guided audio tours.
- Offline story packs for low-connectivity areas.
- Community upvoting, trusted-contributor badges, and collaborative editing.
- Rich multimedia timelines (before/after historic photographs).
- Push notifications when entering areas with unvisited featured stories.
- Expanded regional language coverage and dialect-sensitive narration.
- Event listings for festivals, heritage walks, and workshops.

---

## 14. Success Metrics

- **Discovery engagement:** Percentage of sessions where a user opens at least one place story.
- **Audio completion rate:** Percentage of started narrations played past 75%.
- **Epistemic clarity:** 100% of published stories carry an explicit content-type classification; 100% of `documented_history` stories carry at least one linked source.
- **Contribution velocity:** Number of community submissions reviewed and approved within target moderation SLA.
- **Local discovery conversion:** Number of nearby food/market/attraction taps from place detail pages.

---

## 15. Relevant Sustainable Development Goals (SDGs)

- **SDG 11 — Sustainable Cities and Communities** (especially Target 11.4: strengthen efforts to protect and safeguard the world's cultural and natural heritage).
- **SDG 4 — Quality Education** (Target 4.7: appreciation of cultural diversity and culture's contribution to sustainable development).
- **SDG 8 — Decent Work and Economic Growth** (Target 8.9: promote sustainable tourism that promotes local culture and products).
- **SDG 10 — Reduced Inequalities** (amplifying underrepresented neighborhood voices and regional languages).
