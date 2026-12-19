# 02 — System Architecture

> **Architecture Style:** Modular Monolith (Flutter + Serverpod + PostgreSQL)  
> **Deployment Target:** Serverpod Cloud  
> **Status:** Existing scaffold verified; domain modules planned.

---

## 1. Existing Implementation vs. Planned Architecture

To avoid ambiguity, this document explicitly separates what **currently exists** in the repository from what is **planned**.

| Component | Current Status in Repository | Notes |
| :--- | :--- | :--- |
| Dart Pub Workspace | **Implemented** | Root `pubspec.yaml` links `yugmora_client`, `yugmora_server`, `yugmora_flutter`. |
| Flutter App Shell | **Implemented (Starter)** | `yugmora_flutter/lib/main.dart`, `client.dart`, `driver.dart`, `screens/greetings_screen.dart`, `screens/sign_in_screen.dart`. Currently uses `GreetingEndpoint` demo. |
| Serverpod Server & Web Routes | **Implemented (Starter)** | `yugmora_server/lib/server.dart` configures auth, static routes, `AppConfigRoute`, `FlutterRoute`, and cloud storage. |
| Auth Endpoints | **Implemented (Starter)** | `EmailIdpEndpoint` (`EmailOtpIdpBaseEndpoint`), `JwtRefreshEndpoint` (`RefreshJwtTokensEndpoint`), `ServerpodCloudEmailIdpConfig`, `JwtConfigFromPasswords`. |
| Cloud Storage | **Implemented (Starter)** | `ServerpodCloudProvider.private` and `.public` with `DatabaseCloudStorage` fallback configured in `lib/server.dart`. |
| Example Model & Endpoint | **Implemented (Starter)** | `Greeting` (`greeting.spy.yaml`, no `table:`) and `GreetingEndpoint.hello`. |
| Docker Local PostgreSQL | **Configured** | `yugmora_server/docker-compose.yaml` (`postgres:16` image on port `8090:5432`); `config/development.yaml` updated to omit `dataPath`. |
| CI/CD Workflows | **Implemented (Template)** | `.github/workflows/{analyze,format,tests,deploy}.yml`. `deploy.yml` targets Serverpod Cloud (`serverpod/serverpod_cloud_deploy@v1`). |
| Riverpod, `go_router`, `gen-l10n`, Maps, Geolocator, `just_audio` | **Planned** | Not yet added to `yugmora_flutter/pubspec.yaml`. |
| Yugmora Domain Models & 11 Backend Modules | **Planned** | To be modeled via `.spy.yaml` files and Serverpod migrations. |
| Gnani AI, Google Places (New), Wikimedia Integrations | **Planned** | Server-side service adapters; Gnani AI endpoints/credentials require validation. |
| Firebase Crashlytics | **Planned (If Configured)** | Optional crash reporting; not yet added. |

---

## 2. High-Level Architecture

Yugmora uses a **modular monolith** architecture. All domain logic lives inside a single deployable Serverpod server (`yugmora_server`) organized into well-defined modules, backed by a single PostgreSQL database and Serverpod Cloud storage.

```mermaid
flowchart TB
    subgraph Client["Flutter Client (yugmora_flutter)"]
        UI["UI Screens & Widgets (ARB / gen-l10n)"]
        State["State Management (Riverpod - planned)"]
        Router["Navigation (go_router - planned)"]
        SDK["Maps / Geolocator / just_audio (planned)"]
        GenClient["Generated Client (yugmora_client)"]
    end

    subgraph Backend["Serverpod Modular Monolith (yugmora_server)"]
        Endpoints["Serverpod Endpoints (RPC / Auth / Web)"]
        Services["Service & Domain Layer (11 Modules)"]
        ORM["Serverpod ORM"]
        Storage["Cloud Storage Abstraction (ServerpodCloudProvider)"]
    end

    subgraph Data["Persistence & Local Dev"]
        PG[("PostgreSQL 16 (Docker local / Serverpod Cloud prod)")]
        CS[("Private & Public Cloud Storage (DB fallback locally)")]
    end

    subgraph External["External Integrations (Server-Side Only)"]
        Gnani["Gnani AI (Evon, Prisma, Timbre)*"]
        Places["Google Places API (New)"]
        Wiki["Wikimedia / MediaWiki APIs"]
    end

    subgraph ClientDirect["Client Map SDK"]
        GMaps["Google Maps Flutter SDK (Map Tiles)"]
    end

    UI --> State
    UI --> Router
    UI --> SDK
    State --> GenClient
    SDK --> GMaps
    GenClient <-->|"HTTPS / Typed RPC + JWT"| Endpoints
    Endpoints --> Services
    Services --> ORM
    Services --> Storage
    ORM <--> PG
    Storage <--> CS
    Services <-->|"Secret Key in Backend"| Gnani
    Services <-->|"Secret Key in Backend"| Places
    Services <-->|"Public HTTP + Attribution"| Wiki
```

