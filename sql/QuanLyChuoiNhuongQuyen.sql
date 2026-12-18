-- =========================================================================
-- CƠ SỞ DỮ LIỆU: QUẢN LÝ CHUỖI CỬA HÀNG NHƯỢNG QUYỀN (FRANCHISE)
-- Hệ quản trị: Microsoft SQL Server 2019 / 2022
-- Chạy sạch từ đầu: tự động DROP database cũ nếu tồn tại và tạo mới 100%
-- =========================================================================

USE master;
GO

IF DB_ID(N'QuanLyChuoiNhuongQuyen') IS NOT NULL
BEGIN
    ALTER DATABASE QuanLyChuoiNhuongQuyen SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE QuanLyChuoiNhuongQuyen;
END
GO

CREATE DATABASE QuanLyChuoiNhuongQuyen;
GO

USE QuanLyChuoiNhuongQuyen;
GO

-- 1. Bảng VaiTro
CREATE TABLE dbo.VaiTro (
    MaVaiTro INT IDENTITY(1,1) PRIMARY KEY,
    KyHieuVaiTro VARCHAR(30) NOT NULL UNIQUE,
    TenVaiTro NVARCHAR(100) NOT NULL,
    MoTa NVARCHAR(255) NULL
);
GO

-- 2. Bảng DoiTacNhuongQuyen
CREATE TABLE dbo.DoiTacNhuongQuyen (
    MaDoiTac INT IDENTITY(1,1) PRIMARY KEY,
    MaCode VARCHAR(30) NOT NULL UNIQUE,
    TenDoiTac NVARCHAR(200) NOT NULL,
    NguoiDaiDien NVARCHAR(150) NOT NULL,
    SoDienThoai VARCHAR(20) NOT NULL,
    Email VARCHAR(150) NULL,
    DiaChi NVARCHAR(300) NULL,
    TrangThai NVARCHAR(50) NOT NULL DEFAULT N'Đang hợp tác',
    NgayTao DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    DaXoa BIT NOT NULL DEFAULT 0
);
GO

-- 3. Bảng CuaHang
CREATE TABLE dbo.CuaHang (
    MaCuaHang INT IDENTITY(1,1) PRIMARY KEY,
    MaDoiTac INT NOT NULL,
    MaChiNhanh VARCHAR(30) NOT NULL UNIQUE,
    TenCuaHang NVARCHAR(200) NOT NULL,
    DiaChi NVARCHAR(300) NOT NULL,
    KhuVuc NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(20) NULL,
    TrangThai NVARCHAR(50) NOT NULL DEFAULT N'Đang hoạt động',
    NgayKhaiTruong DATE NULL,
    NgayTao DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    DaXoa BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_CuaHang_DoiTac FOREIGN KEY (MaDoiTac) REFERENCES dbo.DoiTacNhuongQuyen(MaDoiTac)
);
GO

-- 4. Bảng TaiKhoan
CREATE TABLE dbo.TaiKhoan (
    MaTaiKhoan INT IDENTITY(1,1) PRIMARY KEY,
    MaVaiTro INT NOT NULL,
    MaCuaHang INT NULL,
    TenDangNhap VARCHAR(50) NOT NULL UNIQUE,
    MatKhauMaHoa VARCHAR(255) NOT NULL,
    HoTen NVARCHAR(150) NOT NULL,
    Email VARCHAR(150) NULL,
    DangHoatDong BIT NOT NULL DEFAULT 1,
    NgayTao DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    DaXoa BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_TaiKhoan_VaiTro FOREIGN KEY (MaVaiTro) REFERENCES dbo.VaiTro(MaVaiTro),
    CONSTRAINT FK_TaiKhoan_CuaHang FOREIGN KEY (MaCuaHang) REFERENCES dbo.CuaHang(MaCuaHang)
);
GO

