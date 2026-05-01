-- ============================================================
-- ТАЙГА — Охотничий арсенал
-- Полная схема базы данных (ASP.NET Identity + домен)
-- Запускать: psql -U taiga -d taiga_db -f schema.sql
-- ============================================================

-- ASP.NET Identity tables
CREATE TABLE IF NOT EXISTS "AspNetRoles" (
    "Id"               text NOT NULL PRIMARY KEY,
    "Name"             character varying(256),
    "NormalizedName"   character varying(256),
    "ConcurrencyStamp" text
);
CREATE UNIQUE INDEX IF NOT EXISTS "RoleNameIndex" ON "AspNetRoles" ("NormalizedName")
    WHERE "NormalizedName" IS NOT NULL;

CREATE TABLE IF NOT EXISTS "AspNetUsers" (
    "Id"                   text NOT NULL PRIMARY KEY,
    "FirstName"            text NOT NULL DEFAULT '',
    "LastName"             text NOT NULL DEFAULT '',
    "IsBlocked"            boolean NOT NULL DEFAULT false,
    "CreatedAt"            timestamp with time zone NOT NULL DEFAULT now(),
    "UserName"             character varying(256),
    "NormalizedUserName"   character varying(256),
    "Email"                character varying(256),
    "NormalizedEmail"      character varying(256),
    "EmailConfirmed"       boolean NOT NULL,
    "PasswordHash"         text,
    "SecurityStamp"        text,
    "ConcurrencyStamp"     text,
    "PhoneNumber"          text,
    "PhoneNumberConfirmed" boolean NOT NULL,
    "TwoFactorEnabled"     boolean NOT NULL,
    "LockoutEnd"           timestamp with time zone,
    "LockoutEnabled"       boolean NOT NULL,
    "AccessFailedCount"    integer NOT NULL
);
CREATE UNIQUE INDEX IF NOT EXISTS "UserNameIndex"  ON "AspNetUsers" ("NormalizedUserName")  WHERE "NormalizedUserName" IS NOT NULL;
CREATE        INDEX IF NOT EXISTS "EmailIndex"     ON "AspNetUsers" ("NormalizedEmail")      WHERE "NormalizedEmail"    IS NOT NULL;

CREATE TABLE IF NOT EXISTS "AspNetUserClaims" (
    "Id"         serial PRIMARY KEY,
    "UserId"     text NOT NULL REFERENCES "AspNetUsers"("Id") ON DELETE CASCADE,
    "ClaimType"  text,
    "ClaimValue" text
);
CREATE INDEX IF NOT EXISTS "IX_AspNetUserClaims_UserId" ON "AspNetUserClaims"("UserId");

CREATE TABLE IF NOT EXISTS "AspNetUserLogins" (
    "LoginProvider"       text NOT NULL,
    "ProviderKey"         text NOT NULL,
    "ProviderDisplayName" text,
    "UserId"              text NOT NULL REFERENCES "AspNetUsers"("Id") ON DELETE CASCADE,
    PRIMARY KEY ("LoginProvider","ProviderKey")
);
CREATE INDEX IF NOT EXISTS "IX_AspNetUserLogins_UserId" ON "AspNetUserLogins"("UserId");

CREATE TABLE IF NOT EXISTS "AspNetUserTokens" (
    "UserId"        text NOT NULL REFERENCES "AspNetUsers"("Id") ON DELETE CASCADE,
    "LoginProvider" text NOT NULL,
    "Name"          text NOT NULL,
    "Value"         text,
    PRIMARY KEY ("UserId","LoginProvider","Name")
);

CREATE TABLE IF NOT EXISTS "AspNetRoleClaims" (
    "Id"         serial PRIMARY KEY,
    "RoleId"     text NOT NULL REFERENCES "AspNetRoles"("Id") ON DELETE CASCADE,
    "ClaimType"  text,
    "ClaimValue" text
);
CREATE INDEX IF NOT EXISTS "IX_AspNetRoleClaims_RoleId" ON "AspNetRoleClaims"("RoleId");

CREATE TABLE IF NOT EXISTS "AspNetUserRoles" (
    "UserId" text NOT NULL REFERENCES "AspNetUsers"("Id") ON DELETE CASCADE,
    "RoleId" text NOT NULL REFERENCES "AspNetRoles"("Id") ON DELETE CASCADE,
    PRIMARY KEY ("UserId","RoleId")
);
CREATE INDEX IF NOT EXISTS "IX_AspNetUserRoles_RoleId" ON "AspNetUserRoles"("RoleId");

-- Domain tables
CREATE TABLE IF NOT EXISTS "Categories" (
    "Id"        serial PRIMARY KEY,
    "Name"      character varying(100) NOT NULL,
    "Slug"      character varying(100) NOT NULL,
    "IconEmoji" text,
    "ParentId"  integer REFERENCES "Categories"("Id") ON DELETE RESTRICT
);
CREATE UNIQUE INDEX IF NOT EXISTS "IX_Categories_Slug" ON "Categories"("Slug");

