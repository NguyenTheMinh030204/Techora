using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Options;
using Techora.Portal.DTOs;
using Techora.Portal.Services;
using Techora.Shared.Contracts;
using Techora.Shared.Exceptions;
using Techora.Shared.Options;
using Techora.Shared.Security;

namespace Techora.Api.Modules.Portal.Controllers.Client;

[ApiController]
[Route("nextgen/api/v1/banners")]
[Route("api/v1/banners")]
public sealed class BannersController : ControllerBase
{
    private readonly IBannerService _service;

    public BannersController(IBannerService service) => _service = service;

    [HttpGet]
    [AllowAnonymous]
    public async Task<ActionResult<ApiResponse<List<BannerItemDto>>>> GetActiveBanners(CancellationToken ct) =>
        Ok(ApiResponse<List<BannerItemDto>>.Ok(
            "Lấy danh sách banner thành công", await _service.GetActiveBannersAsync(ct)));
}
