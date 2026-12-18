# BÀI TẬP LỚN: HỆ THỐNG QUẢN LÝ CHUỖI CỬA HÀNG NHƯỢNG QUYỀN (FRANCHISE)

## 1. Giới thiệu đề tài
Hệ thống hỗ trợ bên nhượng quyền (**Franchisor**) và các đối tác nhận quyền (**Franchisee**) quản lý tập trung toàn bộ quy trình vận hành chuỗi cửa hàng nhượng quyền:
- Quản lý đối tác nhận quyền, cửa hàng chi nhánh và hợp đồng nhượng quyền (phí cố định kỳ & tỷ lệ `% Royalty`).
- Quản lý danh mục sản phẩm/nguyên vật liệu chuẩn toàn chuỗi và định mức tồn kho tối thiểu.
- Quy trình đặt hàng nhập kho từ chi nhánh, duyệt đơn tại kho tổng và tự động cộng tồn kho khi giao hàng.
- Ghi nhận doanh thu bán hàng tại quầy (tự động trừ tồn kho chi nhánh).
- Tính phí nhượng quyền định kỳ (`Phí cố định + Doanh thu × % Royalty`), phát hành hóa đơn công nợ và ghi nhận thanh toán.
- Kiểm tra chất lượng vận hành chi nhánh (**Store Audit**), chấm điểm `0–100` và xếp loại `Đạt / Không đạt`.

## 2. Cấu trúc thư mục dự án
```text
BTL_QuanLyChuoiNhuongQuyen-main/
├── baocao/
│   ├── Đặc tả chức năng_ QLCHNQ.docx    # Báo cáo SRS (13 FR), ERD (Mermaid), Use Case (PlantUML), Flow & Kiến trúc
│   └── Master_Plan_Buoi1_QLCHNQ.xlsx    # Kế hoạch triển khai 4 Sprint (8 tuần) kèm biểu đồ Gantt
├── sql/
│   └── QuanLyChuoiNhuongQuyen.sql       # Script tạo 14 bảng, ràng buộc, 2 View báo cáo và dữ liệu mẫu
├── Code_QLCHNQ/
│   └── API/                             # Solution ASP.NET Core .NET 8 Web API (4 lớp: Model, DAL, BLL, API)
└── README.md
```

## 3. Hướng dẫn cài đặt và chạy nhanh
1. **Khởi tạo Cơ sở dữ liệu**: Mở SQL Server Management Studio (SSMS), chạy toàn bộ script `sql/QuanLyChuoiNhuongQuyen.sql`.
2. **Cấu hình chuỗi kết nối**: Cập nhật `DefaultConnection` trong `Code_QLCHNQ/API/API/appsettings.json`.
3. **Chạy Web API**:
   ```bash
   cd Code_QLCHNQ/API/API
   dotnet run
   ```
4. Truy cập Swagger UI tại `http://localhost:5000/swagger` và kiểm tra kết nối qua endpoint `GET /api/Test/database`.