-- 5. Bảng HopDongNhuongQuyen
CREATE TABLE dbo.HopDongNhuongQuyen (
    MaHopDong INT IDENTITY(1,1) PRIMARY KEY,
    MaCuaHang INT NOT NULL,
    SoHopDong VARCHAR(50) NOT NULL UNIQUE,
    NgayBatDau DATE NOT NULL,
    NgayKetThuc DATE NOT NULL,
    PhiCoDinhKy DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK (PhiCoDinhKy >= 0),
    TyLeRoyalty DECIMAL(5,2) NOT NULL DEFAULT 0 CHECK (TyLeRoyalty >= 0 AND TyLeRoyalty <= 100),
    TrangThai NVARCHAR(50) NOT NULL DEFAULT N'Hiệu lực',
    GhiChu NVARCHAR(500) NULL,
    NgayTao DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    DaXoa BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_HopDong_CuaHang FOREIGN KEY (MaCuaHang) REFERENCES dbo.CuaHang(MaCuaHang),
    CONSTRAINT CK_HopDong_Ngay CHECK (NgayKetThuc >= NgayBatDau)
);
GO

-- 6. Bảng SanPhamChuan
CREATE TABLE dbo.SanPhamChuan (
    MaSanPham INT IDENTITY(1,1) PRIMARY KEY,
    MaSKU VARCHAR(40) NOT NULL UNIQUE,
    TenSanPham NVARCHAR(200) NOT NULL,
    DonViTinh NVARCHAR(50) NOT NULL,
    GiaNhapChuan DECIMAL(18,2) NOT NULL CHECK (GiaNhapChuan >= 0),
    GiaBanChuan DECIMAL(18,2) NOT NULL CHECK (GiaBanChuan >= 0),
    NguongTonToiThieu INT NOT NULL DEFAULT 10 CHECK (NguongTonToiThieu >= 0),
    DangHoatDong BIT NOT NULL DEFAULT 1,
    NgayTao DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    DaXoa BIT NOT NULL DEFAULT 0
);
GO

-- 7. Bảng TonKhoCuaHang
CREATE TABLE dbo.TonKhoCuaHang (
    MaTonKho INT IDENTITY(1,1) PRIMARY KEY,
    MaCuaHang INT NOT NULL,
    MaSanPham INT NOT NULL,
    SoLuongTon INT NOT NULL DEFAULT 0 CHECK (SoLuongTon >= 0),
    NgayCapNhat DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT FK_TonKho_CuaHang FOREIGN KEY (MaCuaHang) REFERENCES dbo.CuaHang(MaCuaHang),
    CONSTRAINT FK_TonKho_SanPham FOREIGN KEY (MaSanPham) REFERENCES dbo.SanPhamChuan(MaSanPham),
    CONSTRAINT UQ_TonKho_CuaHang_SanPham UNIQUE (MaCuaHang, MaSanPham)
);
GO

-- 8. Bảng DonDatHangKho
CREATE TABLE dbo.DonDatHangKho (
    MaDonHang INT IDENTITY(1,1) PRIMARY KEY,
    MaCuaHang INT NOT NULL,
    SoDonHang VARCHAR(50) NOT NULL UNIQUE,
    NgayDat DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    TongTien DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK (TongTien >= 0),
    TrangThai NVARCHAR(50) NOT NULL DEFAULT N'Chờ duyệt',
    GhiChu NVARCHAR(500) NULL,
    NguoiDuyet INT NULL,
    NgayDuyet DATETIME2 NULL,
    DaXoa BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_DonDatHangKho_CuaHang FOREIGN KEY (MaCuaHang) REFERENCES dbo.CuaHang(MaCuaHang)
);
GO

-- 9. Bảng ChiTietDonDatHang
CREATE TABLE dbo.ChiTietDonDatHang (
    MaChiTiet INT IDENTITY(1,1) PRIMARY KEY,
    MaDonHang INT NOT NULL,
    MaSanPham INT NOT NULL,
    SoLuongDat INT NOT NULL CHECK (SoLuongDat > 0),
    DonGia DECIMAL(18,2) NOT NULL CHECK (DonGia >= 0),
    CONSTRAINT FK_CTDonDat_DonHang FOREIGN KEY (MaDonHang) REFERENCES dbo.DonDatHangKho(MaDonHang),
    CONSTRAINT FK_CTDonDat_SanPham FOREIGN KEY (MaSanPham) REFERENCES dbo.SanPhamChuan(MaSanPham)
);
GO

