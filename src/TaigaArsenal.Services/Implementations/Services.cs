using Microsoft.EntityFrameworkCore;
using TaigaArsenal.Data.Context;
using TaigaArsenal.Domain.Entities;
using TaigaArsenal.Services.Interfaces;

namespace TaigaArsenal.Services.Implementations;

public class ProductService(AppDbContext db) : IProductService
{
    // получаем список товаров — можно фильтровать по категории и строке поиска
    public async Task<IReadOnlyList<Product>> GetAllAsync(int? categoryId = null, string? search = null, bool activeOnly = true)
    {
        var q = db.Products.Include(p => p.Category).AsQueryable();
        if (activeOnly) q = q.Where(p => p.IsActive);
        if (categoryId.HasValue) q = q.Where(p => p.CategoryId == categoryId.Value);
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(p => p.Name.Contains(search) || p.Brand.Contains(search) || (p.Caliber != null && p.Caliber.Contains(search)));
        return await q.OrderByDescending(p => p.CreatedAt).ToListAsync();
    }

    // один товар по id, грузим категорию сразу чтобы не было n+1 запросов
    public async Task<Product?> GetByIdAsync(int id) =>
        await db.Products.Include(p => p.Category).Include(p => p.Characteristics).FirstOrDefaultAsync(p => p.Id == id);

    // создаём новый товар, ef сам проставит id после сохранения
    public async Task<Product> CreateAsync(Product product)
    {
        product.CreatedAt = DateTime.UtcNow;
        db.Products.Add(product);
        await db.SaveChangesAsync();
        return product;
    }

    // обновляем товар — важно: нельзя делать db.Update(product) если entity уже отслеживается
    // поэтому сначала находим существующий объект, потом меняем поля у него
    public async Task UpdateAsync(Product product)
    {
        // Find tracked entity and update its fields to avoid EF tracking conflict
        var existing = await db.Products.FindAsync(product.Id);
        if (existing == null) return;
        existing.Name            = product.Name;
        existing.Brand           = product.Brand;
        existing.Description     = product.Description;
        existing.Price           = product.Price;
        existing.OldPrice        = product.OldPrice;
        existing.Stock           = product.Stock;
        existing.CategoryId      = product.CategoryId;
        existing.RequiresLicense = product.RequiresLicense;
        existing.IsActive        = product.IsActive;
        existing.Caliber         = product.Caliber;
        existing.BarrelLength    = product.BarrelLength;
        existing.Country         = product.Country;
        existing.ImageEmoji      = product.ImageEmoji;
        existing.ImageUrl        = product.ImageUrl;
        await db.SaveChangesAsync();
    }

    // мягкое удаление — просто скрываем товар, не удаляем из бд
    public async Task SoftDeleteAsync(int id)
    {
        var p = await db.Products.FindAsync(id);
        if (p != null) { p.IsActive = false; await db.SaveChangesAsync(); }
    }

    public async Task<IReadOnlyList<Category>> GetCategoriesAsync() =>
        await db.Categories.OrderBy(c => c.Name).ToListAsync();

    public async Task<Category> CreateCategoryAsync(Category cat) { db.Categories.Add(cat); await db.SaveChangesAsync(); return cat; }
    public async Task UpdateCategoryAsync(Category cat) { db.Categories.Update(cat); await db.SaveChangesAsync(); }
    public async Task DeleteCategoryAsync(int id) { var c = await db.Categories.FindAsync(id); if (c != null) { db.Categories.Remove(c); await db.SaveChangesAsync(); } }
}

public class CartService(AppDbContext db) : ICartService
{
    private async Task<Cart> GetOrCreateAsync(string userId)
    {
        var cart = await db.Carts.Include(c => c.Items).ThenInclude(i => i.Product)
            .FirstOrDefaultAsync(c => c.UserId == userId);
        if (cart == null) { cart = new Cart { UserId = userId }; db.Carts.Add(cart); await db.SaveChangesAsync(); }
        return cart;
    }

    public async Task<Cart?> GetCartAsync(string userId) =>
        await db.Carts.Include(c => c.Items).ThenInclude(i => i.Product)
            .FirstOrDefaultAsync(c => c.UserId == userId);

    public async Task AddToCartAsync(string userId, int productId, int qty = 1)
    {
        var cart = await GetOrCreateAsync(userId);
        var item = cart.Items.FirstOrDefault(i => i.ProductId == productId);
        if (item != null) item.Quantity += qty;
        else db.CartItems.Add(new CartItem { CartId = cart.Id, ProductId = productId, Quantity = qty });
        await db.SaveChangesAsync();
    }

    public async Task UpdateQtyAsync(int cartItemId, int qty)
    {
        var item = await db.CartItems.FindAsync(cartItemId);
        if (item == null) return;
        if (qty <= 0) db.CartItems.Remove(item);
        else item.Quantity = qty;
        await db.SaveChangesAsync();
    }

    public async Task RemoveItemAsync(int cartItemId)
    {
        var item = await db.CartItems.FindAsync(cartItemId);
        if (item != null) { db.CartItems.Remove(item); await db.SaveChangesAsync(); }
    }

    public async Task ClearCartAsync(string userId)
    {
        var cart = await db.Carts.Include(c => c.Items).FirstOrDefaultAsync(c => c.UserId == userId);
        if (cart != null) { db.CartItems.RemoveRange(cart.Items); await db.SaveChangesAsync(); }
    }
}

