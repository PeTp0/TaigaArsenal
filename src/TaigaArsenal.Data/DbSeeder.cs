using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Npgsql;
using TaigaArsenal.Data.Context;
using TaigaArsenal.Domain.Entities;

namespace TaigaArsenal.Data;

public static class DbSeeder
{
    // точка входа — вызывается один раз при старте из Program.cs
    public static async Task SeedAsync(
        AppDbContext db,
        UserManager<ApplicationUser> um,
        RoleManager<IdentityRole> rm)
    {
        // ── Шаг 1: создать схему через прямой SQL ──────────────────────────
        // Используем прямое соединение, чтобы избежать проблем с EF/Identity
        var conn = db.Database.GetDbConnection();
        await conn.OpenAsync();
        await using var cmd = conn.CreateCommand();
        cmd.CommandText = GetSchemaSql();
        await cmd.ExecuteNonQueryAsync();
        await conn.CloseAsync();

        // ── Шаг 2: роли ───────────────────────────────────────────────────
        foreach (var role in new[] { "Admin", "Consultant", "Support", "User" })
            if (!await db.Roles.AnyAsync(r => r.Name == role))
                await rm.CreateAsync(new IdentityRole(role));

        // ── Шаг 3: пользователи ───────────────────────────────────────────
        await EnsureUser(um, "admin@taiga.ru",      "Admin123!",      "Admin",      "Главный",   "Администратор");
        await EnsureUser(um, "consultant@taiga.ru", "Consultant123!", "Consultant", "Александр", "Консультант");
        await EnsureUser(um, "support@taiga.ru",    "Support123!",    "Support",    "Служба",    "Поддержки");
        await EnsureUser(um, "user@taiga.ru",       "User123!",       "User",       "Иван",      "Охотников");

        // ── Шаг 4: категории и товары (только при первом запуске) ─────────
        if (await db.Categories.AnyAsync()) return;

        var cats = new[]
        {
            new Category { Name="Гладкоствольное оружие", Slug="glatkostvol", IconEmoji="🔫" },
            new Category { Name="Нарезное оружие",         Slug="nareznoye",   IconEmoji="🎯" },
            new Category { Name="Патроны",                 Slug="patrony",     IconEmoji="💥" },
            new Category { Name="Оптика и прицелы",        Slug="optika",      IconEmoji="🔭" },
            new Category { Name="Снаряжение",              Slug="snaryazhenie",IconEmoji="🎒" },
            new Category { Name="Расходники и уход",       Slug="raskhodniki", IconEmoji="🧴" },
            new Category { Name="Мишени и стенды",         Slug="misheni",     IconEmoji="🎯" },
        };
        db.Categories.AddRange(cats);
        await db.SaveChangesAsync();

        var cd = cats.ToDictionary(c => c.Slug, c => c.Id);

        db.Products.AddRange(
            P("МЦ 21-12 Полуавтомат",          "МЦ / Тула",           cd["glatkostvol"], 54900,  null,   5, true,  "12×76",  "710 мм", "Россия",   "🔫"),
            P("Сайга-20С исп.01",               "Концерн Калашников",  cd["glatkostvol"], 42500,  null,   8, true,  "20×76",  "570 мм", "Россия",   "🔫"),
            P("ТОЗ-34 двустволка",              "ТОЗ",                 cd["glatkostvol"], 38700,  null,   3, true,  "12×70",  "660 мм", "Россия",   "🔫"),
            P("Beretta A400 Xtreme Plus",        "Beretta",             cd["glatkostvol"], 198000, null,   2, true,  "12×76",  "710 мм", "Италия",   "🔫"),
            P("Browning Bar MK3",                "Browning",            cd["nareznoye"],   189000, null,   2, true,  ".308 Win","530 мм","Бельгия",  "🎯"),
            P("Tikka T3x Hunter",                "Tikka",               cd["nareznoye"],   124000, null,   4, true,  "7×64",   "570 мм", "Финляндия","🎯"),
            P("Сайга-308 исп.61",               "Концерн Калашников",  cd["nareznoye"],   67500,  null,   6, true,  ".308 Win","520 мм","Россия",   "🎯"),
            P("Патроны 12/70 Дробь №3 · 25 шт","Феттер",              cd["patrony"],     890,    1050,  200, false, "12×70",  null,     "Германия", "💥"),
            P("Патроны 12/76 Картечь · 10 шт",  "Феттер",              cd["patrony"],     620,    null,  150, false, "12×76",  null,     "Германия", "💥"),
            P("7.62×39 FMJ 8г · 20 шт",         "Главпатрон",          cd["patrony"],     1240,   null,  120, false, "7.62×39",null,     "Россия",   "💥"),
            P(".308 Win SP 11.7г · 20 шт",       "Norma",               cd["patrony"],     3200,   null,   80, false, ".308 Win",null,    "Швеция",   "💥"),
            P("Прицел Dedal-314 4×32",           "Дедал",               cd["optika"],      18400,  null,   12, false, null,     null,     "Россия",   "🔭"),
            P("Leupold VX-3HD 3-9×40",           "Leupold",             cd["optika"],      52000,  58000,   6, false, null,     null,     "США",      "🔭"),
            P("Коллиматор Aimpoint Micro H-2",   "Aimpoint",            cd["optika"],      48000,  null,    8, false, null,     null,     "Швеция",   "🔭"),
            P("Чехол для ружья 130 см",          "Remington",           cd["snaryazhenie"],4800,   null,   20, false, null,     null,     "США",      "🎒"),
            P("Патронташ кожаный 12 мест",       "Тайга",               cd["snaryazhenie"],2200,   null,   30, false, null,     null,     "Россия",   "🎒"),
            P("Рюкзак охотничий 40 л",           "Tasmanian Tiger",     cd["snaryazhenie"],12800,  null,   15, false, null,     null,     "Германия", "🎒"),
            P("Масло оружейное Ballistol 500 мл","Ballistol",           cd["raskhodniki"], 980,    null,   50, false, null,     null,     "Германия", "🧴"),
            P("Набор для чистки 12 кал.",        "Stil Crin",           cd["raskhodniki"], 1450,   null,   35, false, null,     null,     "Италия",   "🧴"),
            P("Мишень силуэт кабана A1 · 10 шт","Targ",                cd["misheni"],     650,    null,  100, false, null,     null,     "Россия",   "🎯"),
            P("Стальная тарелка-гонг 20 см",     "Targ",                cd["misheni"],     3800,   null,   25, false, null,     null,     "Россия",   "🎯")
        );
        await db.SaveChangesAsync();
    }

