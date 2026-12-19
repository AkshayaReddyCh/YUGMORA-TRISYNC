BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "moderation_records" (
    "id" bigserial PRIMARY KEY,
    "contributionId" bigint NOT NULL,
    "moderatorUserId" uuid NOT NULL,
    "action" text NOT NULL,
    "previousStatus" text NOT NULL,
    "newStatus" text NOT NULL,
    "assignedCredibilityLabel" text,
    "publishedStoryId" bigint,
    "reason" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "moderation_records_contribution_created_idx" ON "moderation_records" USING btree ("contributionId", "createdAt");
CREATE INDEX "moderation_records_moderator_idx" ON "moderation_records" USING btree ("moderatorUserId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "moderation_records"
    ADD CONSTRAINT "moderation_records_fk_0"
    FOREIGN KEY("contributionId")
    REFERENCES "contributions"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "moderation_records"
    ADD CONSTRAINT "moderation_records_fk_1"
    FOREIGN KEY("moderatorUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "moderation_records"
    ADD CONSTRAINT "moderation_records_fk_2"
    FOREIGN KEY("publishedStoryId")
    REFERENCES "stories"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR yugmora
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yugmora', '20261219150207789', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219150207789', "timestamp" = now();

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
