namespace Model.Entities
{
    public class DoiTacNhuongQuyen
    {
        public int MaDoiTac { get; set; }
        public string MaCode { get; set; } = string.Empty;
        public string TenDoiTac { get; set; } = string.Empty;
        public string NguoiDaiDien { get; set; } = string.Empty;
        public string SoDienThoai { get; set; } = string.Empty;
        public string? Email { get; set; }
        public string? DiaChi { get; set; }
        public string TrangThai { get; set; } = "Đang hợp tác";
        public DateTime NgayTao { get; set; }
        public bool DaXoa { get; set; }
    }

    public class CuaHang
    {
        public int MaCuaHang { get; set; }
        public int MaDoiTac { get; set; }
        public string MaChiNhanh { get; set; } = string.Empty;
        public string TenCuaHang { get; set; } = string.Empty;
        public string DiaChi { get; set; } = string.Empty;
        public string KhuVuc { get; set; } = string.Empty;
        public string? SoDienThoai { get; set; }
        public string TrangThai { get; set; } = "Đang hoạt động";
        public DateTime? NgayKhaiTruong { get; set; }
        public bool DaXoa { get; set; }
    }

    public class HopDongNhuongQuyen
    {
        public int MaHopDong { get; set; }
        public int MaCuaHang { get; set; }
        public string SoHopDong { get; set; } = string.Empty;
        public DateTime NgayBatDau { get; set; }
        public DateTime NgayKetThuc { get; set; }
        public decimal PhiCoDinhKy { get; set; }
        public decimal TyLeRoyalty { get; set; }
        public string TrangThai { get; set; } = "Hiệu lực";
    }

    public class SanPhamChuan
    {
        public int MaSanPham { get; set; }
        public string MaSKU { get; set; } = string.Empty;
        public string TenSanPham { get; set; } = string.Empty;
        public string DonViTinh { get; set; } = string.Empty;
        public decimal GiaNhapChuan { get; set; }
        public decimal GiaBanChuan { get; set; }
        public int NguongTonToiThieu { get; set; }
        public bool DangHoatDong { get; set; } = true;
    }

    public class KyHoaDonRoyalty
    {
        public int MaKyHoaDon { get; set; }
        public int MaCuaHang { get; set; }
        public int MaHopDong { get; set; }
        public string MaHoaDonPhi { get; set; } = string.Empty;
        public string KyThanhToan { get; set; } = string.Empty;
        public decimal DoanhThuTinhPhi { get; set; }
        public decimal SoTienPhaiThu { get; set; }
        public decimal DaThanhToan { get; set; }
        public string TrangThai { get; set; } = "Chưa thanh toán";
    }
}
