# 04 — Database Design (PostgreSQL)

> **Engine:** PostgreSQL 16 (via Serverpod ORM and `.spy.yaml` models)  
> **Status:** Planned schema — none of these domain tables exist in the repository yet (only the example non-table `Greeting` model exists).

---

## 1. Design Principles

- **Epistemic separation:** Every story stores an explicit `contentType` (`documented_history`, `personal_memory`, `community_story`, `local_legend`, `living_culture`) and `verificationStatus` (`unverified`, `community_reviewed`, `source_verified`, `disputed`).
- **Multi-role users:** Users may hold multiple roles simultaneously (stored via a structured role list/assignment rather than a single mutually exclusive column).
- **Location-first indexing:** `places` stores `latitude` and `longitude` with composite B-tree indexing for efficient bounding-box queries (PostGIS is not assumed unless enabled in the Serverpod Cloud PostgreSQL image).
- **Auditability & soft moderation:** Contributions and stories track status transitions, creator/reviewer IDs, and timestamps.
- **Storage separation:** Binary media files live in `ServerpodCloudProvider` (`private` or `public`), while PostgreSQL stores metadata and object keys in `media_assets`.

---

## 2. Entity-Relationship Diagram

```mermaid
erDiagram
    users ||--o{ places : "creates"
    users ||--o{ stories : "authors"
    users ||--o{ contributions : "submits"
    users ||--o{ contributions : "reviews"
    users ||--o{ media_assets : "uploads"
    users ||--o{ corroborations : "records"
    users ||--o{ moderation_records : "acts_as_moderator"
    users ||--o{ saved_stories : "bookmarks"

    places ||--o{ stories : "hosts"
    places ||--o{ contributions : "targets"

    stories ||--o{ story_sources : "cites"
    stories ||--o{ story_translations : "translated_into"
    stories ||--o{ media_assets : "attaches"
    stories ||--o{ corroborations : "corroborated_by"
    stories ||--o{ moderation_records : "moderated_by"
    stories ||--o{ saved_stories : "saved_in"

    contributions ||--o{ media_assets : "attaches"
    contributions ||--o| stories : "publishes_as"
    contributions ||--o{ moderation_records : "reviewed_by"
```

---

## 3. Core Entities

### 3.1 `users`
Application-level user profile linked to Serverpod Auth (`authUserId`).

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `authUserId` | `uuid` / `text` | UNIQUE, NOT NULL | Reference to Serverpod Auth user identity. |
| `displayName` | `text` | NOT NULL | Public display name. |
| `preferredLanguage` | `text` | NOT NULL, default `'en'` | ISO language code (e.g., `en`, `hi`, `te`). |
| `roles` | `text[]` / JSON | NOT NULL, default `['explorer']` | One or more of: `explorer`, `producer`, `moderator`, `admin`. |
| `bio` | `text` | NULL | Optional contributor/curator bio. |
| `isActive` | `boolean` | NOT NULL, default `true` | Soft disable flag for moderation/admin. |
| `createdAt` | `timestamptz` | NOT NULL | Account profile creation time. |
| `updatedAt` | `timestamptz` | NOT NULL | Last update time. |

*Indexes:* Unique index on `authUserId`.

---

### 3.2 `places`
A physical location anchored to coordinates where stories and local discovery converge.

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `name` | `text` | NOT NULL | Display name of the place. |
| `slug` | `text` | UNIQUE, NOT NULL | URL/deep-link friendly identifier. |
| `summary` | `text` | NULL | Short overview of the place. |
| `latitude` | `double precision` | NOT NULL | WGS84 latitude. |
| `longitude` | `double precision` | NOT NULL | WGS84 longitude. |
| `addressLabel` | `text` | NULL | Human-readable street/area label. |
| `city` | `text` | NULL | City/town name. |
| `region` | `text` | NULL | State/province/region. |
| `countryCode` | `text` | NOT NULL, default `'IN'` | ISO country code. |
| `externalGooglePlaceId` | `text` | NULL | Optional reference to Google Places API (New) ID. |
| `externalWikiPageId` | `text` | NULL | Optional reference to Wikimedia/MediaWiki page. |
| `category` | `text` | NOT NULL | e.g., `landmark`, `street`, `market`, `food`, `ghat`, `park`, `institution`. |
| `status` | `text` | NOT NULL, default `'published'` | `draft`, `published`, `archived`. |
| `createdByUserId` | `int` | FK → `users.id`, NULL | User who created the place record. |
| `createdAt` | `timestamptz` | NOT NULL | Creation timestamp. |
| `updatedAt` | `timestamptz` | NOT NULL | Last update timestamp. |