> `*` Gnani AI services (Evon, Prisma, Timbre) are the intended AI integrations and require verification of actual API endpoints, model identifiers, and credentials before implementation.

---

## 3. Request Flow

Expected runtime flow for all application features:

```text
Flutter application
  → generated Serverpod client (yugmora_client)
  → Serverpod endpoint (auth/role check + input validation)
  → service/domain layer (business rules + orchestration)
  → PostgreSQL (via Serverpod ORM) and/or external integrations
  → typed response DTO back to Flutter
```

---

## 4. Frontend Architecture (`yugmora_flutter`)

### Responsibilities
- Render map, place detail views, layered story cards, contribution forms, and moderation queues.
- Manage UI state and async loading/error states (planned: Riverpod).
- Handle route navigation and deep links (planned: `go_router`).
- Localize UI strings using ARB files and `gen-l10n` (planned).
- Access device GPS coordinates using `Geolocator` (planned).
- Display interactive maps using `google_maps_flutter` (planned; map SDK key restricted by app package/SHA or domain).
- Play narration audio streams/files using `just_audio` (planned).
- Store auth session tokens securely via `FlutterAuthSessionManager` + `flutter_secure_storage` (already wired).
- **Never** embed privileged secrets (Gnani AI keys, Google Places server keys, database passwords).

---

## 5. Backend Architecture (`yugmora_server`)

### Planned Modular Monolith Structure (11 Backend Modules)

| # | Module | Core Responsibilities |
| :--- | :--- | :--- |
| 1 | **Identity & Access Management** | Auth integration (Serverpod Auth Email OTP + JWT), user profile, multi-role assignment (`explorer`, `producer`, `moderator`, `admin`), authorization guards. |
| 2 | **Places & Geospatial Discovery** | CRUD for places, bounding-box/radius queries around coordinates, slug/location deduplication, map pin summaries. |
| 3 | **Stories & Historical Knowledge** | Story records, strict content-type taxonomy (`documented_history`, `personal_memory`, `community_story`, `local_legend`, `living_culture`), versioning/status lifecycle. |
| 4 | **Sources & Evidence** | Source records linked to stories (`story_sources`), Wikimedia/MediaWiki reference fetching, citation formatting, verification flags. |
| 5 | **Community Contributions** | Draft and submitted contributions from producers, linked place/coordinates, attached media, submission status tracking. |
| 6 | **Trust & Moderation** | Review queue, approve/reject/request-changes actions, reclassification of content types, abuse/accuracy flags, moderation audit log. |
| 7 | **Language & Translation** | Supported language registry, `story_translations` persistence, fallback rules (requested language → original language), translation orchestration. |
| 8 | **Speech & Narration** | Audio transcription (intended: Gnani AI Prisma) and audio narration synthesis (intended: Gnani AI Timbre), caching generated audio in cloud storage. |
| 9 | **AI Orchestration** | Unified server-side adapter for Gnani AI (intended: Evon) providing grounded summarization, narrative generation, prompt/policy guardrails preserving epistemic labels, timeouts, and error handling. |
| 10 | **Local Discovery** | Server-side adapter for Google Places API (New) to fetch nearby food, markets, attractions, and experiences; response shaping and caching. |
| 11 | **Media Management** | Upload/retrieval helpers wrapping existing `ServerpodCloudProvider` (`private` for pending/unapproved uploads, `public` for published media), MIME/size validation, `media_assets` metadata records. |

---

## 6. Database Architecture

- **Primary Database:** PostgreSQL 16 (configured via Serverpod ORM and `.spy.yaml` table models + generated migrations).
- **Local Development:** Docker Compose (`yugmora_server/docker-compose.yaml`) running `ghcr.io/serverpod/postgres:16` mapped to `localhost:8090`, matching `config/development.yaml` (with `database.dataPath` removed so embedded PostgreSQL is not used).
- **Testing:** `config/test.yaml` currently retains `database.dataPath: .serverpod/test/pgdata` with `port: 0` for embedded test PostgreSQL (can alternatively use `postgres_test` in `docker-compose.yaml` on port `9090`).
- **Production:** Managed PostgreSQL provisioned by Serverpod Cloud.
- **No secondary primary DB:** Supabase and Firebase are NOT used as primary databases.

---

## 7. External Integrations

| Integration | Side | Purpose | Current Status |
| :--- | :--- | :--- | :--- |
| **Gnani AI — Evon** | Server-side only | Language intelligence, summarization, grounded narrative generation | Planned; API endpoints/models/credentials to be validated |
| **Gnani AI — Prisma** | Server-side only | Speech-to-text for voice contributions | Planned; API endpoints/models/credentials to be validated |
| **Gnani AI — Timbre** | Server-side only | Text-to-speech for story narration | Planned; API endpoints/models/credentials to be validated |
| **Google Maps Platform** | Client SDK | Interactive map rendering | Planned (requires platform-restricted Maps API key) |
| **Google Places API (New)** | Server-side only | Nearby attractions, food, markets, experiences | Planned (requires server-side API key) |
| **Wikimedia / MediaWiki APIs** | Server-side only | Reference metadata for historical places | Planned (requires attribution & polite User-Agent) |
| **Firebase Crashlytics** | Client SDK (optional) | Crash reporting | Optional / if configured |

