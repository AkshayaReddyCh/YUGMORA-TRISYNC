BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "media_assets" ADD COLUMN "storyId" bigint;
CREATE INDEX "media_assets_story_id_idx" ON "media_assets" USING btree ("storyId");
--
-- ACTION CREATE TABLE
--
CREATE TABLE "saved_stories" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "storyId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "saved_stories_user_story_unique_idx" ON "saved_stories" USING btree ("userId", "storyId");
CREATE INDEX "saved_stories_user_created_idx" ON "saved_stories" USING btree ("userId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "story_sources" (
    "id" bigserial PRIMARY KEY,
    "storyId" bigint NOT NULL,
    "contributionEvidenceId" bigint,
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
CREATE INDEX "story_sources_story_id_idx" ON "story_sources" USING btree ("storyId");
CREATE UNIQUE INDEX "story_sources_story_evidence_unique_idx" ON "story_sources" USING btree ("storyId", "contributionEvidenceId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "media_assets"
    ADD CONSTRAINT "media_assets_fk_2"
    FOREIGN KEY("storyId")
    REFERENCES "stories"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "saved_stories"
    ADD CONSTRAINT "saved_stories_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "saved_stories"
    ADD CONSTRAINT "saved_stories_fk_1"
    FOREIGN KEY("storyId")
    REFERENCES "stories"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "story_sources"
    ADD CONSTRAINT "story_sources_fk_0"
    FOREIGN KEY("storyId")
    REFERENCES "stories"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "story_sources"
    ADD CONSTRAINT "story_sources_fk_1"
    FOREIGN KEY("contributionEvidenceId")
    REFERENCES "contribution_evidence"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "story_sources"
    ADD CONSTRAINT "story_sources_fk_2"
    FOREIGN KEY("mediaAssetId")
    REFERENCES "media_assets"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR yugmora
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yugmora', '20261219154022435', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219154022435', "timestamp" = now();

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
