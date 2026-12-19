BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_roles" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "role" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "user_roles_user_id_idx" ON "user_roles" USING btree ("userId");
CREATE UNIQUE INDEX "user_roles_user_role_unique_idx" ON "user_roles" USING btree ("userId", "role");
CREATE INDEX "user_roles_role_idx" ON "user_roles" USING btree ("role");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "yugmora_user_profiles" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "preferredLanguage" text,
    "bio" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "yugmora_user_profiles_auth_user_idx" ON "yugmora_user_profiles" USING btree ("authUserId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_roles"
    ADD CONSTRAINT "user_roles_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "yugmora_user_profiles"
    ADD CONSTRAINT "yugmora_user_profiles_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR yugmora
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yugmora', '20261219122901196', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219122901196', "timestamp" = now();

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
