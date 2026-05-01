using Blazored.Toast;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using TaigaArsenal.Data;
using TaigaArsenal.Data.Context;
using TaigaArsenal.Data.Repositories;
using TaigaArsenal.Domain.Entities;
using TaigaArsenal.Services.Implementations;
using TaigaArsenal.Services.Interfaces;
using TaigaArsenal.Web.Components;

var builder = WebApplication.CreateBuilder(args);

// ── Database (PostgreSQL) ──────────────────────────────────────────────────
var conn = builder.Configuration.GetConnectionString("Default")
           ?? throw new InvalidOperationException("Connection string 'Default' not found.");
builder.Services.AddDbContext<AppDbContext>(opt => opt.UseNpgsql(conn));

// ── Identity ──────────────────────────────────────────────────────────────
builder.Services.AddIdentity<ApplicationUser, IdentityRole>(opt =>
{
    opt.Password.RequireDigit           = true;
    opt.Password.RequiredLength         = 6;
    opt.Password.RequireNonAlphanumeric = false;
    opt.Password.RequireUppercase       = true;
    opt.SignIn.RequireConfirmedEmail     = false;
})
.AddEntityFrameworkStores<AppDbContext>()
.AddDefaultTokenProviders();

builder.Services.ConfigureApplicationCookie(o =>
{
    o.LoginPath         = "/account/login";
    o.LogoutPath        = "/account/logout";
    o.AccessDeniedPath  = "/access-denied";
    o.Cookie.SameSite   = SameSiteMode.Lax;
    o.Cookie.SecurePolicy = CookieSecurePolicy.None; // HTTP для локальной разработки
});

// ── DI ────────────────────────────────────────────────────────────────────
builder.Services.AddScoped(typeof(IRepository<>), typeof(Repository<>));
builder.Services.AddScoped<IProductService, ProductService>();
builder.Services.AddScoped<ICartService,    CartService>();
builder.Services.AddScoped<IOrderService,   OrderService>();
builder.Services.AddScoped<ILicenseService, LicenseService>();
builder.Services.AddScoped<ISupportService, SupportService>();

// ── Blazor ────────────────────────────────────────────────────────────────
builder.Services.AddRazorComponents().AddInteractiveServerComponents();
builder.Services.AddCascadingAuthenticationState();
builder.Services.AddBlazoredToast();
builder.Services.AddControllersWithViews();
builder.Services.AddAntiforgery();

var app = builder.Build();

// Показываем детальные ошибки всегда (для разработки)
app.UseDeveloperExceptionPage();

// НЕ редиректим на HTTPS — работаем по HTTP локально
// app.UseHttpsRedirection();

app.UseStaticFiles();
app.UseRouting();
app.UseAuthentication();
app.UseAuthorization();
app.UseAntiforgery();

app.MapRazorComponents<App>().AddInteractiveServerRenderMode();
app.MapControllers();

// ── Seed ──────────────────────────────────────────────────────────────────
using (var scope = app.Services.CreateScope())
{
    var db = scope.ServiceProvider.GetRequiredService<AppDbContext>();
    var um = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
    var rm = scope.ServiceProvider.GetRequiredService<RoleManager<IdentityRole>>();
    await DbSeeder.SeedAsync(db, um, rm);
}

app.Run();
