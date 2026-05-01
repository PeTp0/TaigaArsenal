using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using TaigaArsenal.Domain.Entities;

namespace TaigaArsenal.Web.Controllers;

/// <summary>
/// Handles auth outside the Blazor circuit.
/// Cookie ops (SignIn/SignOut) must happen here — inside Blazor the HTTP
/// response has already started and headers are read-only.
/// </summary>
[Route("auth")]
[IgnoreAntiforgeryToken]   // Plain HTML forms don't send AntiforgeryToken
public class AccountController : Controller
{
    private readonly SignInManager<ApplicationUser> _signIn;
    private readonly UserManager<ApplicationUser>   _users;

    public AccountController(
        SignInManager<ApplicationUser> signIn,
        UserManager<ApplicationUser>   users)
    {
        _signIn = signIn;
        _users  = users;
    }

    // POST /auth/login
    // логин — проверяем пароль через identity, устанавливаем cookie
    [HttpPost("login")]
    public async Task<IActionResult> Login(
        [FromForm] string email,
        [FromForm] string password,
        [FromForm] string? returnUrl)
    {
        var user = await _users.FindByEmailAsync(email ?? "");
        if (user == null || user.IsBlocked)
            return Redirect($"/account/login?error=notfound&returnUrl={Uri.EscapeDataString(returnUrl ?? "/")}");

        var result = await _signIn.PasswordSignInAsync(email ?? "", password, false, false);
        if (result.Succeeded)
            return Redirect(string.IsNullOrEmpty(returnUrl) ? "/" : returnUrl);

        return Redirect($"/account/login?error=wrongpwd&returnUrl={Uri.EscapeDataString(returnUrl ?? "/")}");
    }

    // POST /auth/register
    // регистрация — создаём пользователя, назначаем роль "User" по умолчанию
    [HttpPost("register")]
    public async Task<IActionResult> Register(
        [FromForm] string firstName,
        [FromForm] string lastName,
        [FromForm] string email,
        [FromForm] string password,
        [FromForm] string confirm)
    {
        if (password != confirm)
            return Redirect("/account/register?error=Пароли+не+совпадают");

        var existing = await _users.FindByEmailAsync(email ?? "");
        if (existing != null)
            return Redirect("/account/register?error=Этот+email+уже+зарегистрирован");

        var user = new ApplicationUser
        {
            UserName       = email,
            Email          = email,
            FirstName      = firstName ?? "",
            LastName       = lastName  ?? "",
            EmailConfirmed = true
        };

        var result = await _users.CreateAsync(user, password);
        if (!result.Succeeded)
        {
            var msg = Uri.EscapeDataString(
                string.Join(". ", result.Errors.Select(e => e.Description)));
            return Redirect($"/account/register?error={msg}");
        }

        await _users.AddToRoleAsync(user, "User");
        await _signIn.SignInAsync(user, isPersistent: false);
        return Redirect("/");
    }

    // GET /auth/logout
    // выход — очищаем cookie и редиректим на главную
    [HttpGet("logout")]
    public async Task<IActionResult> Logout()
    {
        await _signIn.SignOutAsync();
        return Redirect("/");
    }
}