    // Хелпер для создания Product
    static Product P(string name, string brand, int catId, decimal price,
        decimal? oldPrice, int stock, bool lic, string? cal, string? barrel, string? country, string emoji) =>
        new()
        {
            Name = name, Brand = brand, CategoryId = catId, Price = price,
            OldPrice = oldPrice, Stock = stock, RequiresLicense = lic,
            Caliber = cal, BarrelLength = barrel, Country = country,
            ImageEmoji = emoji, IsActive = true,
            Description = $"{name} — качественный товар для охоты."
        };

    static async Task EnsureUser(UserManager<ApplicationUser> um,
        string email, string password, string role, string first, string last)
    {
        if (await um.FindByEmailAsync(email) != null) return;
        var user = new ApplicationUser
        {
            UserName = email, Email = email, EmailConfirmed = true,
            FirstName = first, LastName = last
        };
        var r = await um.CreateAsync(user, password);
        if (r.Succeeded) await um.AddToRoleAsync(user, role);
    }

    // Полная схема БД — создаётся при первом запуске
    static string GetSchemaSql() => @"
CREATE TABLE IF NOT EXISTS ""AspNetRoles"" (
    ""Id""               text NOT NULL PRIMARY KEY,
    ""Name""             character varying(256),
    ""NormalizedName""   character varying(256),
    ""ConcurrencyStamp"" text
);
CREATE UNIQUE INDEX IF NOT EXISTS ""RoleNameIndex"" ON ""AspNetRoles"" (""NormalizedName"");

CREATE TABLE IF NOT EXISTS ""AspNetUsers"" (
    ""Id""                   text NOT NULL PRIMARY KEY,
    ""FirstName""            text NOT NULL DEFAULT '',
    ""LastName""             text NOT NULL DEFAULT '',
    ""IsBlocked""            boolean NOT NULL DEFAULT false,
    ""CreatedAt""            timestamptz NOT NULL DEFAULT NOW(),
    ""UserName""             character varying(256),
    ""NormalizedUserName""   character varying(256),
    ""Email""                character varying(256),
    ""NormalizedEmail""      character varying(256),
    ""EmailConfirmed""       boolean NOT NULL DEFAULT false,
    ""PasswordHash""         text,
    ""SecurityStamp""        text,
    ""ConcurrencyStamp""     text,
    ""PhoneNumber""          text,
    ""PhoneNumberConfirmed"" boolean NOT NULL DEFAULT false,
    ""TwoFactorEnabled""     boolean NOT NULL DEFAULT false,
    ""LockoutEnd""           timestamptz,
    ""LockoutEnabled""       boolean NOT NULL DEFAULT false,
    ""AccessFailedCount""    integer NOT NULL DEFAULT 0
);
CREATE UNIQUE INDEX IF NOT EXISTS ""UserNameIndex"" ON ""AspNetUsers"" (""NormalizedUserName"");
CREATE INDEX        IF NOT EXISTS ""EmailIndex""    ON ""AspNetUsers"" (""NormalizedEmail"");

CREATE TABLE IF NOT EXISTS ""AspNetRoleClaims"" (
    ""Id""         serial PRIMARY KEY,
    ""RoleId""     text NOT NULL REFERENCES ""AspNetRoles""(""Id"") ON DELETE CASCADE,
    ""ClaimType""  text,
    ""ClaimValue"" text
);

CREATE TABLE IF NOT EXISTS ""AspNetUserClaims"" (
    ""Id""         serial PRIMARY KEY,
    ""UserId""     text NOT NULL REFERENCES ""AspNetUsers""(""Id"") ON DELETE CASCADE,
    ""ClaimType""  text,
    ""ClaimValue"" text
);

CREATE TABLE IF NOT EXISTS ""AspNetUserLogins"" (
    ""LoginProvider""       text NOT NULL,
    ""ProviderKey""         text NOT NULL,
    ""ProviderDisplayName"" text,
    ""UserId""              text NOT NULL REFERENCES ""AspNetUsers""(""Id"") ON DELETE CASCADE,
    PRIMARY KEY (""LoginProvider"", ""ProviderKey"")
);

CREATE TABLE IF NOT EXISTS ""AspNetUserRoles"" (
    ""UserId"" text NOT NULL REFERENCES ""AspNetUsers""(""Id"") ON DELETE CASCADE,
    ""RoleId"" text NOT NULL REFERENCES ""AspNetRoles""(""Id"") ON DELETE CASCADE,
    PRIMARY KEY (""UserId"", ""RoleId"")
);

CREATE TABLE IF NOT EXISTS ""AspNetUserTokens"" (
    ""UserId""        text NOT NULL REFERENCES ""AspNetUsers""(""Id"") ON DELETE CASCADE,
    ""LoginProvider"" text NOT NULL,
    ""Name""          text NOT NULL,
    ""Value""         text,
    PRIMARY KEY (""UserId"", ""LoginProvider"", ""Name"")
);

CREATE TABLE IF NOT EXISTS ""Categories"" (
    ""Id""        serial PRIMARY KEY,
    ""Name""      character varying(100) NOT NULL,
    ""Slug""      character varying(100) NOT NULL,
    ""IconEmoji"" text,
    ""ParentId""  integer REFERENCES ""Categories""(""Id"") ON DELETE RESTRICT
);
CREATE UNIQUE INDEX IF NOT EXISTS ""IX_Categories_Slug"" ON ""Categories"" (""Slug"");

CREATE TABLE IF NOT EXISTS ""Products"" (
    ""Id""              serial PRIMARY KEY,
    ""Name""            character varying(200) NOT NULL,
    ""Brand""           character varying(100) NOT NULL,
    ""Description""     text NOT NULL DEFAULT '',
    ""Price""           numeric(18,2) NOT NULL,
    ""OldPrice""        numeric(18,2),
    ""Stock""           integer NOT NULL DEFAULT 0,
    ""ImageUrl""        text,
    ""ImageEmoji""      text DEFAULT '📦',
    ""RequiresLicense"" boolean NOT NULL DEFAULT false,
    ""IsActive""        boolean NOT NULL DEFAULT true,
    ""Caliber""         text,
    ""BarrelLength""    text,
    ""Country""         text,
    ""CreatedAt""       timestamptz NOT NULL DEFAULT NOW(),
    ""CategoryId""      integer NOT NULL REFERENCES ""Categories""(""Id"") ON DELETE RESTRICT
);
CREATE INDEX IF NOT EXISTS ""IX_Products_CategoryId"" ON ""Products"" (""CategoryId"");
CREATE INDEX IF NOT EXISTS ""IX_Products_IsActive""   ON ""Products"" (""IsActive"");

CREATE TABLE IF NOT EXISTS ""ProductCharacteristics"" (
    ""Id""        serial PRIMARY KEY,
    ""Key""       text NOT NULL,
    ""Value""     text NOT NULL,
    ""ProductId"" integer NOT NULL REFERENCES ""Products""(""Id"") ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS ""Carts"" (
    ""Id""     serial PRIMARY KEY,
    ""UserId"" text NOT NULL REFERENCES ""AspNetUsers""(""Id"") ON DELETE CASCADE
);
CREATE UNIQUE INDEX IF NOT EXISTS ""IX_Carts_UserId"" ON ""Carts"" (""UserId"");

CREATE TABLE IF NOT EXISTS ""CartItems"" (
    ""Id""        serial PRIMARY KEY,
    ""CartId""    integer NOT NULL REFERENCES ""Carts""(""Id"") ON DELETE CASCADE,
    ""ProductId"" integer NOT NULL REFERENCES ""Products""(""Id"") ON DELETE RESTRICT,
    ""Quantity""  integer NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS ""Orders"" (
    ""Id""          serial PRIMARY KEY,
    ""UserId""      text NOT NULL REFERENCES ""AspNetUsers""(""Id"") ON DELETE RESTRICT,
    ""Status""      integer NOT NULL DEFAULT 0,
    ""Address""     character varying(500) NOT NULL,
    ""Phone""       character varying(30) NOT NULL DEFAULT '',
    ""Comment""     text,
    ""TotalAmount"" numeric(18,2) NOT NULL,
    ""CreatedAt""   timestamptz NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS ""IX_Orders_UserId"" ON ""Orders"" (""UserId"");
CREATE INDEX IF NOT EXISTS ""IX_Orders_Status""  ON ""Orders"" (""Status"");

CREATE TABLE IF NOT EXISTS ""OrderItems"" (
    ""Id""        serial PRIMARY KEY,
    ""OrderId""   integer NOT NULL REFERENCES ""Orders""(""Id"") ON DELETE CASCADE,
    ""ProductId"" integer NOT NULL REFERENCES ""Products""(""Id"") ON DELETE RESTRICT,
    ""Quantity""  integer NOT NULL,
    ""UnitPrice"" numeric(18,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS ""LicenseRequests"" (
    ""Id""             serial PRIMARY KEY,
    ""UserId""         text NOT NULL REFERENCES ""AspNetUsers""(""Id"") ON DELETE CASCADE,
    ""ProductId""      integer NOT NULL REFERENCES ""Products""(""Id"") ON DELETE RESTRICT,
    ""FullName""       character varying(200) NOT NULL,
    ""PassportSeries"" character varying(10) NOT NULL,
    ""PassportNumber"" character varying(20) NOT NULL,
    ""Address""        character varying(500) NOT NULL,
    ""DocumentPath""   text,
    ""Status""         integer NOT NULL DEFAULT 0,
    ""AdminComment""   text,
    ""CreatedAt""      timestamptz NOT NULL DEFAULT NOW(),
    ""ReviewedAt""     timestamptz
);
CREATE INDEX IF NOT EXISTS ""IX_LicenseRequests_Status"" ON ""LicenseRequests"" (""Status"");
CREATE INDEX IF NOT EXISTS ""IX_LicenseRequests_UserId"" ON ""LicenseRequests"" (""UserId"");

CREATE TABLE IF NOT EXISTS ""SupportTickets"" (
    ""Id""        serial PRIMARY KEY,
    ""UserId""    text NOT NULL REFERENCES ""AspNetUsers""(""Id"") ON DELETE CASCADE,
    ""Subject""   character varying(300) NOT NULL,
    ""Status""    integer NOT NULL DEFAULT 0,
    ""CreatedAt"" timestamptz NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS ""IX_SupportTickets_Status"" ON ""SupportTickets"" (""Status"");

CREATE TABLE IF NOT EXISTS ""SupportMessages"" (
    ""Id""         serial PRIMARY KEY,
    ""TicketId""   integer NOT NULL REFERENCES ""SupportTickets""(""Id"") ON DELETE CASCADE,
    ""AuthorId""   text NOT NULL,
    ""AuthorName"" character varying(200) NOT NULL,
    ""Body""       character varying(4000) NOT NULL,
    ""IsStaff""    boolean NOT NULL DEFAULT false,
    ""CreatedAt""  timestamptz NOT NULL DEFAULT NOW()
);
";
}
