using Microsoft.EntityFrameworkCore;
using TaigaArsenal.Data.Context;

namespace TaigaArsenal.Data.Repositories;

public interface IRepository<T> where T : class
{
    Task<T?> GetByIdAsync(int id);
    Task<IReadOnlyList<T>> GetAllAsync();
    Task<T> AddAsync(T entity);
    Task UpdateAsync(T entity);
    Task DeleteAsync(T entity);
    IQueryable<T> Query();
}

public class Repository<T> : IRepository<T> where T : class
{
    protected readonly AppDbContext _db;
    public Repository(AppDbContext db) => _db = db;
    public async Task<T?> GetByIdAsync(int id) => await _db.Set<T>().FindAsync(id);
    public async Task<IReadOnlyList<T>> GetAllAsync() => await _db.Set<T>().ToListAsync();
    public async Task<T> AddAsync(T entity) { await _db.Set<T>().AddAsync(entity); await _db.SaveChangesAsync(); return entity; }
    public async Task UpdateAsync(T entity) { _db.Set<T>().Update(entity); await _db.SaveChangesAsync(); }
    public async Task DeleteAsync(T entity) { _db.Set<T>().Remove(entity); await _db.SaveChangesAsync(); }
    public IQueryable<T> Query() => _db.Set<T>();
}
