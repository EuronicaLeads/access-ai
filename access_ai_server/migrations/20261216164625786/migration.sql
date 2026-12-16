BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "simplification" (
    "id" bigserial PRIMARY KEY,
    "originalText" text NOT NULL,
    "simplifiedSummary" text NOT NULL,
    "actionSteps" text NOT NULL,
    "language" text NOT NULL,
    "category" text NOT NULL,
    "readingLevel" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR access_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('access_ai', '20261216164625786', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216164625786', "timestamp" = now();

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
