using Microsoft.EntityFrameworkCore;
using Techora.Ordering.Data;
using Techora.Shared.Contracts;

namespace Techora.Ordering.Services;

public sealed class OrderCrossModuleReaders : IVoucherUsageHistoryReader, IUserOrderStatsReader
{
    private readonly IOrderingDbContext _db;

    public OrderCrossModuleReaders(IOrderingDbContext db) => _db = db;

    public Task<int> CountUserVoucherUsageAsync(long userId, long voucherId, CancellationToken ct = default) =>
        _db.Orders.AsNoTracking()
            .CountAsync(o => o.UserId == userId && o.VoucherId == voucherId && o.Status != "CANCELLED", ct);

    public async Task<Dictionary<long, (int TotalOrders, decimal TotalSpent)>> GetOrderStatsByUserIdsAsync(
        IReadOnlyCollection<long> userIds, CancellationToken ct = default)
    {
        if (userIds.Count == 0)
        {
            return [];
        }

        var rows = await _db.Orders.AsNoTracking()
            .Where(o => userIds.Contains(o.UserId) && o.Status != "CANCELLED")
            .GroupBy(o => o.UserId)
            .Select(g => new
            {
                UserId = g.Key,
                TotalOrders = g.Count(),
                TotalSpent = g.Sum(x => x.FinalAmount)
            })
            .ToListAsync(ct);

        return rows.ToDictionary(x => x.UserId, x => (x.TotalOrders, x.TotalSpent));
    }
}
