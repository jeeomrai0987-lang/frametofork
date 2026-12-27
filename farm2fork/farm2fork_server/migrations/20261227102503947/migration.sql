BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "devices" (
    "id" bigserial PRIMARY KEY,
    "deviceId" text NOT NULL,
    "name" text NOT NULL,
    "location" text NOT NULL,
    "apiKeyHash" text,
    "status" text NOT NULL,
    "lastSeen" timestamp without time zone,
    "battery" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "devices_device_id_idx" ON "devices" USING btree ("deviceId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "f2f_users" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text,
    "role" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "f2f_users_email_idx" ON "f2f_users" USING btree ("email");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ledger_entries" (
    "id" bigserial PRIMARY KEY,
    "sequence" bigint NOT NULL,
    "recordId" bigint NOT NULL,
    "deviceId" text NOT NULL,
    "recordedAt" timestamp without time zone NOT NULL,
    "payloadHash" text NOT NULL,
    "previousHash" text NOT NULL,
    "hash" text NOT NULL,
    "algorithm" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "ledger_entries_sequence_idx" ON "ledger_entries" USING btree ("sequence");
CREATE UNIQUE INDEX "ledger_entries_hash_idx" ON "ledger_entries" USING btree ("hash");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "readings" (
    "id" bigserial PRIMARY KEY,
    "deviceId" text NOT NULL,
    "temperature" double precision NOT NULL,
    "humidity" double precision NOT NULL,
    "ethylene" double precision NOT NULL,
    "latitude" double precision,
    "longitude" double precision,
    "recordedAt" timestamp without time zone NOT NULL,
    "receivedAt" timestamp without time zone NOT NULL,
    "alert" boolean NOT NULL,
    "encryptedPayload" text,
    "ledgerHash" text
);

-- Indexes
CREATE INDEX "readings_device_recorded_idx" ON "readings" USING btree ("deviceId", "recordedAt");


--
-- MIGRATION VERSION FOR farm2fork
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('farm2fork', '20261227102503947', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261227102503947', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
