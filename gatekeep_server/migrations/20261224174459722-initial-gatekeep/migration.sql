BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "action_request" (
    "id" bigserial PRIMARY KEY,
    "agentName" text NOT NULL,
    "toolName" text NOT NULL,
    "payloadJson" text NOT NULL,
    "humanSummary" text NOT NULL,
    "matchedPolicyName" text,
    "riskScore" bigint NOT NULL DEFAULT 0,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "decidedAt" timestamp without time zone,
    "decidedBy" text,
    "decisionReason" text,
    "isSimulated" boolean NOT NULL DEFAULT false
);

-- Indexes
CREATE INDEX "action_request_status_idx" ON "action_request" USING btree ("status");
CREATE INDEX "action_request_agent_idx" ON "action_request" USING btree ("agentName");
CREATE INDEX "action_request_created_idx" ON "action_request" USING btree ("createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "agent_key" (
    "id" bigserial PRIMARY KEY,
    "agentName" text NOT NULL,
    "keyPrefix" text NOT NULL,
    "keyHash" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone,
    "isActive" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "agent_key_hash_unique_idx" ON "agent_key" USING btree ("keyHash");
CREATE INDEX "agent_key_name_idx" ON "agent_key" USING btree ("agentName");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "audit_entry" (
    "id" bigserial PRIMARY KEY,
    "requestId" bigint NOT NULL,
    "eventType" text NOT NULL,
    "actor" text NOT NULL,
    "detailJson" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "previousHash" text NOT NULL,
    "entryHash" text NOT NULL
);

-- Indexes
CREATE INDEX "audit_entry_request_idx" ON "audit_entry" USING btree ("requestId");
CREATE INDEX "audit_entry_timestamp_idx" ON "audit_entry" USING btree ("timestamp");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "policy" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text NOT NULL DEFAULT ''::text,
    "toolPattern" text NOT NULL,
    "matchKeywords" text NOT NULL DEFAULT ''::text,
    "amountThreshold" double precision,
    "decision" text NOT NULL,
    "riskLevel" bigint NOT NULL DEFAULT 50,
    "timeoutSeconds" bigint NOT NULL DEFAULT 45,
    "priority" bigint NOT NULL DEFAULT 100,
    "isEnabled" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "policy_priority_idx" ON "policy" USING btree ("priority");
CREATE INDEX "policy_enabled_idx" ON "policy" USING btree ("isEnabled");


--
-- MIGRATION VERSION FOR gatekeep
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('gatekeep', '20261224174459722-initial-gatekeep', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224174459722-initial-gatekeep', "timestamp" = now();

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
