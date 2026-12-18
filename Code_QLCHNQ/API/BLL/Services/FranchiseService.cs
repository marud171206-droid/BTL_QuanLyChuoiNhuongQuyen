using DAL.Repositories;
using Model.Entities;

namespace BLL.Services
{
    public class FranchiseService
    {
        private readonly FranchiseRepository _repo;

        public FranchiseService(FranchiseRepository repo)
        {
            _repo = repo;
        }

        public Task<IEnumerable<CuaHang>> GetStoresAsync() => _repo.GetAllStoresAsync();
        public Task<IEnumerable<SanPhamChuan>> GetProductsAsync() => _repo.GetAllProductsAsync();
        public Task<IEnumerable<KyHoaDonRoyalty>> GetRoyaltyInvoicesAsync() => _repo.GetAllRoyaltyInvoicesAsync();
        public Task<IEnumerable<dynamic>> GetDashboardSummaryAsync() => _repo.GetStoreSummaryReportAsync();
        public Task<IEnumerable<dynamic>> GetLowStockAlertsAsync() => _repo.GetLowStockAlertsAsync();

        public decimal CalculateRoyaltyFee(decimal fixedFee, decimal revenue, decimal royaltyPercent)
        {
            if (fixedFee < 0 || revenue < 0 || royaltyPercent < 0)
                throw new ArgumentException("Các tham số tính phí nhượng quyền không được âm.");
            return Math.Round(fixedFee + (revenue * royaltyPercent / 100m), 2);
        }
    }
}
