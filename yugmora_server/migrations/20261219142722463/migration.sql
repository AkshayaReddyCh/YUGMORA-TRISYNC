BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "contribution_evidence" (
    "id" bigserial PRIMARY KEY,
    "contributionId" bigint NOT NULL,
    "sourceType" text NOT NULL,
    "title" text NOT NULL,
    "url" text,
    "authorOrPublisher" text,
    "excerpt" text,
    "licenseNote" text,
    "mediaAssetId" bigint,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "contribution_evidence_contribution_id_idx" ON "contribution_evidence" USING btree ("contributionId");
CREATE INDEX "contribution_evidence_media_asset_id_idx" ON "contribution_evidence" USING btree ("mediaAssetId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "contribution_transcripts" (
    "id" bigserial PRIMARY KEY,
    "contributionId" bigint NOT NULL,
    "audioMediaAssetId" bigint NOT NULL,
    "languageCode" text NOT NULL,
    "provider" text NOT NULL,
    "status" text NOT NULL,
    "rawTranscript" text,
    "reviewedTranscript" text,
    "detectedLanguageCode" text,
    "providerRequestId" text,
    "errorMessage" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "reviewedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "contribution_transcripts_pair_idx" ON "contribution_transcripts" USING btree ("contributionId", "audioMediaAssetId");
CREATE INDEX "contribution_transcripts_status_idx" ON "contribution_transcripts" USING btree ("status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "contributions" (
    "id" bigserial PRIMARY KEY,
    "contributorUserId" uuid NOT NULL,
    "placeId" bigint,
    "proposedPlaceName" text,
    "proposedLatitude" double precision,
    "proposedLongitude" double precision,
    "proposedAddress" text,
    "title" text NOT NULL,
    "originalContent" text NOT NULL,
    "originalLanguage" text NOT NULL,
    "proposedCategory" text NOT NULL,
    "status" text NOT NULL,
    "publishedStoryId" bigint,
    "version" bigint NOT NULL,
    "submittedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "contributions_contributor_status_idx" ON "contributions" USING btree ("contributorUserId", "status");
CREATE INDEX "contributions_place_id_idx" ON "contributions" USING btree ("placeId");
CREATE INDEX "contributions_status_submitted_idx" ON "contributions" USING btree ("status", "submittedAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "media_assets" (
    "id" bigserial PRIMARY KEY,
    "ownerUserId" uuid NOT NULL,
    "contributionId" bigint,
    "storageId" text NOT NULL,
    "storagePath" text NOT NULL,
    "mediaType" text NOT NULL,
    "originalFilename" text NOT NULL,
    "mimeType" text NOT NULL,
    "byteSize" bigint NOT NULL,
    "durationSeconds" bigint,
    "uploadStatus" text NOT NULL,
    "caption" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "media_assets_storage_path_unique_idx" ON "media_assets" USING btree ("storagePath");
CREATE INDEX "media_assets_contribution_id_idx" ON "media_assets" USING btree ("contributionId");
CREATE INDEX "media_assets_owner_status_idx" ON "media_assets" USING btree ("ownerUserId", "uploadStatus");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "contribution_evidence"
    ADD CONSTRAINT "contribution_evidence_fk_0"
    FOREIGN KEY("contributionId")
    REFERENCES "contributions"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "contribution_evidence"
    ADD CONSTRAINT "contribution_evidence_fk_1"
    FOREIGN KEY("mediaAssetId")
    REFERENCES "media_assets"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "contribution_transcripts"
    ADD CONSTRAINT "contribution_transcripts_fk_0"
    FOREIGN KEY("contributionId")
    REFERENCES "contributions"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "contribution_transcripts"
    ADD CONSTRAINT "contribution_transcripts_fk_1"
    FOREIGN KEY("audioMediaAssetId")
    REFERENCES "media_assets"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "contributions"
    ADD CONSTRAINT "contributions_fk_0"
    FOREIGN KEY("contributorUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "contributions"
    ADD CONSTRAINT "contributions_fk_1"
    FOREIGN KEY("placeId")
    REFERENCES "places"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "contributions"
    ADD CONSTRAINT "contributions_fk_2"
    FOREIGN KEY("publishedStoryId")
    REFERENCES "stories"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "media_assets"
    ADD CONSTRAINT "media_assets_fk_0"
    FOREIGN KEY("ownerUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "media_assets"
    ADD CONSTRAINT "media_assets_fk_1"
    FOREIGN KEY("contributionId")
    REFERENCES "contributions"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR yugmora
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yugmora', '20261219142722463', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219142722463', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
