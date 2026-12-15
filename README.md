# 📱 PhoneStore — Website Bán Điện Thoại Thông Minh Trực Tuyến

> Dự án Full-stack Website Bán Điện Thoại Thông Minh chuẩn thương mại điện tử với kiến trúc hiện đại: **Java 21 LTS + Spring Boot 3.4.x**, **React 19 + TypeScript + Vite**, **MySQL 8.0**, và tích hợp thanh toán trực tuyến **VietQR Napas247**.

---

## Chạy nhanh trên máy mới

Cài Git và mở Docker Desktop (hoặc dùng Docker Engine với Compose v2). Chạy ba lệnh sau trong terminal.

```bash
git clone https://github.com/nguyenthanhbinh888/phone-store.git
cd phone-store
docker compose up -d --build --wait
```

Khi lệnh hoàn tất, mở [PhoneStore](http://localhost). Docker tự chạy MySQL, backend và frontend. Ứng dụng tạo dữ liệu mẫu trong lần chạy đầu. Bạn có thể đăng nhập bằng tài khoản quản trị `admin` với mật khẩu `admin123`.

Không cần tạo `.env`, nhập SQL hay cài Java, Node.js và MySQL riêng. Các tệp `.env.example` chỉ để tham khảo. Cấu hình mặc định dùng để chạy thử trên máy cá nhân.

## 🏗️ 1. Kiến Trúc Hệ Thống (Architecture)

```
[ Frontend: React 19 + TypeScript + Vite + Vanilla CSS Glassmorphism ]
                             │
                  RESTful APIs (JSON / JWT Bearer)
                             ▼
[ Backend: Spring Boot 3.4.x (Java 21 LTS) + Spring Security 6 ]
  ├── /api/auth          : Đăng ký, đăng nhập JWT, giải mã phân quyền
  ├── /api/products      : Tra cứu sản phẩm, tìm kiếm, lọc đa tiêu chí
  ├── /api/categories    : Danh mục điện thoại (Flagship, Tầm trung, Phổ thông)
  ├── /api/brands        : Hãng sản xuất (Apple, Samsung, Xiaomi, OPPO)
  ├── /api/orders        : Giỏ hàng, đặt hàng COD, theo dõi vận đơn
  ├── /api/payment       : Sinh mã động VietQR Napas247, mô phỏng thanh toán
  ├── /api/admin         : Dashboard doanh thu, quản lý kho & cập nhật trạng thái đơn
  └── /api/products/*/reviews : Đánh giá & xếp hạng sao 1-5 sao từ khách hàng
                             │
                    Spring Data JPA / Hibernate
                             ▼
                 [ Database: MySQL 8.0 ]
```

---

## 🚀 2. Công Nghệ Sử Dụng (Tech Stack)

| Thành phần | Công nghệ | Chi tiết |
|---|---|---|
| **Backend** | Java 21 LTS, Spring Boot 3.4.3 | Spring Web, Spring Data JPA, Spring Security, Validation |
| **Bảo mật** | JJWT (io.jsonwebtoken 0.12.6) | BCrypt Password Hashing, Stateless JWT Bearer Filter |
| **Tài liệu API** | SpringDoc OpenAPI 2.8.5 | Swagger UI tương tác trực quan tại `/swagger-ui.html` |
| **Frontend** | React 19, TypeScript, Vite 8 | Lucide React Icons, React Router DOM v7 |
| **Styling** | Vanilla CSS Glassmorphism | Thiết kế hiện đại, Neon glow, responsive 100% mobile/desktop |
| **Thanh toán** | VietQR API | Sinh mã QR động Napas247 ngân hàng Vietcombank tự động |
| **Database** | MySQL 8.0 | InnoDB, UTF8MB4, ràng buộc khóa ngoại, quản lý tồn kho đồng bộ |
| **DevOps** | Docker, Docker Compose, Nginx | Multi-stage Dockerfile cho cả Backend và Frontend |

---

## 🔑 3. Tài Khoản Kiểm Thử Mặc Định (Demo Accounts)

Hệ thống đã tự động nạp sẵn tài khoản và dữ liệu mẫu:

| Tài khoản | Username | Mật khẩu | Quyền hạn | Chức năng kiểm thử |
|---|---|---|---|---|
| **Quản trị viên (Admin)** | `admin` | `admin123` | `ROLE_ADMIN` | Quản lý kho, doanh thu tại `/admin`, duyệt đơn hàng, thêm điện thoại mới |
| **Khách hàng (User)** | `user` | `user123` | `ROLE_USER` | Mua sắm, giỏ hàng, đặt hàng VietQR/COD, đánh giá sản phẩm, quản lý đơn cá nhân |

---

## 💻 4. Chạy thủ công khi không dùng Docker

### Yêu cầu tiên quyết:
- **Java 21 LTS** (`java -version`)
- **Maven 3.9+** (`mvn -v`)
- **Node.js 22.12+ hoặc 24 LTS và npm** (`node -v`)
- **MySQL 8.0** đang chạy trên cổng `3306` và MySQL Workbench hoặc MySQL CLI

### Bước 1. Nhập dữ liệu trước khi chạy backend

Trong MySQL Workbench, kết nối với MySQL cục bộ bằng tài khoản có quyền tạo cơ sở dữ liệu. Chọn **File → Open SQL Script**, mở và chạy toàn bộ từng tệp bằng **Ctrl + Shift + Enter** theo thứ tự sau.

1. [database/schema.sql](database/schema.sql) tạo `phone_store_db` với bộ ký tự `utf8mb4`, 9 bảng và các khóa liên kết.
2. [database/seed.sql](database/seed.sql) thêm 2 tài khoản, 4 thương hiệu, 3 danh mục, 6 điện thoại, 10 biến thể, 6 ảnh, 3 đánh giá và 2 đơn hàng có chi tiết.

Nếu dùng dòng lệnh, mở terminal tại thư mục gốc, chạy `mysql --default-character-set=utf8mb4 -u root -p`, nhập mật khẩu MySQL rồi chạy trong cửa sổ `mysql>`.

```sql
SOURCE database/schema.sql;
SOURCE database/seed.sql;
```

Chỉ cần nhập một lần trên database mới. `schema.sql` giữ nguyên các bảng đã có. Nếu bất kỳ bảng nào đã có dữ liệu, `seed.sql` bỏ qua toàn bộ dữ liệu mẫu để tránh trùng hoặc ghi đè. Nếu chạy backend trước, ứng dụng có thể đã tự tạo dữ liệu mẫu và bạn sẽ không thấy hai đơn hàng từ SQL.

### Bước 2: Khởi động Backend Spring Boot

Backend mặc định kết nối `localhost:3306/phone_store_db` bằng tài khoản `root` và mật khẩu `123456`. Nếu thông tin MySQL khác, đặt `DB_USERNAME` và `DB_PASSWORD` trong terminal chạy Maven. Ví dụ trên PowerShell, thay hai giá trị dưới đây bằng thông tin của bạn.

```powershell
$env:DB_USERNAME = "root"
$env:DB_PASSWORD = "mat_khau_mysql_cua_ban"
```

Từ thư mục gốc, chạy

```bash
cd phone-store-backend
mvn clean spring-boot:run
```
- Backend sẽ chạy tại: `http://localhost:8080`
- Swagger UI tài liệu API: `http://localhost:8080/swagger-ui.html`

### Bước 3: Khởi động Frontend React Vite

Mở terminal thứ hai tại thư mục gốc và chạy

```bash
cd phone-store-frontend
npm ci
npm run dev
```
- Frontend sẽ chạy tại: `http://localhost:5173`

---

## 🐳 5. Quản lý Docker Compose

Từ thư mục gốc của dự án, chạy lệnh sau để khởi động hoặc cập nhật sau khi kéo mã mới.

```bash
docker compose up -d --build --wait
```

- **Frontend (Web App):** `http://localhost` (Port 80)
- **Backend API:** `http://localhost:8080`
- **MySQL** chạy nội bộ tại `mysql:3306`, không chiếm cổng 3306 trên máy.

Nếu cổng 80 hoặc 8080 đã được sử dụng, bạn có thể đổi `FRONTEND_PORT` hoặc `BACKEND_PORT` trong tệp `.env` ở thư mục gốc. Ví dụ, với `FRONTEND_PORT=8081`, mở `http://localhost:8081`.

Dừng hệ thống và giữ lại dữ liệu MySQL cùng ảnh đã tải lên trong Docker volumes.
```bash
docker compose down
```

---

## 💾 6. Sao Lưu & Phục Hồi Dữ Liệu (Backup & Restore)

- **Trên Windows:**
  Chạy file batch tự động lưu bản dump cơ sở dữ liệu vào thư mục `./backups/`:
  ```cmd
  backup_database.bat
  ```
- **Trên Linux / VPS:**
  ```bash
  chmod +x backup_database.sh
  ./backup_database.sh
  ```

---

## 🌟 7. Tóm Tắt 7 Giai Đoạn Phát Triển

- **Giai đoạn 1:** Khởi tạo kiến trúc dự án, kết nối MySQL và cấu hình chuẩn Java 21 / Vite React.
- **Giai đoạn 2:** Thiết kế Database Schema, JPA Entities, và API danh mục, thương hiệu, sản phẩm.
- **Giai đoạn 3:** Giao diện React phong cách Glassmorphism, bộ lọc sản phẩm đa tiêu chí, xem chi tiết cấu hình.
- **Giai đoạn 4:** Hệ thống xác thực JWT, mã hóa BCrypt, đăng nhập/đăng ký với AuthModal và phân quyền Admin/User.
- **Giai đoạn 5:** Giỏ hàng CartContext, luồng đặt hàng COD, trừ tồn kho đồng bộ và xem lịch sử đơn hàng.
- **Giai đoạn 6:** Admin Portal thống kê doanh thu, cảnh báo kho thấp, duyệt trạng thái đơn, và tích hợp thanh toán VietQR động.
- **Giai đoạn 7:** Hệ thống Đánh giá & Review sản phẩm (1-5 ⭐), tối ưu hóa SEO meta tags, cấu hình Docker Compose và kịch bản sao lưu dữ liệu.
