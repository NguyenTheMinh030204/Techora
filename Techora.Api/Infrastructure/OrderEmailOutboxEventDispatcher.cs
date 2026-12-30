using System.Globalization;
using System.Text.Json;
using MailKit.Net.Smtp;
using MailKit.Security;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using MimeKit;
using Techora.Ordering.Data;
using Techora.Ordering.Workers;
using Techora.Shared.Options;

namespace Techora.Api.Infrastructure;

public sealed class OrderEmailOutboxEventDispatcher : IOutboxEventDispatcher
{
    private readonly IOrderingDbContext _db;
    private readonly MailOptions _mailOptions;
    private readonly IHostEnvironment _env;
    private readonly ILogger<OrderEmailOutboxEventDispatcher> _logger;

    public OrderEmailOutboxEventDispatcher(
        IOrderingDbContext db,
        IOptions<MailOptions> mailOptions,
        IHostEnvironment env,
        ILogger<OrderEmailOutboxEventDispatcher> logger)
    {
        _db = db;
        _mailOptions = mailOptions.Value;
        _env = env;
        _logger = logger;
    }

    public async Task DispatchAsync(string topic, string eventType, string aggregateId, string payload, CancellationToken ct)
    {
        _logger.LogInformation(
            "[Outbox] Processing {EventType} (aggregate={AggregateId}) on topic {Topic}",
            eventType, aggregateId, topic);

        if (_env.IsEnvironment("Testing")
            || string.IsNullOrWhiteSpace(_mailOptions.Username)
            || string.IsNullOrWhiteSpace(_mailOptions.Password))
        {
            return;
        }

        if (eventType is not ("ORDER_CREATED" or "PAYMENT_SUCCEEDED" or "ORDER_CANCELLED" or "ORDER_EXPIRED"))
        {
            return;
        }

        long? orderId = long.TryParse(aggregateId, out var parsedId) ? parsedId : null;
        string? orderCode = null;
        try
        {
            using var doc = JsonDocument.Parse(payload);
            if (!orderId.HasValue && doc.RootElement.TryGetProperty("orderId", out var idProp) && idProp.TryGetInt64(out var pId))
            {
                orderId = pId;
            }
            if (doc.RootElement.TryGetProperty("orderCode", out var codeProp))
            {
                orderCode = codeProp.GetString();
            }
        }
        catch (JsonException)
        {
            // Bỏ qua nếu payload không phải JSON chuẩn.
        }

        if (!orderId.HasValue && string.IsNullOrWhiteSpace(orderCode))
        {
            return;
        }

        var order = await _db.Orders.AsNoTracking()
            .Include(o => o.User)
            .FirstOrDefaultAsync(
                o => (orderId.HasValue && o.OrderId == orderId.Value)
                     || (!string.IsNullOrWhiteSpace(orderCode) && o.OrderCode == orderCode),
                ct);

        if (order?.User is null || string.IsNullOrWhiteSpace(order.User.Email))
        {
            return;
        }

        var amountText = order.FinalAmount.ToString("#,##0", CultureInfo.InvariantCulture) + "đ";
        var (subject, heading, bodyLine) = eventType switch
        {
            "ORDER_CREATED" => (
                $"[TECHORA] Xác nhận đơn hàng {order.OrderCode}",
                "Đơn hàng của bạn đã được tiếp nhận",
                $"Đơn hàng <strong>{order.OrderCode}</strong> với tổng thanh toán <strong>{amountText}</strong> đã được tạo thành công."),
            "PAYMENT_SUCCEEDED" => (
                $"[TECHORA] Thanh toán thành công đơn {order.OrderCode}",
                "Xác nhận thanh toán thành công",
                $"Chúng tôi đã nhận được thanh toán <strong>{amountText}</strong> cho đơn hàng <strong>{order.OrderCode}</strong>."),
            "ORDER_EXPIRED" => (
                $"[TECHORA] Đơn hàng {order.OrderCode} đã hết hạn thanh toán",
                "Đơn hàng đã tự động hủy do quá hạn thanh toán",
                $"Đơn hàng <strong>{order.OrderCode}</strong> đã quá thời hạn thanh toán 30 phút và được hủy tự động."),
            _ => (
                $"[TECHORA] Thông báo hủy đơn hàng {order.OrderCode}",
                "Đơn hàng đã được hủy",
                $"Đơn hàng <strong>{order.OrderCode}</strong> đã chuyển sang trạng thái Đã hủy.")
        };

        var message = new MimeMessage();
        message.From.Add(new MailboxAddress(_mailOptions.FromName, _mailOptions.Username));
        message.To.Add(MailboxAddress.Parse(order.User.Email));
        message.Subject = subject;
        message.Body = new TextPart("html")
        {
            Text = $"<div style='font-family:Inter,Arial,sans-serif;padding:16px'><h2>TECHORA</h2><h3>{heading}</h3><p>Xin chào {order.User.FullName},</p><p>{bodyLine}</p><p>Cảm ơn bạn đã mua sắm tại TECHORA.</p></div>"
        };

        using var client = new SmtpClient();
        await client.ConnectAsync(_mailOptions.Host, _mailOptions.Port, SecureSocketOptions.StartTls, ct);
        await client.AuthenticateAsync(_mailOptions.Username, _mailOptions.Password, ct);
        await client.SendAsync(message, ct);
        await client.DisconnectAsync(true, ct);
    }
}
