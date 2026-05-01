using Microsoft.AspNetCore.Identity;

namespace TaigaArsenal.Domain.Entities;

public class ApplicationUser : IdentityUser
{
    public string  FirstName  { get; set; } = "";
    public string  LastName   { get; set; } = "";
    public bool    IsBlocked  { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public ICollection<Order>          Orders          { get; set; } = [];
    public ICollection<LicenseRequest> LicenseRequests { get; set; } = [];
    public ICollection<SupportTicket>  SupportTickets  { get; set; } = [];
    public Cart?   Cart { get; set; }
}

public class Category
{
    public int     Id        { get; set; }
    public string  Name      { get; set; } = "";
    public string  Slug      { get; set; } = "";
    public string? IconEmoji { get; set; }
    public int?    ParentId  { get; set; }
    public Category?             Parent   { get; set; }
    public ICollection<Category> Children { get; set; } = [];
    public ICollection<Product>  Products { get; set; } = [];
}

public class Product
{
    public int      Id              { get; set; }
    public string   Name            { get; set; } = "";
    public string   Brand           { get; set; } = "";
    public string   Description     { get; set; } = "";
    public decimal  Price           { get; set; }
    public decimal? OldPrice        { get; set; }
    public int      Stock           { get; set; }
    public string?  ImageUrl        { get; set; }
    public string?  ImageEmoji      { get; set; } = "🔫";
    public bool     RequiresLicense { get; set; }
    public bool     IsActive        { get; set; } = true;
    public string?  Caliber         { get; set; }
    public string?  BarrelLength    { get; set; }
    public string?  Country         { get; set; }
    public DateTime CreatedAt       { get; set; } = DateTime.UtcNow;
    public int      CategoryId      { get; set; }
    public Category Category        { get; set; } = null!;

    public ICollection<ProductCharacteristic> Characteristics { get; set; } = [];
    public ICollection<OrderItem>             OrderItems      { get; set; } = [];
    public ICollection<CartItem>              CartItems       { get; set; } = [];
    public ICollection<LicenseRequest>        LicenseRequests { get; set; } = [];
}

public class ProductCharacteristic
{
    public int    Id        { get; set; }
    public string Key       { get; set; } = "";
    public string Value     { get; set; } = "";
    public int    ProductId { get; set; }
    public Product Product  { get; set; } = null!;
}

public class Cart
{
    public int    Id     { get; set; }
    public string UserId { get; set; } = "";
    public ApplicationUser         User  { get; set; } = null!;
    public ICollection<CartItem>   Items { get; set; } = [];
}

public class CartItem
{
    public int     Id        { get; set; }
    public int     CartId    { get; set; }
    public Cart    Cart      { get; set; } = null!;
    public int     ProductId { get; set; }
    public Product Product   { get; set; } = null!;
    public int     Quantity  { get; set; } = 1;
}

public enum OrderStatus { Pending, Paid, Shipped, Delivered, Cancelled }

public class Order
{
    public int         Id          { get; set; }
    public string      UserId      { get; set; } = "";
    public ApplicationUser User    { get; set; } = null!;
    public OrderStatus Status      { get; set; } = OrderStatus.Pending;
    public string      Address     { get; set; } = "";
    public string      Phone       { get; set; } = "";
    public string?     Comment     { get; set; }
    public decimal     TotalAmount { get; set; }
    public DateTime    CreatedAt   { get; set; } = DateTime.UtcNow;
    public ICollection<OrderItem> Items { get; set; } = [];
}

public class OrderItem
{
    public int     Id        { get; set; }
    public int     OrderId   { get; set; }
    public Order   Order     { get; set; } = null!;
    public int     ProductId { get; set; }
    public Product Product   { get; set; } = null!;
    public int     Quantity  { get; set; }
    public decimal UnitPrice { get; set; }
}

public enum LicenseStatus { Pending, Approved, Rejected }

public class LicenseRequest
{
    public int            Id             { get; set; }
    public string         UserId         { get; set; } = "";
    public ApplicationUser User          { get; set; } = null!;
    public int            ProductId      { get; set; }
    public Product        Product        { get; set; } = null!;
    public string         FullName       { get; set; } = "";
    public string         PassportSeries { get; set; } = "";
    public string         PassportNumber { get; set; } = "";
    public string         Address        { get; set; } = "";
    public string?        DocumentPath   { get; set; }
    public LicenseStatus  Status         { get; set; } = LicenseStatus.Pending;
    public string?        AdminComment   { get; set; }
    public DateTime       CreatedAt      { get; set; } = DateTime.UtcNow;
    public DateTime?      ReviewedAt     { get; set; }
}

public enum TicketStatus { Open, InProgress, Closed }

public class SupportTicket
{
    public int    Id      { get; set; }
    public string UserId  { get; set; } = "";
    public ApplicationUser User { get; set; } = null!;
    public string       Subject   { get; set; } = "";
    public TicketStatus Status    { get; set; } = TicketStatus.Open;
    public DateTime     CreatedAt { get; set; } = DateTime.UtcNow;
    public ICollection<SupportMessage> Messages { get; set; } = [];
}

public class SupportMessage
{
    public int    Id         { get; set; }
    public int    TicketId   { get; set; }
    public SupportTicket Ticket { get; set; } = null!;
    public string AuthorId   { get; set; } = "";
    public string AuthorName { get; set; } = "";
    public string Body       { get; set; } = "";
    public bool   IsStaff    { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}
