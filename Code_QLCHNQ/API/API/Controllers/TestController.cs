using DAL.Helper.Interface;
using Microsoft.AspNetCore.Mvc;

namespace API.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class TestController : ControllerBase
    {
        private readonly IDatabaseHelper _db;

        public TestController(IDatabaseHelper db)
        {
            _db = db;
        }

        [HttpGet("hello")]
        public IActionResult Hello() => Ok(new
        {
            status = "OK",
            system = "Hệ thống Quản lý Chuỗi Cửa hàng Nhượng quyền (Franchise API)",
            timestamp = DateTime.UtcNow
        });

        [HttpGet("database")]
        public async Task<IActionResult> CheckDatabase()
        {
            try
            {
                var dbName = await _db.QueryFirstOrDefaultAsync<string>("SELECT DB_NAME()");
                var storeCount = await _db.QueryFirstOrDefaultAsync<int>("SELECT COUNT(*) FROM dbo.CuaHang WHERE DaXoa = 0");
                return Ok(new
                {
                    connected = true,
                    database = dbName,
                    activeStores = storeCount
                });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { connected = false, error = ex.Message });
            }
        }
    }
}
