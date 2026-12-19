# 03 — Technology Stack

> All versions listed below are verified directly from the repository (`pubspec.yaml`, `pubspec.lock`, `docker-compose.yaml`, `.github/workflows/deploy.yml`). Planned packages without installed versions are marked **Planned (not yet installed)** rather than guessed.

---

## 1. Frontend

| Technology | Project Version | Status | Purpose & Why Selected | Communication | Alternatives Considered |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Flutter** | `^3.44.4` (`deploy.yml`: `3.44.4`) | Installed | Cross-platform mobile & web UI from one codebase. | Calls Serverpod via `yugmora_client`. | React Native, separate native apps |
| **Dart** | `^3.12.2` | Installed | Shared language across Flutter, Serverpod backend, and generated client. | Shared DTO types in workspace. | TypeScript + Dart split |
| **Riverpod** | Planned (not yet installed) | Planned | Predictable, testable state management and dependency injection for async RPC calls. | Consumes `yugmora_client` providers. | Bloc, Provider |
| **go_router** | Planned (not yet installed) | Planned | Declarative routing with deep-linking support for place/story URLs. | Drives Flutter screen navigation. | Navigator 1.0, AutoRoute |
| **Flutter ARB / `gen-l10n`** | Built-in Flutter SDK tooling | Planned | Official compile-time safe UI localization across languages. | Localized UI strings paired with backend `story_translations`. | Third-party JSON loaders |
| **Google Maps Flutter SDK** | Planned (not yet installed) | Planned | Reliable, familiar interactive maps with custom markers and location controls. | Renders place pins from backend coordinates. | Mappls (excluded as second provider) |
| **Geolocator** | Planned (not yet installed) | Planned | Device GPS location retrieval and permission handling. | Feeds coordinates to map and Serverpod nearby queries. | Platform channels manually |
| **just_audio** | Planned (not yet installed) | Planned | Flexible audio playback for story narrations and voice previews. | Streams/plays URLs served from cloud storage. | audioplayers |
| **google_fonts** | `^8.1.0` | Installed | Typography styling in Flutter app. | Used in Flutter theme. | Bundled static fonts |
| **serverpod_flutter** | `4.2.0` | Installed | Connects Flutter app to Serverpod RPC and connectivity monitoring. | Wraps HTTP/WebSocket transport. | Manual HTTP/REST clients |
| **serverpod_auth_idp_flutter** | `4.2.0` | Installed | Pre-built session manager & sign-in UI for Serverpod Auth. | Talks to `EmailIdpEndpoint` & `JwtRefreshEndpoint`. | Custom JWT handling |
| **flutter_secure_storage** | `^10.0.0` (override) | Installed | Encrypted local storage for auth tokens. | Used by `FlutterAuthSessionManager`. | SharedPreferences (insecure) |

---

## 2. Backend

| Technology | Project Version | Status | Purpose & Why Selected | Communication | Alternatives Considered |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Serverpod** | `4.2.0` | Installed | Dart modular monolith backend framework with typed RPC, ORM, migrations, and codegen. | Serves Flutter client, web routes, and Insights. | Node.js/Express, Python/FastAPI (explicitly excluded) |
| **yugmora_client** (Serverpod-generated) | Workspace package (`serverpod_client: 4.2.0`) | Installed | Auto-generated strongly typed RPC client matching server endpoints and `.spy.yaml` models. | HTTPS JSON/RPC to `yugmora_server`. | Hand-written OpenAPI/REST client |
| **Serverpod ORM** | Included in `serverpod: 4.2.0` | Installed | Type-safe PostgreSQL access and schema migrations generated from `.spy.yaml` models. | SQL over pooled TCP connections to PostgreSQL. | Raw SQL, Prisma (Node) |
| **PostgreSQL** | Docker `ghcr.io/serverpod/postgres:16` | Configured | Primary relational datastore for places, stories, sources, contributions, roles, and translations. | Accessed exclusively by `yugmora_server`. | Supabase/Firebase DB (explicitly excluded) |
| **Serverpod Auth (`serverpod_auth_idp_server`)** | `4.2.0` | Installed | Built-in JWT + Email OTP authentication wired in `yugmora_server/lib/server.dart`. | Validates JWTs on incoming RPC sessions. | External auth SaaS |
| **Serverpod Cloud Storage (`serverpod_cloud_storage`)** | `4.2.0` | Installed | Integrated private/public object storage already wired in `lib/server.dart` with `DatabaseCloudStorage` fallback for local dev. | Accessed via `session.storage` in server modules. | External S3/GCS bucket (only if required later) |
| **Serverpod Cloud** | `serverpod/serverpod_cloud_deploy@v1` | CI template configured | Managed hosting for Serverpod API, web, Insights, PostgreSQL, storage, and secrets. | Deployed via GitHub Actions `deploy.yml`. | Vercel, Render (explicitly excluded) |
| **serverpod_test** | `4.2.0` | Installed | Integration test harness for Serverpod endpoints. | Runs against test PostgreSQL instance. | Manual HTTP test scripts |

