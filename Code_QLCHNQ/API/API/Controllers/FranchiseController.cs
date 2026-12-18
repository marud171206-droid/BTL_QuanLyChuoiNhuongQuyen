using BLL.Services;
using Microsoft.AspNetCore.Mvc;

namespace API.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class FranchiseController : ControllerBase
    {
        private readonly FranchiseService _service;

        public FranchiseController(FranchiseService service)
        {
            _service = service;
        }

        [HttpGet("stores")]
        public async Task<IActionResult> GetStores() => Ok(await _service.GetStoresAsync());

        [HttpGet("products")]
        public async Task<IActionResult> GetProducts() => Ok(await _service.GetProductsAsync());

        [HttpGet("royalty-invoices")]
        public async Task<IActionResult> GetRoyaltyInvoices() => Ok(await _service.GetRoyaltyInvoicesAsync());

        [HttpGet("dashboard-summary")]
        public async Task<IActionResult> GetDashboardSummary() => Ok(await _service.GetDashboardSummaryAsync());

        [HttpGet("low-stock-alerts")]
        public async Task<IActionResult> GetLowStockAlerts() => Ok(await _service.GetLowStockAlertsAsync());
    }
}