CREATE TABLE IF NOT EXISTS "Products" (
    "Id"              serial PRIMARY KEY,
    "Name"            character varying(200) NOT NULL,
    "Brand"           character varying(100) NOT NULL,
    "Description"     text NOT NULL DEFAULT '',
    "Price"           numeric(18,2) NOT NULL,
    "OldPrice"        numeric(18,2),
    "Stock"           integer NOT NULL DEFAULT 0,
    "ImageUrl"        text,
    "ImageEmoji"      text DEFAULT '📦',
    "RequiresLicense" boolean NOT NULL DEFAULT false,
    "IsActive"        boolean NOT NULL DEFAULT true,
    "Caliber"         text,
    "BarrelLength"    text,
    "Country"         text,
    "CreatedAt"       timestamp with time zone NOT NULL DEFAULT now(),
    "CategoryId"      integer NOT NULL REFERENCES "Categories"("Id") ON DELETE RESTRICT
);
CREATE INDEX IF NOT EXISTS "IX_Products_CategoryId" ON "Products"("CategoryId");
CREATE INDEX IF NOT EXISTS "IX_Products_IsActive"   ON "Products"("IsActive");

CREATE TABLE IF NOT EXISTS "ProductCharacteristics" (
    "Id"        serial PRIMARY KEY,
    "Key"       character varying(100) NOT NULL,
    "Value"     character varying(500) NOT NULL,
    "ProductId" integer NOT NULL REFERENCES "Products"("Id") ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS "Carts" (
    "Id"     serial PRIMARY KEY,
    "UserId" text NOT NULL UNIQUE REFERENCES "AspNetUsers"("Id") ON DELETE CASCADE
);
CREATE UNIQUE INDEX IF NOT EXISTS "IX_Carts_UserId" ON "Carts"("UserId");

CREATE TABLE IF NOT EXISTS "CartItems" (
    "Id"        serial PRIMARY KEY,
    "CartId"    integer NOT NULL REFERENCES "Carts"("Id") ON DELETE CASCADE,
    "ProductId" integer NOT NULL REFERENCES "Products"("Id") ON DELETE RESTRICT,
    "Quantity"  integer NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS "Orders" (
    "Id"          serial PRIMARY KEY,
    "UserId"      text NOT NULL REFERENCES "AspNetUsers"("Id") ON DELETE RESTRICT,
    "Status"      integer NOT NULL DEFAULT 0,
    "Address"     character varying(500) NOT NULL,
    "Phone"       character varying(30) NOT NULL,
    "Comment"     text,
    "TotalAmount" numeric(18,2) NOT NULL,
    "CreatedAt"   timestamp with time zone NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS "IX_Orders_UserId" ON "Orders"("UserId");
CREATE INDEX IF NOT EXISTS "IX_Orders_Status" ON "Orders"("Status");

CREATE TABLE IF NOT EXISTS "OrderItems" (
    "Id"        serial PRIMARY KEY,
    "OrderId"   integer NOT NULL REFERENCES "Orders"("Id") ON DELETE CASCADE,
    "ProductId" integer NOT NULL REFERENCES "Products"("Id") ON DELETE RESTRICT,
    "Quantity"  integer NOT NULL,
    "UnitPrice" numeric(18,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS "LicenseRequests" (
    "Id"             serial PRIMARY KEY,
    "UserId"         text NOT NULL REFERENCES "AspNetUsers"("Id") ON DELETE CASCADE,
    "ProductId"      integer NOT NULL REFERENCES "Products"("Id") ON DELETE RESTRICT,
    "FullName"       character varying(200) NOT NULL,
    "PassportSeries" character varying(10) NOT NULL,
    "PassportNumber" character varying(20) NOT NULL,
    "Address"        character varying(500) NOT NULL,
    "DocumentPath"   text,
    "Status"         integer NOT NULL DEFAULT 0,
    "AdminComment"   text,
    "CreatedAt"      timestamp with time zone NOT NULL DEFAULT now(),
    "ReviewedAt"     timestamp with time zone
);
CREATE INDEX IF NOT EXISTS "IX_LicenseRequests_Status" ON "LicenseRequests"("Status");
CREATE INDEX IF NOT EXISTS "IX_LicenseRequests_UserId" ON "LicenseRequests"("UserId");

CREATE TABLE IF NOT EXISTS "SupportTickets" (
    "Id"        serial PRIMARY KEY,
    "UserId"    text NOT NULL REFERENCES "AspNetUsers"("Id") ON DELETE CASCADE,
    "Subject"   character varying(300) NOT NULL,
    "Status"    integer NOT NULL DEFAULT 0,
    "CreatedAt" timestamp with time zone NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS "IX_SupportTickets_Status" ON "SupportTickets"("Status");

CREATE TABLE IF NOT EXISTS "SupportMessages" (
    "Id"         serial PRIMARY KEY,
    "TicketId"   integer NOT NULL REFERENCES "SupportTickets"("Id") ON DELETE CASCADE,
    "AuthorId"   text NOT NULL,
    "AuthorName" character varying(200) NOT NULL,
    "Body"       character varying(4000) NOT NULL,
    "IsStaff"    boolean NOT NULL DEFAULT false,
    "CreatedAt"  timestamp with time zone NOT NULL DEFAULT now()
);

-- EF Core migrations history table (prevents EF from complaining)
CREATE TABLE IF NOT EXISTS "__EFMigrationsHistory" (
    "MigrationId"    character varying(150) NOT NULL PRIMARY KEY,
    "ProductVersion" character varying(32)  NOT NULL
);

SELECT 'Schema created successfully!' AS result;