public class OrderService(AppDbContext db) : IOrderService
{
    public async Task<IReadOnlyList<Order>> GetUserOrdersAsync(string userId) =>
        await db.Orders.Include(o => o.Items).ThenInclude(i => i.Product)
            .Where(o => o.UserId == userId).OrderByDescending(o => o.CreatedAt).ToListAsync();

    public async Task<IReadOnlyList<Order>> GetAllOrdersAsync() =>
        await db.Orders.Include(o => o.Items).ThenInclude(i => i.Product)
            .Include(o => o.User).OrderByDescending(o => o.CreatedAt).ToListAsync();

    public async Task<Order?> GetByIdAsync(int id) =>
        await db.Orders.Include(o => o.Items).ThenInclude(i => i.Product)
            .Include(o => o.User).FirstOrDefaultAsync(o => o.Id == id);

    public async Task<Order> PlaceOrderAsync(string userId, string address, string phone, string? comment)
    {
        var cart = await db.Carts.Include(c => c.Items).ThenInclude(i => i.Product)
            .FirstOrDefaultAsync(c => c.UserId == userId)
            ?? throw new InvalidOperationException("Корзина пуста");
        if (!cart.Items.Any()) throw new InvalidOperationException("Корзина пуста");

        var order = new Order
        {
            UserId = userId, Address = address, Phone = phone, Comment = comment,
            TotalAmount = cart.Items.Sum(i => i.Product.Price * i.Quantity),
            Items = cart.Items.Select(i => new OrderItem
            {
                ProductId = i.ProductId, Quantity = i.Quantity, UnitPrice = i.Product.Price
            }).ToList()
        };
        db.Orders.Add(order);
        db.CartItems.RemoveRange(cart.Items);
        await db.SaveChangesAsync();
        return order;
    }

    public async Task UpdateStatusAsync(int orderId, OrderStatus status)
    {
        var o = await db.Orders.FindAsync(orderId);
        if (o != null) { o.Status = status; await db.SaveChangesAsync(); }
    }
}

public class LicenseService(AppDbContext db) : ILicenseService
{
    public async Task<IReadOnlyList<LicenseRequest>> GetUserRequestsAsync(string userId) =>
        await db.LicenseRequests.Include(r => r.Product)
            .Where(r => r.UserId == userId).OrderByDescending(r => r.CreatedAt).ToListAsync();

    public async Task<IReadOnlyList<LicenseRequest>> GetAllRequestsAsync() =>
        await db.LicenseRequests.Include(r => r.Product).Include(r => r.User)
            .OrderByDescending(r => r.CreatedAt).ToListAsync();

    public async Task<LicenseRequest?> GetByIdAsync(int id) =>
        await db.LicenseRequests.Include(r => r.Product).Include(r => r.User)
            .FirstOrDefaultAsync(r => r.Id == id);

    public async Task<LicenseRequest> SubmitAsync(LicenseRequest req)
    {
        req.CreatedAt = DateTime.UtcNow;
        db.LicenseRequests.Add(req);
        await db.SaveChangesAsync();
        return req;
    }

    public async Task ReviewAsync(int id, LicenseStatus status, string? comment)
    {
        var r = await db.LicenseRequests.FindAsync(id);
        if (r != null) { r.Status = status; r.AdminComment = comment; r.ReviewedAt = DateTime.UtcNow; await db.SaveChangesAsync(); }
    }

    public async Task<bool> HasApprovedAsync(string userId, int productId) =>
        await db.LicenseRequests.AnyAsync(r => r.UserId == userId && r.ProductId == productId && r.Status == LicenseStatus.Approved);
}

public class SupportService(AppDbContext db) : ISupportService
{
    public async Task<IReadOnlyList<SupportTicket>> GetUserTicketsAsync(string userId) =>
        await db.SupportTickets.Where(t => t.UserId == userId).OrderByDescending(t => t.CreatedAt).ToListAsync();

    public async Task<IReadOnlyList<SupportTicket>> GetAllTicketsAsync() =>
        await db.SupportTickets.Include(t => t.User).OrderByDescending(t => t.CreatedAt).ToListAsync();

    public async Task<SupportTicket?> GetWithMessagesAsync(int id) =>
        await db.SupportTickets.Include(t => t.Messages).Include(t => t.User)
            .FirstOrDefaultAsync(t => t.Id == id);

    public async Task<SupportTicket> CreateAsync(string userId, string subject, string firstMessage, string authorName)
    {
        var ticket = new SupportTicket { UserId = userId, Subject = subject };
        db.SupportTickets.Add(ticket);
        await db.SaveChangesAsync();
        await AddMessageAsync(ticket.Id, userId, authorName, firstMessage, false);
        return ticket;
    }

    public async Task AddMessageAsync(int ticketId, string authorId, string authorName, string body, bool isStaff)
    {
        var t = await db.SupportTickets.FindAsync(ticketId);
        if (t == null) return;
        if (isStaff && t.Status == TicketStatus.Open) t.Status = TicketStatus.InProgress;
        db.SupportMessages.Add(new SupportMessage
        {
            TicketId = ticketId, AuthorId = authorId, AuthorName = authorName, Body = body, IsStaff = isStaff
        });
        await db.SaveChangesAsync();
    }

    public async Task SetStatusAsync(int ticketId, TicketStatus status)
    {
        var t = await db.SupportTickets.FindAsync(ticketId);
        if (t != null) { t.Status = status; await db.SaveChangesAsync(); }
    }
}
