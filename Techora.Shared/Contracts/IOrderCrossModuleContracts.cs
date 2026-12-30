namespace Techora.Shared.Contracts;

public interface IVoucherUsageHistoryReader
{
    Task<int> CountUserVoucherUsageAsync(long userId, long voucherId, CancellationToken ct = default);
}

public interface IUserOrderStatsReader
{
    Task<Dictionary<long, (int TotalOrders, decimal TotalSpent)>> GetOrderStatsByUserIdsAsync(
        IReadOnlyCollection<long> userIds, CancellationToken ct = default);
}