-- 10. Bảng DonHangBanLe
CREATE TABLE dbo.DonHangBanLe (
    MaHoaDonBan INT IDENTITY(1,1) PRIMARY KEY,
    MaCuaHang INT NOT NULL,
    SoHoaDon VARCHAR(50) NOT NULL UNIQUE,
    NgayBan DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    TongDoanhThu DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK (TongDoanhThu >= 0),
    TrangThai NVARCHAR(50) NOT NULL DEFAULT N'Hoàn tất',
    NguoiLap INT NULL,
    DaXoa BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_BanLe_CuaHang FOREIGN KEY (MaCuaHang) REFERENCES dbo.CuaHang(MaCuaHang)
);
GO

-- 11. Bảng ChiTietBanLe
CREATE TABLE dbo.ChiTietBanLe (
    MaChiTietBan INT IDENTITY(1,1) PRIMARY KEY,
    MaHoaDonBan INT NOT NULL,
    MaSanPham INT NOT NULL,
    SoLuongBan INT NOT NULL CHECK (SoLuongBan > 0),
    DonGiaBan DECIMAL(18,2) NOT NULL CHECK (DonGiaBan >= 0),
    CONSTRAINT FK_CTBanLe_HoaDon FOREIGN KEY (MaHoaDonBan) REFERENCES dbo.DonHangBanLe(MaHoaDonBan),
    CONSTRAINT FK_CTBanLe_SanPham FOREIGN KEY (MaSanPham) REFERENCES dbo.SanPhamChuan(MaSanPham)
);
GO

-- 12. Bảng KyHoaDonRoyalty
CREATE TABLE dbo.KyHoaDonRoyalty (
    MaKyHoaDon INT IDENTITY(1,1) PRIMARY KEY,
    MaCuaHang INT NOT NULL,
    MaHopDong INT NOT NULL,
    MaHoaDonPhi VARCHAR(50) NOT NULL UNIQUE,
    KyThanhToan VARCHAR(20) NOT NULL,
    DoanhThuTinhPhi DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK (DoanhThuTinhPhi >= 0),
    SoTienPhaiThu DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK (SoTienPhaiThu >= 0),
    DaThanhToan DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK (DaThanhToan >= 0),
    HanThanhToan DATE NULL,
    TrangThai NVARCHAR(50) NOT NULL DEFAULT N'Chưa thanh toán',
    NgayLap DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    DaXoa BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_Royalty_CuaHang FOREIGN KEY (MaCuaHang) REFERENCES dbo.CuaHang(MaCuaHang),
    CONSTRAINT FK_Royalty_HopDong FOREIGN KEY (MaHopDong) REFERENCES dbo.HopDongNhuongQuyen(MaHopDong),
    CONSTRAINT UQ_Royalty_CuaHang_Ky UNIQUE (MaCuaHang, KyThanhToan)
);
GO

-- 13. Bảng DotKiemTraAudit
CREATE TABLE dbo.DotKiemTraAudit (
    MaDotAudit INT IDENTITY(1,1) PRIMARY KEY,
    MaCuaHang INT NOT NULL,
    NgayKiemTra DATE NOT NULL DEFAULT CAST(SYSDATETIME() AS DATE),
    NguoiDanhGia NVARCHAR(150) NOT NULL,
    TongDiem DECIMAL(5,2) NOT NULL CHECK (TongDiem >= 0 AND TongDiem <= 100),
    NguongDat DECIMAL(5,2) NOT NULL DEFAULT 75.00,
    KetQua NVARCHAR(30) NOT NULL,
    GhiChu NVARCHAR(1000) NULL,
    NgayTao DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    DaXoa BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_DotKiemTraAudit_CuaHang FOREIGN KEY (MaCuaHang) REFERENCES dbo.CuaHang(MaCuaHang)
);
GO

