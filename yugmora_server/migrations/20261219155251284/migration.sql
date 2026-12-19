BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "places" ADD COLUMN "externalGooglePlaceId" text;
CREATE UNIQUE INDEX "places_google_place_id_unique_idx" ON "places" USING btree ("externalGooglePlaceId");

--
-- MIGRATION VERSION FOR yugmora
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yugmora', '20261219155251284', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219155251284', "timestamp" = now();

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
