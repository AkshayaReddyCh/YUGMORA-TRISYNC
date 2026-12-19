# 05 — API Contracts (Serverpod RPC)

> **Transport:** Serverpod typed RPC over HTTPS (`yugmora_client` ↔ `yugmora_server`)  
> **Auth:** JWT Bearer token managed by `FlutterAuthSessionManager` + `JwtConfigFromPasswords()`  
> **Status:** Existing starter endpoints are clearly distinguished from planned Yugmora domain endpoints.

---

## 1. Existing Implemented Endpoints

These endpoints already exist in `yugmora_server`:

| Endpoint Class | Client Accessor | Methods | Auth Required | Source File |
| :--- | :--- | :--- | :--- | :--- |
| `GreetingEndpoint` | `client.greeting` | `hello(String name) → Future<Greeting>` | No | `lib/src/greetings/greeting_endpoint.dart` |
| `EmailIdpEndpoint` | `client.emailIdp` | Inherited from `EmailOtpIdpBaseEndpoint` (OTP email sign-in/registration) | No (issues auth) | `lib/src/auth/email_idp_endpoint.dart` |
| `JwtRefreshEndpoint` | `client.jwtRefresh` | Inherited from `RefreshJwtTokensEndpoint` (JWT token refresh) | Refresh token | `lib/src/auth/jwt_refresh_endpoint.dart` |

Web routes configured in `yugmora_server/lib/server.dart`:
- `/assets/assets/config.json` → `AppConfigRoute` (serves runtime `apiUrl` to Flutter web)
- `/` → `FlutterRoute` (serves built Flutter web app from `web/app` if present, otherwise fallback page)
- Static cache-busted assets under `cacheBustingConfig.mountPrefix`

---

## 2. Planned Domain Endpoints & Entity Alignment

Every planned endpoint maps directly to the 11 backend modules in `02_SYSTEM_ARCHITECTURE.md` and the 10 entities in `04_DATABASE_DESIGN.md`.

### 2.1 `UserProfileEndpoint` (Module 1: Identity & Access Management)
*Backed by:* `users`

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `getMe()` | Authenticated | — | `UserProfile` | Returns current user's profile, `preferredLanguage`, and `roles`. Creates default `['explorer']` profile on first login. |
| `updateMyProfile(...)` | Authenticated | `displayName`, `preferredLanguage`, `bio?` | `UserProfile` | Cannot self-assign `moderator` or `admin`. |
| `setUserRoles(...)` | `admin` | `userId`, `List<String> roles` | `UserProfile` | Multi-role management (`explorer`, `producer`, `moderator`, `admin`). |

### 2.2 `PlaceEndpoint` (Module 2: Places & Geospatial Discovery)
*Backed by:* `places`

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `listNearby(...)` | Public | `latitude`, `longitude`, `radiusMeters`, `category?`, `limit?` | `List<PlaceSummary>` | Bounding-box query on `(latitude, longitude)`. Returns story counts by `contentType`. |
| `getBySlug(slug)` | Public | `slug` | `PlaceDetail?` | Place metadata, published story previews, and external reference links. |
| `searchPlaces(query, ...)` | Public | `query`, `city?`, `limit?` | `List<PlaceSummary>` | Name/area search for explorers and contributors. |
| `createPlace(...)` | `producer`, `moderator`, `admin` | `name`, `latitude`, `longitude`, `category`, `summary?`, `addressLabel?`, `city?` | `PlaceDetail` | Creates a new place record. |

### 2.3 `StoryEndpoint` (Modules 3 & 4: Stories, Historical Knowledge, Sources & Saved Stories)
*Backed by:* `stories`, `story_sources`, `story_translations`, `media_assets`, `corroborations`, `saved_stories`

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `listForPlace(...)` | Public | `placeId`, `contentType?`, `languageCode?`, `limit?`, `offset?` | `List<StorySummary>` | Returns published stories with explicit `contentType` and `verificationStatus`. Falls back to `originalLanguage` if translation is unavailable. |
| `getStoryDetail(...)` | Public | `storyId`, `languageCode?` | `StoryDetail` | Full body, `summary`, `story_sources`, `media_assets`, narration URL, corroboration counts, and `isSaved` if signed in. |
| `addSource(...)` | `producer` (own), `moderator`, `admin` | `storyId`, `sourceType`, `title`, `url?`, `authorOrPublisher?`, `excerpt?`, `licenseNote?` | `StorySource` | Attaches citation to a story. |
| `saveStory(storyId, collectionLabel?)` | Authenticated | `storyId`, `collectionLabel?` | `SavedStory` | Bookmarks a story (`saved_stories`). |
| `unsaveStory(storyId)` | Authenticated | `storyId` | `bool` | Removes bookmark. |
| `listSavedStories()` | Authenticated | — | `List<StorySummary>` | Returns the authenticated user's saved stories. |
| `recordCorroboration(...)` | Authenticated | `storyId`, `stance`, `note?`, `sourceId?` | `Corroboration` | Upserts user's corroboration (`confirm`, `add_context`, `dispute`). |

### 2.4 `ContributionEndpoint` (Module 5: Community Contributions)
*Backed by:* `contributions`, `media_assets`

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `createDraft(...)` | Authenticated (`producer` or opted-in) | `placeId?`, `proposedLatitude?`, `proposedLongitude?`, `proposedPlaceName?`, `title`, `body`, `originalLanguage`, `proposedContentType`, `sourceNote?` | `Contribution` | Saves a draft contribution. |
| `updateDraft(...)` | Owner | `contributionId`, editable fields | `Contribution` | Only allowed while `status` is `draft` or `changes_requested`. |
| `submitForReview(contributionId)` | Owner | `contributionId` | `Contribution` | Transitions to `pending_review`. Validates required fields and warns/blocks `documented_history` without `sourceNote`. |
| `listMyContributions()` | Authenticated | — | `List<Contribution>` | Lists caller's drafts, pending, approved, and rejected submissions. |

