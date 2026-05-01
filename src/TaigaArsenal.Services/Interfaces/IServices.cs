using TaigaArsenal.Domain.Entities;

namespace TaigaArsenal.Services.Interfaces;

public interface IProductService
{
    Task<IReadOnlyList<Product>> GetAllAsync(int? categoryId = null, string? search = null, bool activeOnly = true);
    Task<Product?> GetByIdAsync(int id);
    Task<Product> CreateAsync(Product product);
    Task UpdateAsync(Product product);
    Task SoftDeleteAsync(int id);
    Task<IReadOnlyList<Category>> GetCategoriesAsync();
    Task<Category> CreateCategoryAsync(Category cat);
    Task UpdateCategoryAsync(Category cat);
    Task DeleteCategoryAsync(int id);
}

public interface ICartService
{
    Task<Cart?> GetCartAsync(string userId);
    Task AddToCartAsync(string userId, int productId, int qty = 1);
    Task UpdateQtyAsync(int cartItemId, int qty);
    Task RemoveItemAsync(int cartItemId);
    Task ClearCartAsync(string userId);
}

public interface IOrderService
{
    Task<IReadOnlyList<Order>> GetUserOrdersAsync(string userId);
    Task<IReadOnlyList<Order>> GetAllOrdersAsync();
    Task<Order?> GetByIdAsync(int id);
    Task<Order> PlaceOrderAsync(string userId, string address, string phone, string? comment);
    Task UpdateStatusAsync(int orderId, OrderStatus status);
}

public interface ILicenseService
{
    Task<IReadOnlyList<LicenseRequest>> GetUserRequestsAsync(string userId);
    Task<IReadOnlyList<LicenseRequest>> GetAllRequestsAsync();
    Task<LicenseRequest?> GetByIdAsync(int id);
    Task<LicenseRequest> SubmitAsync(LicenseRequest req);
    Task ReviewAsync(int id, LicenseStatus status, string? comment);
    Task<bool> HasApprovedAsync(string userId, int productId);
}

public interface ISupportService
{
    Task<IReadOnlyList<SupportTicket>> GetUserTicketsAsync(string userId);
    Task<IReadOnlyList<SupportTicket>> GetAllTicketsAsync();
    Task<SupportTicket?> GetWithMessagesAsync(int id);
    Task<SupportTicket> CreateAsync(string userId, string subject, string firstMessage, string authorName);
    Task AddMessageAsync(int ticketId, string authorId, string authorName, string body, bool isStaff);
    Task SetStatusAsync(int ticketId, TicketStatus status);
}
