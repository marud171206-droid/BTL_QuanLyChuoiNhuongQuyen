using DAL.Helper.Interface;
using Model.Entities;

namespace DAL.Repositories
{
    public class FranchiseRepository
    {
        private readonly IDatabaseHelper _db;

        public FranchiseRepository(IDatabaseHelper db)
        {
            _db = db;
        }

        public Task<IEnumerable<CuaHang>> GetAllStoresAsync() =>
            _db.QueryAsync<CuaHang>("SELECT * FROM dbo.CuaHang WHERE DaXoa = 0 ORDER BY MaCuaHang DESC");

        public Task<IEnumerable<SanPhamChuan>> GetAllProductsAsync() =>
            _db.QueryAsync<SanPhamChuan>("SELECT * FROM dbo.SanPhamChuan WHERE DaXoa = 0 ORDER BY MaSKU");

        public Task<IEnumerable<KyHoaDonRoyalty>> GetAllRoyaltyInvoicesAsync() =>
            _db.QueryAsync<KyHoaDonRoyalty>("SELECT * FROM dbo.KyHoaDonRoyalty WHERE DaXoa = 0 ORDER BY NgayLap DESC");

        public Task<IEnumerable<dynamic>> GetStoreSummaryReportAsync() =>
            _db.QueryAsync<dynamic>("SELECT * FROM dbo.vw_TongHopCuaHang");

        public Task<IEnumerable<dynamic>> GetLowStockAlertsAsync() =>
            _db.QueryAsync<dynamic>("SELECT * FROM dbo.vw_CanhBaoTonKho WHERE TrangThaiTon = N'Cần nhập gấp'");
    }
}