---

## 8. Authentication Flow (Existing Implementation)

`yugmora_server/lib/server.dart` already configures JWT + Email OTP authentication:

```mermaid
sequenceDiagram
    participant F as Flutter App (FlutterAuthSessionManager)
    participant E as EmailIdpEndpoint (Serverpod)
    participant J as JwtRefreshEndpoint (Serverpod)
    participant M as Email Service (Console in dev / Serverpod Cloud in prod)

    F->>E: Request Email OTP login / registration
    E->>M: Send verification code
    F->>E: Verify OTP code
    E-->>F: Return JWT access + refresh tokens
    F->>F: Store tokens securely (flutter_secure_storage)
    F->>E: Call protected RPC endpoint with JWT
    E-->>F: Validate JWT + check user roles → typed response
    F->>J: Refresh expired access token automatically
```

- Authorization enforces **multi-role access**: endpoints verify whether the authenticated user holds the required role(s) (`explorer`, `producer`, `moderator`, `admin`) before executing sensitive actions.

---

## 9. AI Request Flow (Planned — Gnani AI)

```mermaid
sequenceDiagram
    participant F as Flutter App
    participant EP as Serverpod Endpoint
    participant AI as AI Orchestration / Speech Service
    participant DB as PostgreSQL
    participant ST as Serverpod Cloud Storage
    participant G as Gnani AI (Evon / Prisma / Timbre)

    F->>EP: Request summary / narration / transcription
    EP->>EP: Authenticate user & validate input
    EP->>DB: Load story + sources + epistemic label (or cached result)
    alt Cached result exists
        DB-->>EP: Return cached summary/translation/audio metadata
    else Needs AI call
        EP->>AI: Invoke Gnani adapter with server-side secret
        AI->>G: HTTPS request (API contract pending validation)
        G-->>AI: AI output / transcript / synthesized audio
        AI->>DB: Persist metadata/transcript/summary (with grounding refs)
        AI->>ST: Store synthesized audio (for Timbre)
    end
    EP-->>F: Return typed response (with content-type label preserved)
```

---

## 10. Deployment Architecture

```mermaid
flowchart LR
    Dev["Local Dev (App Studio + Antigravity + Docker PG 16)"]
    GH["GitHub (AkshayaReddyCh/YUGMORA-TRISYNC)"]
    CI["GitHub Actions (.github/workflows/deploy.yml)"]
    SC["Serverpod Cloud (API, Web, Insights, Managed PG, Cloud Storage, Secrets)"]
    Users["Mobile / Web Users (Flutter App)"]

    Dev -->|"git push"| GH
    GH -->|"push to deploy branch / manual"| CI
    CI -->|"serverpod/serverpod_cloud_deploy@v1"| SC
    Users <-->|"HTTPS + JWT"| SC
```

- CI/CD workflow [deploy.yml](file:///C:/Users/Amulya/OneDrive/Desktop/yugmoraaa/yugmora/.github/workflows/deploy.yml) deploys `yugmora_server` using `SERVERPOD_CLOUD_TOKEN` GitHub secret.
- No Vercel, Render, separate Node.js/Python services, or microservices are introduced.

---

## 11. Security Boundaries & Secret Management

| Secret / Credential | Where Stored | Never Stored In |
| :--- | :--- | :--- |
| PostgreSQL password | `config/passwords.yaml` (gitignored) locally; Serverpod Cloud env/secrets in prod | Git, Flutter app |
| JWT & Email OTP secrets | `config/passwords.yaml` (gitignored) locally; Serverpod Cloud in prod | Git, Flutter app |
| Gnani AI API credentials | `config/passwords.yaml` (gitignored) / Serverpod Cloud secrets | Git, Flutter app |
| Google Places API (New) key | `config/passwords.yaml` (gitignored) / Serverpod Cloud secrets | Git, Flutter app |
| `SERVERPOD_CLOUD_TOKEN` | GitHub Actions repository secret | Git, Flutter app |
| Google Maps SDK key | Platform-restricted native/web config (Android package + SHA-1, iOS bundle ID, Web HTTP referrer) | Unrestricted public key |

---

## 12. Error & Failure Handling

- **External API timeouts/failures:** Wrap Gnani AI, Google Places, and Wikimedia calls with timeouts, structured logging, and typed Serverpod exceptions so the client receives actionable error states without leaking secrets or stack traces.
- **Graceful degradation:** If external discovery or AI narration fails, stored PostgreSQL stories and sources remain fully browsable.
- **Moderation & validation errors:** Return clear validation errors for missing content-type labels, missing sources on `documented_history` submissions, oversized media, or unauthorized role access.
- **Client connectivity:** `FlutterConnectivityMonitor` (already configured in `yugmora_flutter/lib/client.dart`) tracks network state for RPC calls.