*Indexes:* Composite index on `(latitude, longitude)`, index on `city`, index on `status`, unique index on `slug`.

---

### 3.3 `stories`
Published (or archived) place-tied narratives with explicit epistemic classification.

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `placeId` | `int` | FK → `places.id`, NOT NULL | Associated physical location. |
| `authorUserId` | `int` | FK → `users.id`, NULL | Authoring user (null for imported archival entries). |
| `title` | `text` | NOT NULL | Story title. |
| `body` | `text` | NOT NULL | Full narrative text in original language. |
| `summary` | `text` | NULL | Concise grounded summary (may be generated via Gnani AI Evon). |
| `originalLanguage` | `text` | NOT NULL, default `'en'` | ISO language code of `body`. |
| `contentType` | `text` | NOT NULL | **Required epistemic label:** `documented_history`, `personal_memory`, `community_story`, `local_legend`, `living_culture`. |
| `verificationStatus` | `text` | NOT NULL, default `'unverified'` | `unverified`, `community_reviewed`, `source_verified`, `disputed`. |
| `eraLabel` | `text` | NULL | Optional time period label (e.g., `1920s`, `Late 18th century`). |
| `narrationMediaId` | `int` | FK → `media_assets.id`, NULL | Default audio narration asset. |
| `status` | `text` | NOT NULL, default `'published'` | `draft`, `published`, `flagged`, `archived`. |
| `publishedAt` | `timestamptz` | NULL | Publication timestamp. |
| `createdAt` | `timestamptz` | NOT NULL | Creation timestamp. |
| `updatedAt` | `timestamptz` | NOT NULL | Last update timestamp. |

*Indexes:* `(placeId, status, contentType)`, `authorUserId`, `verificationStatus`.

---

### 3.4 `story_sources`
Evidence and reference citations linked to a story. Mandatory at the application/moderation layer for `documented_history` stories.

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `storyId` | `int` | FK → `stories.id`, NOT NULL | Linked story. |
| `sourceType` | `text` | NOT NULL | `wikimedia`, `book`, `archive`, `news_article`, `official_record`, `oral_interview`, `web`. |
| `title` | `text` | NOT NULL | Source title or citation label. |
| `url` | `text` | NULL | External URL if available. |
| `authorOrPublisher` | `text` | NULL | Publisher, historian, or archive name. |
| `excerpt` | `text` | NULL | Short relevant quote or reference note. |
| `licenseNote` | `text` | NULL | Attribution/license (e.g., `CC BY-SA 4.0` for Wikimedia). |
| `isVerified` | `boolean` | NOT NULL, default `false` | Whether a moderator has verified this citation. |
| `createdAt` | `timestamptz` | NOT NULL | Creation timestamp. |

*Indexes:* `storyId`.

---

### 3.5 `story_translations`
Localized versions of a story (human-contributed or AI-assisted, clearly labeled).

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `storyId` | `int` | FK → `stories.id`, NOT NULL | Parent story. |
| `languageCode` | `text` | NOT NULL | Target ISO language code (e.g., `hi`, `te`, `ta`). |
| `title` | `text` | NOT NULL | Translated title. |
| `body` | `text` | NOT NULL | Translated narrative body. |
| `summary` | `text` | NULL | Translated summary. |
| `narrationMediaId` | `int` | FK → `media_assets.id`, NULL | Audio narration generated in this language. |
| `translationMethod` | `text` | NOT NULL | `human`, `ai_assisted`, `ai_generated`. |
| `reviewStatus` | `text` | NOT NULL, default `'unreviewed'` | `unreviewed`, `approved`, `needs_edit`. |
| `createdAt` | `timestamptz` | NOT NULL | Creation timestamp. |
| `updatedAt` | `timestamptz` | NOT NULL | Last update timestamp. |