---

## 3. AI — Gnani AI (Required Provider)

| Service | Intended Purpose | Where Used | Status / Validation Required |
| :--- | :--- | :--- | :--- |
| **Gnani AI — Evon** | Language intelligence, summarization, grounded narrative generation | Server-side AI Orchestration module (`yugmora_server`) | **Requires validation:** verify actual API endpoint URL, model identifier, auth header, rate limits, and credentials. |
| **Gnani AI — Prisma** | Speech-to-text for voice contributions | Server-side Speech & Narration module (`yugmora_server`) | **Requires validation:** verify supported audio formats, languages, endpoint URL, and credentials. |
| **Gnani AI — Timbre** | Text-to-speech for story narration | Server-side Speech & Narration module (`yugmora_server`) | **Requires validation:** verify available voices, languages, output format, endpoint URL, and credentials. |

> **Explicit Exclusions:** Sarvam AI and Gemini API are **not** used in this project.

---

## 4. Location, Discovery & Reference APIs

| Technology | Side | Purpose | Why Selected |
| :--- | :--- | :--- | :--- |
| **Google Maps Platform** | Client SDK | Interactive map rendering and pin interaction | Standard, reliable mapping experience on mobile & web. (Mappls excluded.) |
| **Google Places API (New)** | Server-side only | Nearby attractions, food, markets, and local experiences | Rich, structured place metadata fetched securely behind Serverpod. |
| **Geolocator** | Client SDK | Device GPS coordinates and permission flow | De-facto Flutter standard for location access. |
| **Wikimedia / MediaWiki APIs** | Server-side only | Reference facts, summaries, and verifiable historical citations | Open knowledge source with clear licensing and attribution. |

---

## 5. Development, DevOps & Observability Tools

| Tool | Version / Reference | Purpose |
| :--- | :--- | :--- |
| **GitHub** | `AkshayaReddyCh/YUGMORA-TRISYNC` | Version control, collaboration, and GitHub Actions CI/CD. |
| **Docker** | Local Docker Desktop + `docker-compose.yaml` (`postgres:16`, `redis:6.2.6`) | Local PostgreSQL development (`localhost:8090`). Redis is configured in `docker-compose.yaml` with `enabled: false` in `config/development.yaml`. |
| **Firebase Crashlytics** | Optional (not yet installed) | Client crash reporting, if configured. |
| **App Studio** | Development environment | Serverpod App Studio workspace used to scaffold and run Yugmora. |
| **Antigravity** | AI coding agent | Architecture, documentation, and implementation assistance. |

---

## 6. Technology Integration Table

| Source Component | Target Component | Protocol / Mechanism | Auth / Secret Handling |
| :--- | :--- | :--- | :--- |
| Flutter UI | Riverpod State | In-process Dart providers | N/A |
| Riverpod / Flutter | `yugmora_client` | In-process generated Dart calls | Reads URL from `assets/config.json` or `SERVER_URL` |
| `yugmora_client` | `yugmora_server` | HTTPS RPC (Serverpod protocol) | Bearer JWT via `FlutterAuthSessionManager` |
| `yugmora_server` | PostgreSQL 16 | Serverpod ORM over TCP | DB password in `config/passwords.yaml` / Serverpod Cloud |
| `yugmora_server` | Cloud Storage | `ServerpodCloudProvider` (`private`/`public`) | Managed by Serverpod Cloud; `DatabaseCloudStorage` fallback locally |
| `yugmora_server` | Gnani AI (Evon, Prisma, Timbre) | HTTPS REST/API *(contract TBD)* | Server-side secret only |
| `yugmora_server` | Google Places API (New) | HTTPS REST | Server-side secret only |
| `yugmora_server` | Wikimedia / MediaWiki APIs | HTTPS REST | Public with descriptive `User-Agent` & attribution |
| Flutter Map SDK | Google Maps Platform | Native/Web SDK tiles | Platform-restricted Maps SDK key |
| Flutter `just_audio` | Cloud Storage (public narration URL) | HTTPS audio stream | Public/signed URL returned by server |
| GitHub Actions | Serverpod Cloud | `serverpod/serverpod_cloud_deploy@v1` | `SERVERPOD_CLOUD_TOKEN` repository secret |

---

## 7. Explicit Architectural Exclusions

The following are intentionally excluded to keep the hackathon architecture focused and maintainable:

- Sarvam AI
- Gemini API
- Mappls as a second map provider
- Supabase or Firebase as the primary database
- Separate Node.js or Python backend
- Microservices
- Vercel or Render for backend deployment
- Unnecessary additional infrastructure
