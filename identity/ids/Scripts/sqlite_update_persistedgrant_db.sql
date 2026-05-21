BEGIN TRANSACTION;

-- SQLite does not support DROP CONSTRAINT or ALTER COLUMN directly.
-- The original SQL Server migration changes the PersistedGrants primary key
-- and alters the Key column. In SQLite, this requires rebuilding the table.

CREATE TABLE "PersistedGrants_new" (
                                       "Id" INTEGER NOT NULL CONSTRAINT "PK_PersistedGrants" PRIMARY KEY AUTOINCREMENT,
                                       "Key" TEXT NULL,
                                       "Type" TEXT NULL,
                                       "SubjectId" TEXT NULL,
                                       "SessionId" TEXT NULL,
                                       "ClientId" TEXT NOT NULL,
                                       "Description" TEXT NULL,
                                       "CreationTime" TEXT NOT NULL,
                                       "Expiration" TEXT NULL,
                                       "ConsumedTime" TEXT NULL,
                                       "Data" TEXT NOT NULL
);

INSERT INTO "PersistedGrants_new" (
    "Key",
    "Type",
    "SubjectId",
    "SessionId",
    "ClientId",
    "Description",
    "CreationTime",
    "Expiration",
    "ConsumedTime",
    "Data"
)
SELECT
    "Key",
    "Type",
    "SubjectId",
    "SessionId",
    "ClientId",
    "Description",
    "CreationTime",
    "Expiration",
    "ConsumedTime",
    "Data"
FROM "PersistedGrants";

DROP TABLE "PersistedGrants";

ALTER TABLE "PersistedGrants_new" RENAME TO "PersistedGrants";

CREATE TABLE "Keys" (
                        "Id" TEXT NOT NULL CONSTRAINT "PK_Keys" PRIMARY KEY,
                        "Version" INTEGER NOT NULL,
                        "Use" TEXT NULL,
                        "DataProtected" INTEGER NOT NULL,
                        "Algorithm" TEXT NOT NULL,
                        "IsX509Certificate" INTEGER NOT NULL,
                        "Data" TEXT NOT NULL,
                        "Created" TEXT NOT NULL
);

CREATE TABLE "PushedAuthorizationRequests" (
                                               "Id" INTEGER NOT NULL CONSTRAINT "PK_PushedAuthorizationRequests" PRIMARY KEY AUTOINCREMENT,
                                               "ReferenceHashValue" TEXT NOT NULL,
                                               "Created" TEXT NOT NULL,
                                               "Parameters" TEXT NOT NULL
);

CREATE TABLE "ServerSideSessions" (
                                      "Id" INTEGER NOT NULL CONSTRAINT "PK_ServerSideSessions" PRIMARY KEY AUTOINCREMENT,
                                      "Key" TEXT NOT NULL,
                                      "Scheme" TEXT NOT NULL,
                                      "SubjectId" TEXT NOT NULL,
                                      "SessionId" TEXT NULL,
                                      "DisplayName" TEXT NULL,
                                      "Created" TEXT NOT NULL,
                                      "Renewed" TEXT NOT NULL,
                                      "Expires" TEXT NULL,
                                      "Data" TEXT NOT NULL
);

CREATE INDEX "IX_PersistedGrants_ConsumedTime"
    ON "PersistedGrants" ("ConsumedTime");

CREATE UNIQUE INDEX "IX_PersistedGrants_Key"
    ON "PersistedGrants" ("Key")
    WHERE "Key" IS NOT NULL;

INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
VALUES ('20260521083533_Grants_to_OpenIdS', '10.0.7');

COMMIT;