*Indexes:* Unique composite index on `(storyId, languageCode)`.

---

### 3.6 `media_assets`
Metadata for images, contributor voice recordings, and synthesized audio narrations stored in `ServerpodCloudProvider` (`private` or `public`).

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `storageId` | `text` | NOT NULL | `'private'` (pending moderation) or `'public'` (published). |
| `storagePath` | `text` | UNIQUE, NOT NULL | Object path inside Serverpod Cloud Storage. |
| `mediaType` | `text` | NOT NULL | `image`, `voice_input`, `narration_audio`. |
| `mimeType` | `text` | NOT NULL | e.g., `image/jpeg`, `audio/mpeg`, `audio/wav`. |
| `byteSize` | `bigint` | NOT NULL | File size in bytes. |
| `durationSeconds` | `int` | NULL | Audio duration (for audio assets). |
| `caption` | `text` | NULL | Optional accessible description/alt text. |
| `attribution` | `text` | NULL | Creator or license credit. |
| `uploadedByUserId` | `int` | FK → `users.id`, NULL | Uploader user ID. |
| `storyId` | `int` | FK → `stories.id`, NULL | Associated published story (if linked). |
| `contributionId` | `int` | FK → `contributions.id`, NULL | Associated pending contribution (if linked). |
| `createdAt` | `timestamptz` | NOT NULL | Upload timestamp. |

*Indexes:* `storyId`, `contributionId`, `mediaType`, unique index on `storagePath`.

---

### 3.7 `contributions`
User-submitted drafts and moderation-queue entries before they are approved and promoted to `stories`.

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `contributorUserId` | `int` | FK → `users.id`, NOT NULL | Submitting user (requires `producer` role or contributor opt-in). |
| `placeId` | `int` | FK → `places.id`, NULL | Existing place if matched; null if proposing a new spot. |
| `proposedLatitude` | `double precision` | NULL | Coordinates when proposing a new location. |
| `proposedLongitude` | `double precision` | NULL | Coordinates when proposing a new location. |
| `proposedPlaceName` | `text` | NULL | Proposed name if `placeId` is null. |
| `title` | `text` | NOT NULL | Proposed story title. |
| `body` | `text` | NOT NULL | Submitted text or edited transcript. |
| `transcriptRaw` | `text` | NULL | Raw speech-to-text output (intended: Gnani AI Prisma). |
| `originalLanguage` | `text` | NOT NULL, default `'en'` | Language of the contribution. |
| `proposedContentType` | `text` | NOT NULL | `documented_history`, `personal_memory`, `community_story`, `local_legend`, `living_culture`. |
| `sourceNote` | `text` | NULL | Free-text reference/URL notes supplied by contributor. |
| `status` | `text` | NOT NULL, default `'pending_review'` | `draft`, `pending_review`, `changes_requested`, `approved`, `rejected`. |
| `reviewerUserId` | `int` | FK → `users.id`, NULL | Moderator who reviewed the submission. |
| `reviewNote` | `text` | NULL | Moderator feedback or rationale. |
| `publishedStoryId` | `int` | FK → `stories.id`, NULL | Resulting story ID once approved. |
| `submittedAt` | `timestamptz` | NULL | Timestamp when moved to `pending_review`. |
| `reviewedAt` | `timestamptz` | NULL | Timestamp when moderated. |
| `createdAt` | `timestamptz` | NOT NULL | Creation timestamp. |
| `updatedAt` | `timestamptz` | NOT NULL | Last update timestamp. |