### 2.5 `ModerationEndpoint` (Module 6: Trust & Moderation)
*Backed by:* `moderation_records`, `contributions`, `stories`, `story_sources`

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `listPendingContributions(...)` | `moderator`, `admin` | `limit?`, `offset?` | `List<Contribution>` | Queue of `pending_review` items. |
| `reviewContribution(...)` | `moderator`, `admin` | `contributionId`, `action` (`approve`/`reject`/`request_changes`), `confirmedContentType?`, `reason?` | `ModerationRecord` | On `approve`, creates/links `stories` row (and promotes attached media from `private` to `public`). Appends immutable `moderation_records` row. |
| `reclassifyStory(...)` | `moderator`, `admin` | `storyId`, `newContentType`, `newVerificationStatus?`, `reason` | `ModerationRecord` | Updates epistemic label with full audit trail. |
| `verifySource(sourceId, isVerified, reason?)` | `moderator`, `admin` | `sourceId`, `isVerified`, `reason?` | `ModerationRecord` | Marks a citation in `story_sources` as verified or unverified. |
| `flagStory(storyId, reason)` | Authenticated | `storyId`, `reason` | `ModerationRecord` | Records community accuracy/abuse report (`action = 'flag'`). |
| `listModerationHistory(...)` | `moderator`, `admin` | `storyId?`, `contributionId?`, `limit?` | `List<ModerationRecord>` | Reads audit trail. |

### 2.6 `TranslationEndpoint` (Module 7: Language & Translation)
*Backed by:* `story_translations`

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `getTranslation(storyId, languageCode)` | Public | `storyId`, `languageCode` | `StoryTranslation?` | Returns cached/approved translation if present. |
| `requestTranslation(storyId, targetLanguage)` | Authenticated | `storyId`, `targetLanguage` | `StoryTranslation` | Invokes server-side Gnani AI adapter *(contract pending validation)* and stores result with `translationMethod = 'ai_generated'`. |

### 2.7 `SpeechNarrationEndpoint` (Module 8: Speech & Narration)
*Backed by:* `media_assets`, `stories`, `story_translations`, `contributions`

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `transcribeContributionAudio(...)` | Authenticated (`producer` / owner) | `mediaAssetId`, `languageCode?` | `TranscriptionResult` | Server-side call to intended **Gnani AI Prisma** *(API contract pending validation)*. Stores raw text in `contributions.transcriptRaw`. |
| `getOrGenerateNarration(...)` | Public (cached) / Authenticated (generate) | `storyId`, `languageCode` | `MediaAsset` (with playback URL) | Returns existing narration asset if cached, else synthesizes via intended **Gnani AI Timbre** *(API contract pending validation)* and stores in `public` cloud storage. |

### 2.8 `AiNarrativeEndpoint` (Module 9: AI Orchestration)
*Backed by:* `stories`, `story_sources`

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `summarizeStory(storyId, languageCode?)` | Public (cached) / Authenticated (generate) | `storyId`, `languageCode?` | `GroundedSummary` | Invokes intended **Gnani AI Evon** *(API contract pending validation)* using only the story body and linked `story_sources`, returning summary + `contentType` badge + cited source IDs. |

### 2.9 `DiscoveryEndpoint` (Module 10: Local Discovery)
*Backed by:* Server-side Google Places API (New) and Wikimedia/MediaWiki API adapters

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `getNearbyExperiences(...)` | Public | `latitude`, `longitude`, `radiusMeters`, `category` (`food`/`market`/`attraction`/`experience`) | `List<NearbyDiscoveryItem>` | Calls Google Places API (New) server-side; strips internal keys and returns safe display fields. |
| `fetchReferenceSummary(query, latitude?, longitude?)` | `producer`, `moderator`, `admin` | `query`, `latitude?`, `longitude?` | `ReferenceSuggestion?` | Queries Wikimedia/MediaWiki API server-side with attribution/license metadata for drafting citations. |

### 2.10 `MediaEndpoint` (Module 11: Media Management)
*Backed by:* `media_assets` + `ServerpodCloudProvider` (`private` / `public`)

| Method | Auth / Role | Input | Output | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `createUploadDescription(...)` | Authenticated | `mediaType`, `mimeType`, `byteSize`, `contributionId?` | `UploadDescription` | Validates MIME/size; creates signed upload target in `private` storage (pending moderation). |
| `finalizeUpload(...)` | Authenticated (owner) | `storagePath`, `mediaType`, `mimeType`, `byteSize`, `caption?`, `contributionId?`, `storyId?` | `MediaAsset` | Verifies uploaded object and inserts `media_assets` record. |
| `getMediaUrl(mediaAssetId)` | Public if `public`; owner/moderator if `private` | `mediaAssetId` | `String` | Returns public URL or short-lived access URL. |

---

## 3. Standard Error Handling Contract

Serverpod serializable exceptions should use consistent, typed error categories:
- `UnauthenticatedException` — missing/expired JWT.
- `ForbiddenException` — authenticated user lacks required role(s) (`producer`, `moderator`, `admin`).
- `ValidationException` — invalid coordinates, unsupported language, missing `contentType`, or missing source on `documented_history` publication.
- `NotFoundException` — requested place, story, contribution, or media asset does not exist.
- `ExternalServiceException` — timeout/failure/unconfigured credentials for Gnani AI, Google Places API (New), or Wikimedia APIs (never leaks raw upstream keys or stack traces).
