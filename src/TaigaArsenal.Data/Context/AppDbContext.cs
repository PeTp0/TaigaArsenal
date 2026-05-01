using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;
using TaigaArsenal.Domain.Entities;

namespace TaigaArsenal.Data.Context;

public class AppDbContext : IdentityDbContext<ApplicationUser>
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

    public DbSet<Category>               Categories             { get; set; }
    public DbSet<Product>                Products               { get; set; }
    public DbSet<ProductCharacteristic>  ProductCharacteristics { get; set; }
    public DbSet<Cart>                   Carts                  { get; set; }
    public DbSet<CartItem>               CartItems              { get; set; }
    public DbSet<Order>                  Orders                 { get; set; }
    public DbSet<OrderItem>              OrderItems             { get; set; }
    public DbSet<LicenseRequest>         LicenseRequests        { get; set; }
    public DbSet<SupportTicket>          SupportTickets         { get; set; }
    public DbSet<SupportMessage>         SupportMessages        { get; set; }

    protected override void OnModelCreating(ModelBuilder b)
    {
        base.OnModelCreating(b);

        b.Entity<Category>(e =>
        {
            e.HasKey(x => x.Id);
            e.Property(x => x.Name).IsRequired().HasMaxLength(100);
            e.Property(x => x.Slug).IsRequired().HasMaxLength(100);
            e.HasIndex(x => x.Slug).IsUnique();
            e.HasOne(x => x.Parent).WithMany(x => x.Children)
             .HasForeignKey(x => x.ParentId).OnDelete(DeleteBehavior.Restrict);
        });

        b.Entity<Product>(e =>
        {
            e.HasKey(x => x.Id);
            e.Property(x => x.Name).IsRequired().HasMaxLength(200);
            e.Property(x => x.Brand).IsRequired().HasMaxLength(100);
            e.Property(x => x.Price).HasPrecision(18, 2);
            e.Property(x => x.OldPrice).HasPrecision(18, 2);
            e.HasOne(x => x.Category).WithMany(x => x.Products)
             .HasForeignKey(x => x.CategoryId).OnDelete(DeleteBehavior.Restrict);
            e.HasIndex(x => x.CategoryId);
            e.HasIndex(x => x.IsActive);
        });

        b.Entity<ProductCharacteristic>(e =>
        {
            e.HasKey(x => x.Id);
            e.HasOne(x => x.Product).WithMany(x => x.Characteristics)
             .HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Cascade);
        });

        b.Entity<Cart>(e =>
        {
            e.HasKey(x => x.Id);
            e.HasOne(x => x.User).WithOne(x => x.Cart)
             .HasForeignKey<Cart>(x => x.UserId).OnDelete(DeleteBehavior.Cascade);
            e.HasIndex(x => x.UserId).IsUnique();
        });

        b.Entity<CartItem>(e =>
        {
            e.HasKey(x => x.Id);
            e.HasOne(x => x.Cart).WithMany(x => x.Items)
             .HasForeignKey(x => x.CartId).OnDelete(DeleteBehavior.Cascade);
            e.HasOne(x => x.Product).WithMany(x => x.CartItems)
             .HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        b.Entity<Order>(e =>
        {
            e.HasKey(x => x.Id);
            e.Property(x => x.TotalAmount).HasPrecision(18, 2);
            e.Property(x => x.Address).IsRequired().HasMaxLength(500);
            e.Property(x => x.Phone).IsRequired().HasMaxLength(30);
            e.HasOne(x => x.User).WithMany(x => x.Orders)
             .HasForeignKey(x => x.UserId).OnDelete(DeleteBehavior.Restrict);
            e.HasIndex(x => x.UserId);
            e.HasIndex(x => x.Status);
        });

        b.Entity<OrderItem>(e =>
        {
            e.HasKey(x => x.Id);
            e.Property(x => x.UnitPrice).HasPrecision(18, 2);
            e.HasOne(x => x.Order).WithMany(x => x.Items)
             .HasForeignKey(x => x.OrderId).OnDelete(DeleteBehavior.Cascade);
            e.HasOne(x => x.Product).WithMany(x => x.OrderItems)
             .HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        b.Entity<LicenseRequest>(e =>
        {
            e.HasKey(x => x.Id);
            e.Property(x => x.FullName).IsRequired().HasMaxLength(200);
            e.Property(x => x.PassportSeries).IsRequired().HasMaxLength(10);
            e.Property(x => x.PassportNumber).IsRequired().HasMaxLength(20);
            e.Property(x => x.Address).IsRequired().HasMaxLength(500);
            e.HasOne(x => x.User).WithMany(x => x.LicenseRequests)
             .HasForeignKey(x => x.UserId).OnDelete(DeleteBehavior.Cascade);
            e.HasOne(x => x.Product).WithMany(x => x.LicenseRequests)
             .HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
            e.HasIndex(x => x.Status);
        });

        b.Entity<SupportTicket>(e =>
        {
            e.HasKey(x => x.Id);
            e.Property(x => x.Subject).IsRequired().HasMaxLength(300);
            e.HasOne(x => x.User).WithMany(x => x.SupportTickets)
             .HasForeignKey(x => x.UserId).OnDelete(DeleteBehavior.Cascade);
            e.HasIndex(x => x.Status);
        });

        b.Entity<SupportMessage>(e =>
        {
            e.HasKey(x => x.Id);
            e.Property(x => x.Body).IsRequired().HasMaxLength(4000);
            e.HasOne(x => x.Ticket).WithMany(x => x.Messages)
             .HasForeignKey(x => x.TicketId).OnDelete(DeleteBehavior.Cascade);
        });
    }
}
