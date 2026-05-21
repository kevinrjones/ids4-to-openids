BEGIN TRANSACTION;

DROP INDEX IF EXISTS "IX_IdentityResourceProperties_IdentityResourceId";
DROP INDEX IF EXISTS "IX_IdentityResourceClaims_IdentityResourceId";
DROP INDEX IF EXISTS "IX_ClientRedirectUris_ClientId";
DROP INDEX IF EXISTS "IX_ClientPostLogoutRedirectUris_ClientId";
DROP INDEX IF EXISTS "IX_ClientIdPRestrictions_ClientId";
DROP INDEX IF EXISTS "IX_ClientGrantTypes_ClientId";
DROP INDEX IF EXISTS "IX_ClientCorsOrigins_ClientId";
DROP INDEX IF EXISTS "IX_ClientClaims_ClientId";
DROP INDEX IF EXISTS "IX_ApiScopeProperties_ScopeId";
DROP INDEX IF EXISTS "IX_ApiScopeClaims_ScopeId";
DROP INDEX IF EXISTS "IX_ApiResourceScopes_ApiResourceId";
DROP INDEX IF EXISTS "IX_ApiResourceProperties_ApiResourceId";
DROP INDEX IF EXISTS "IX_ApiResourceClaims_ApiResourceId";

ALTER TABLE "Clients" ADD COLUMN "CibaLifetime" INTEGER NULL;
ALTER TABLE "Clients" ADD COLUMN "CoordinateLifetimeWithUserSession" INTEGER NULL;
ALTER TABLE "Clients" ADD COLUMN "DPoPClockSkew" TEXT NOT NULL DEFAULT '00:00:00';
ALTER TABLE "Clients" ADD COLUMN "DPoPValidationMode" INTEGER NOT NULL DEFAULT 0;
ALTER TABLE "Clients" ADD COLUMN "InitiateLoginUri" TEXT NULL;
ALTER TABLE "Clients" ADD COLUMN "PollingInterval" INTEGER NULL;
ALTER TABLE "Clients" ADD COLUMN "PushedAuthorizationLifetime" INTEGER NULL;
ALTER TABLE "Clients" ADD COLUMN "RequireDPoP" INTEGER NOT NULL DEFAULT 0;
ALTER TABLE "Clients" ADD COLUMN "RequirePushedAuthorization" INTEGER NOT NULL DEFAULT 0;

-- SQLite does not support ALTER COLUMN directly.
-- These SQL Server statements were omitted:
-- ALTER TABLE [ClientRedirectUris] ALTER COLUMN [RedirectUri] nvarchar(400) NOT NULL;
-- ALTER TABLE [ClientPostLogoutRedirectUris] ALTER COLUMN [PostLogoutRedirectUri] nvarchar(400) NOT NULL;
--
-- If those columns must be changed in SQLite, the table needs to be rebuilt.

ALTER TABLE "ApiScopes" ADD COLUMN "Created" TEXT NOT NULL DEFAULT '0001-01-01T00:00:00.0000000';
ALTER TABLE "ApiScopes" ADD COLUMN "LastAccessed" TEXT NULL;
ALTER TABLE "ApiScopes" ADD COLUMN "NonEditable" INTEGER NOT NULL DEFAULT 0;
ALTER TABLE "ApiScopes" ADD COLUMN "Updated" TEXT NULL;

ALTER TABLE "ApiResources" ADD COLUMN "RequireResourceIndicator" INTEGER NOT NULL DEFAULT 0;

CREATE TABLE "IdentityProviders" (
                                     "Id" INTEGER NOT NULL CONSTRAINT "PK_IdentityProviders" PRIMARY KEY AUTOINCREMENT,
                                     "Scheme" TEXT NOT NULL,
                                     "DisplayName" TEXT NULL,
                                     "Enabled" INTEGER NOT NULL,
                                     "Type" TEXT NOT NULL,
                                     "Properties" TEXT NULL,
                                     "Created" TEXT NOT NULL,
                                     "LastAccessed" TEXT NULL,
                                     "NonEditable" INTEGER NOT NULL,
                                     "Updated" TEXT NULL
);

CREATE UNIQUE INDEX "IX_IdentityResourceProperties_IdentityResourceId_Key"
    ON "IdentityResourceProperties" ("IdentityResourceId", "Key");

CREATE UNIQUE INDEX "IX_IdentityResourceClaims_IdentityResourceId_Type"
    ON "IdentityResourceClaims" ("IdentityResourceId", "Type");

CREATE UNIQUE INDEX "IX_ClientRedirectUris_ClientId_RedirectUri"
    ON "ClientRedirectUris" ("ClientId", "RedirectUri");

CREATE UNIQUE INDEX "IX_ClientPostLogoutRedirectUris_ClientId_PostLogoutRedirectUri"
    ON "ClientPostLogoutRedirectUris" ("ClientId", "PostLogoutRedirectUri");

CREATE UNIQUE INDEX "IX_ClientIdPRestrictions_ClientId_Provider"
    ON "ClientIdPRestrictions" ("ClientId", "Provider");

CREATE UNIQUE INDEX "IX_ClientGrantTypes_ClientId_GrantType"
    ON "ClientGrantTypes" ("ClientId", "GrantType");

CREATE UNIQUE INDEX "IX_ClientCorsOrigins_ClientId_Origin"
    ON "ClientCorsOrigins" ("ClientId", "Origin");

CREATE UNIQUE INDEX "IX_ClientClaims_ClientId_Type_Value"
    ON "ClientClaims" ("ClientId", "Type", "Value");

CREATE UNIQUE INDEX "IX_ApiScopeProperties_ScopeId_Key"
    ON "ApiScopeProperties" ("ScopeId", "Key");

CREATE UNIQUE INDEX "IX_ApiScopeClaims_ScopeId_Type"
    ON "ApiScopeClaims" ("ScopeId", "Type");

CREATE UNIQUE INDEX "IX_ApiResourceScopes_ApiResourceId_Scope"
    ON "ApiResourceScopes" ("ApiResourceId", "Scope");

CREATE UNIQUE INDEX "IX_ApiResourceProperties_ApiResourceId_Key"
    ON "ApiResourceProperties" ("ApiResourceId", "Key");

CREATE UNIQUE INDEX "IX_ApiResourceClaims_ApiResourceId_Type"
    ON "ApiResourceClaims" ("ApiResourceId", "Type");

INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
VALUES ('20260521083539_Configuration_to_OpenIdS', '10.0.7');

COMMIT;