*Indexes:* `(status, submittedAt)`, `contributorUserId`, `placeId`.

---

### 3.8 `corroborations`
Records independent community or curator attestations supporting, disputing, or adding context to a story (especially useful for `personal_memory`, `community_story`, and `local_legend` entries without conflating them with archival fact).

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `storyId` | `int` | FK → `stories.id`, NOT NULL | Story being corroborated. |
| `userId` | `int` | FK → `users.id`, NOT NULL | User recording the corroboration. |
| `stance` | `text` | NOT NULL | `confirm`, `add_context`, `dispute`. |
| `note` | `text` | NULL | Supporting context, local detail, or discrepancy explanation. |
| `sourceId` | `int` | FK → `story_sources.id`, NULL | Optional linked source supporting this corroboration. |
| `createdAt` | `timestamptz` | NOT NULL | Creation timestamp. |
| `updatedAt` | `timestamptz` | NOT NULL | Last update timestamp. |

*Indexes & constraints:* Unique composite index on `(storyId, userId)` (one active corroboration per user per story; users can update their entry), index on `(storyId, stance)`.

---

### 3.9 `moderation_records`
Immutable audit trail of moderation decisions, content-type reclassifications, flag resolutions, and verification updates for both `contributions` and `stories`.

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `targetType` | `text` | NOT NULL | `contribution`, `story`, `story_source`, `story_translation`. |
| `storyId` | `int` | FK → `stories.id`, NULL | Set when moderating a story or post-publication action. |
| `contributionId` | `int` | FK → `contributions.id`, NULL | Set when moderating a contribution submission. |
| `moderatorUserId` | `int` | FK → `users.id`, NOT NULL | User with `moderator` or `admin` role performing the action. |
| `action` | `text` | NOT NULL | `approve`, `reject`, `request_changes`, `reclassify`, `verify_source`, `flag`, `archive`, `restore`. |
| `previousStatus` | `text` | NULL | Status before this action. |
| `newStatus` | `text` | NULL | Status after this action. |
| `previousContentType` | `text` | NULL | Content type before reclassification (if applicable). |
| `newContentType` | `text` | NULL | Content type after reclassification (if applicable). |
| `reason` | `text` | NULL | Human-readable rationale or feedback shown to contributor/audit reviewers. |
| `createdAt` | `timestamptz` | NOT NULL | Action timestamp (append-only). |

*Indexes & constraints:* At least one of `storyId` or `contributionId` should be non-null (enforced at service layer and optional CHECK constraint). Indexes on `(storyId, createdAt)`, `(contributionId, createdAt)`, `moderatorUserId`, and `action`.

---

### 3.10 `saved_stories`
Bookmarks saved by Explorers for revisiting places, reading later, or listening again.

| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `serial` / `int` | PK | Internal primary key. |
| `userId` | `int` | FK → `users.id`, NOT NULL | User who bookmarked the story. |
| `storyId` | `int` | FK → `stories.id`, NOT NULL | Bookmarked story. |
| `collectionLabel` | `text` | NULL | Optional user label (e.g., `"Weekend Walk"`). |
| `createdAt` | `timestamptz` | NOT NULL | Timestamp when saved. |

*Indexes & constraints:* Unique composite index on `(userId, storyId)`, index on `(userId, createdAt)`.

---

## 4. Operational Notes & Future Extensions

- **Discovery cache (optional future table):** `places_discovery_cache` can be introduced later to store short-lived sanitized Google Places API (New) responses keyed by grid cell and category to reduce API latency and quota usage.
- **Role enforcement:** Authorization checks inspect `users.roles` on the server; no client-supplied role flag is trusted.
- **Epistemic integrity rule:** Application/service validation requires at least one linked `story_sources` row before a story can be published or verified as `documented_history`.
- **Deletion policy:** Published `stories` and `moderation_records` should prefer soft archival (`status = 'archived'`) rather than hard deletes to preserve audit history.
