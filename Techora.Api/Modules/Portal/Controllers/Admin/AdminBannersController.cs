using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Techora.Portal.DTOs;
using Techora.Portal.Services;
using Techora.Shared.Contracts;
using Techora.Shared.Exceptions;
using Techora.Shared.Security;

namespace Techora.Api.Modules.Portal.Controllers.Admin;

[ApiController]
[Authorize(Roles = $"{SecurityConstants.RoleStaff},{SecurityConstants.RoleAdmin}")]
[Route("nextgen/api/v1/admin/banners")]
[Route("api/v1/admin/banners")]
public sealed class AdminBannersController : ControllerBase
{
    private readonly IBannerService _service;

    public AdminBannersController(IBannerService service) => _service = service;

    [HttpGet]
    public async Task<ActionResult<ApiResponse<List<AdminBannerResponseDto>>>> GetAdminBanners(CancellationToken ct) =>
        Ok(ApiResponse<List<AdminBannerResponseDto>>.Ok(
            "Lấy danh sách banner quản trị thành công", await _service.GetAdminBannersAsync(ct)));

    [HttpPost]
    public async Task<ActionResult<ApiResponse<AdminBannerResponseDto>>> CreateBanner(
        [FromBody] BannerUpsertRequest request, CancellationToken ct) =>
        StatusCode(
            StatusCodes.Status201Created,
            ApiResponse<AdminBannerResponseDto>.Created(
                "Tạo banner thành công", await _service.CreateBannerAsync(GetUserId(), request, ct)));

    [HttpPut("{id:long}")]
    public async Task<ActionResult<ApiResponse<AdminBannerResponseDto>>> UpdateBanner(
        long id, [FromBody] BannerUpsertRequest request, CancellationToken ct) =>
        Ok(ApiResponse<AdminBannerResponseDto>.Ok(
            "Cập nhật banner thành công", await _service.UpdateBannerAsync(GetUserId(), id, request, ct)));

    [HttpDelete("{id:long}")]
    [Authorize(Roles = SecurityConstants.RoleAdmin)]
    public async Task<ActionResult<ApiResponse<object>>> DeleteBanner(long id, CancellationToken ct)
    {
        await _service.DeleteBannerAsync(GetUserId(), id, ct);
        return Ok(ApiResponse<object>.Ok("Xóa banner thành công", null));
    }

    private long GetUserId()
    {
        var raw = User.FindFirst(SecurityConstants.ClaimUserId)?.Value;
        return long.TryParse(raw, out var id) ? id : throw AppException.Unauthorized("Phiên đăng nhập không hợp lệ.");
    }
}