-- 14. Bảng NhatKyHeThong
CREATE TABLE dbo.NhatKyHeThong (
    MaNhatKy BIGINT IDENTITY(1,1) PRIMARY KEY,
    MaTaiKhoan INT NULL,
    TenDangNhap VARCHAR(50) NULL,
    HanhDong NVARCHAR(100) NOT NULL,
    DoiTuong NVARCHAR(100) NOT NULL,
    MaDoiTuong VARCHAR(50) NULL,
    ChiTiet NVARCHAR(MAX) NULL,
    ThoiGian DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- =========================================================================
-- VIEWS BÁO CÁO
-- =========================================================================
CREATE OR ALTER VIEW dbo.vw_TongHopCuaHang AS
SELECT
    ch.MaCuaHang,
    ch.MaChiNhanh,
    ch.TenCuaHang,
    ch.KhuVuc,
    dt.TenDoiTac,
    ch.TrangThai,
    ISNULL((SELECT SUM(TongDoanhThu) FROM dbo.DonHangBanLe bl WHERE bl.MaCuaHang = ch.MaCuaHang AND bl.DaXoa = 0), 0) AS TongDoanhThu,
    ISNULL((SELECT SUM(SoTienPhaiThu - DaThanhToan) FROM dbo.KyHoaDonRoyalty hd WHERE hd.MaCuaHang = ch.MaCuaHang AND hd.DaXoa = 0), 0) AS CongNoRoyalty,
    (SELECT TOP 1 TongDiem FROM dbo.DotKiemTraAudit au WHERE au.MaCuaHang = ch.MaCuaHang AND au.DaXoa = 0 ORDER BY au.NgayKiemTra DESC) AS DiemAuditGanNhat
FROM dbo.CuaHang ch
INNER JOIN dbo.DoiTacNhuongQuyen dt ON ch.MaDoiTac = dt.MaDoiTac
WHERE ch.DaXoa = 0;
GO

CREATE OR ALTER VIEW dbo.vw_CanhBaoTonKho AS
SELECT
    tk.MaTonKho,
    ch.MaCuaHang,
    ch.MaChiNhanh,
    ch.TenCuaHang,
    sp.MaSanPham,
    sp.MaSKU,
    sp.TenSanPham,
    sp.DonViTinh,
    tk.SoLuongTon,
    sp.NguongTonToiThieu,
    CASE WHEN tk.SoLuongTon <= sp.NguongTonToiThieu THEN N'Cần nhập gấp' ELSE N'An toàn' END AS TrangThaiTon
FROM dbo.TonKhoCuaHang tk
INNER JOIN dbo.CuaHang ch ON tk.MaCuaHang = ch.MaCuaHang
INNER JOIN dbo.SanPhamChuan sp ON tk.MaSanPham = sp.MaSanPham
WHERE ch.DaXoa = 0 AND sp.DaXoa = 0;
GO

-- =========================================================================
-- DỮ LIỆU KHỞI TẠO MẪU (SEED DATA)
-- =========================================================================
INSERT INTO dbo.VaiTro (KyHieuVaiTro, TenVaiTro, MoTa) VALUES
('FRANCHISOR_ADMIN', N'Quản trị chuỗi nhượng quyền', N'Quản lý toàn bộ chuỗi, đối tác, cửa hàng, hợp đồng, kho tổng và phí Royalty'),
('STORE_MANAGER', N'Quản lý cửa hàng', N'Quản lý vận hành, đặt hàng nhập kho, tồn kho và doanh thu tại chi nhánh'),
('STORE_STAFF', N'Nhân viên cửa hàng', N'Bán hàng tại quầy và tra cứu tồn kho chi nhánh');
GO

INSERT INTO dbo.DoiTacNhuongQuyen (MaCode, TenDoiTac, NguoiDaiDien, SoDienThoai, Email, DiaChi) VALUES
('DT-HN01', N'Công ty TNHH Đầu tư Thương mại Hoàng Mai', N'Nguyễn Văn An', '0901234567', 'an.nv@hoangmaifnb.vn', N'Số 120 Giải Phóng, Hoàng Mai, Hà Nội'),
('DT-HY01', N'Hộ kinh doanh Phố Nối Hưng Yên', N'Trần Thị Bình', '0912345678', 'binh.tt@phonoi-store.vn', N'Khu đô thị Phố Nối, Mỹ Hào, Hưng Yên');
GO

INSERT INTO dbo.CuaHang (MaDoiTac, MaChiNhanh, TenCuaHang, DiaChi, KhuVuc, SoDienThoai, NgayKhaiTruong) VALUES
(1, 'CN-HN-01', N'Chi nhánh Hoàng Mai - Linh Đàm', N'KĐT Linh Đàm, Hoàng Mai, Hà Nội', N'Miền Bắc', '0243888999', '2025-06-01'),
(2, 'CN-HY-01', N'Chi nhánh Mỹ Hào - Phố Nối', N'Ngã tư Phố Nối, Mỹ Hào, Hưng Yên', N'Miền Bắc', '0221366688', '2025-09-15');
GO

INSERT INTO dbo.TaiKhoan (MaVaiTro, MaCuaHang, TenDangNhap, MatKhauMaHoa, HoTen, Email) VALUES
(1, NULL, 'admin', 'HASH_ADMIN_123456', N'Nguyễn Hữu Duy Phong', 'admin@franchise-chain.vn'),
(2, 1, 'manager_hn01', 'HASH_MGR_123456', N'Lê Minh Tuấn', 'tuan.lm@franchise-chain.vn'),
(3, 1, 'staff_hn01', 'HASH_STF_123456', N'Phạm Thu Hà', 'ha.pt@franchise-chain.vn'),
(2, 2, 'manager_hy01', 'HASH_MGR_123456', N'Đỗ Quang Huy', 'huy.dq@franchise-chain.vn');
GO

INSERT INTO dbo.HopDongNhuongQuyen (MaCuaHang, SoHopDong, NgayBatDau, NgayKetThuc, PhiCoDinhKy, TyLeRoyalty, TrangThai) VALUES
(1, 'HDNQ-2026-001', '2026-01-01', '2028-12-31', 5000000, 5.00, N'Hiệu lực'),
(2, 'HDNQ-2026-002', '2026-01-01', '2028-12-31', 4000000, 4.50, N'Hiệu lực');
GO

INSERT INTO dbo.SanPhamChuan (MaSKU, TenSanPham, DonViTinh, GiaNhapChuan, GiaBanChuan, NguongTonToiThieu) VALUES
('SKU-CF01', N'Cà phê hạt rang mộc Arabica (Gói 1kg)', N'Gói', 220000, 350000, 15),
('SKU-TR02', N'Trà Ô Long thượng hạng (Hộp 500g)', N'Hộp', 140000, 240000, 20),
('SKU-LY03', N'Ly nhựa nắp cầu chuẩn thương hiệu (Lốc 50 ly)', N'Lốc', 35000, 60000, 30),
('SKU-SU04', N'Sữa đặc nguyên kem chuẩn chuỗi (Lon 1kg)', N'Lon', 42000, 65000, 25);
GO

INSERT INTO dbo.TonKhoCuaHang (MaCuaHang, MaSanPham, SoLuongTon) VALUES
(1, 1, 25), (1, 2, 12), (1, 3, 50), (1, 4, 30),
(2, 1, 18), (2, 2, 24), (2, 3, 15), (2, 4, 28);
GO

INSERT INTO dbo.DonHangBanLe (MaCuaHang, SoHoaDon, NgayBan, TongDoanhThu, TrangThai, NguoiLap) VALUES
(1, 'HDBL-HN01-20261201', '2026-12-05 09:30:00', 85000000, N'Hoàn tất', 2),
(2, 'HDBL-HY01-20261201', '2026-12-06 14:15:00', 62000000, N'Hoàn tất', 4);
GO

INSERT INTO dbo.KyHoaDonRoyalty (MaCuaHang, MaHopDong, MaHoaDonPhi, KyThanhToan, DoanhThuTinhPhi, SoTienPhaiThu, DaThanhToan, HanThanhToan, TrangThai) VALUES
(1, 1, 'HDROY-202612-001', '2026-12', 85000000, 9250000, 5000000, '2027-01-10', N'Thanh toán một phần'),
(2, 2, 'HDROY-202612-002', '2026-12', 62000000, 6790000, 0, '2027-01-10', N'Chưa thanh toán');
GO


INSERT INTO dbo.DotKiemTraAudit (MaCuaHang, NgayKiemTra, NguoiDanhGia, TongDiem, NguongDat, KetQua, GhiChu) VALUES
(1, '2026-12-10', N'Nguyễn Hữu Duy Phong', 88.50, 75.00, N'Đạt', N'Đảm bảo tốt tiêu chuẩn vệ sinh, đồng phục và trưng bày quầy kệ.'),
(2, '2026-12-11', N'Nguyễn Hữu Duy Phong', 72.00, 75.00, N'Không đạt', N'Cần bổ sung tem nhãn hạn sử dụng tại khu vực kho nguyên liệu.');
GO