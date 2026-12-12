# VietJob — Hệ Thống Web Tuyển Dụng & Tạo CV

> File này là tài liệu **sống** — cập nhật liên tục mỗi khi có thay đổi lớn về cấu trúc,
> công nghệ, hoặc tiến độ. Xem phần **Nhật ký thay đổi** ở cuối để biết lịch sử.

---

## 1. Tech Stack

| Thành phần | Công nghệ | Ghi chú |
|---|---|---|
| Backend | Spring Boot **4.1.0**, Java **21** | Maven project, package gốc `com.vietjob.backend` |
| Database | Microsoft SQL Server 2022 | Chạy local hoặc qua Docker Compose; schema chính thức dùng SQL Server |
| Cache | Redis 7 | Tuỳ chọn, chạy qua Docker container `vietjob-redis` |
| Frontend | React 19 + TypeScript + Vite + Tailwind CSS 4 | Ứng dụng nằm trong `frontend/src/`, chia theo `features/`, `shared/`, `layouts/` và `app/` |
| Migration | Flyway | `V1` tạo schema SQL Server; `V2` bổ sung ràng buộc dữ liệu |
| Containerize | Docker Compose | Cấu hình SQL Server 2022 và Redis nằm trong `backend/docker-compose.yml` |

---

## 2. Cấu trúc thư mục gốc (hiện tại)

```
VietJob/
├── backend/                              # Spring Boot 4 + Java 21 + Maven
│   ├── src/main/java/com/vietjob/backend/
│   │   ├── admin/, ai/, application/, auth/
│   │   ├── candidate/, candidatepool/, company/, cv/, job/
│   │   ├── messaging/, notification/, payment/
│   │   ├── config/, domain/, repository/, shared/
│   │   └── BackendApplication.java
│   ├── src/main/resources/
│   │   ├── db/migration/                 # V1 schema, V2 integrity constraints
│   │   └── application.yaml              # DB_URL / DB_USERNAME / DB_PASSWORD
│   ├── src/test/java/
│   ├── docker-compose.yml                # SQL Server 2022 + Redis
│   ├── .env.example                      # mẫu biến môi trường local (không chứa mật khẩu)
│   ├── pom.xml
│   └── mvnw / mvnw.cmd
├── database/
│   └── create_vietjob_database.sql       # tạo database rỗng; Flyway tạo bảng
├── frontend/                             # React + TypeScript + Vite
│   ├── src/
│   │   ├── app/                          # store, router, query client
│   │   ├── features/                     # auth, job, CV, employer, admin...
│   │   ├── layouts/
│   │   ├── pages/
│   │   └── shared/                       # API, components, hooks, types, schemas
│   ├── legacy-static/                    # UI HTML/CSS/JS cũ, chỉ để tham khảo
│   ├── package.json
│   └── vite.config.ts
├── docs/
└── README.md
```

Frontend và backend là hai ứng dụng riêng, kết nối qua HTTP API. Thư mục `legacy-static/`
chỉ lưu giao diện cũ để tham khảo; đây không phải frontend đang chạy.

---

## 3. Trạng thái hiện tại (checklist)

### Hạ tầng / Môi trường
- [x] Cài JDK 24 (build vẫn target Java 21 qua `pom.xml`, không xung đột)
- [x] Cài WSL2
- [x] Cài Docker Desktop (qua `winget install Docker.DockerDesktop`, bản 29.6.2)
- [x] Chuyển cấu hình database chính thức sang Microsoft SQL Server 2022
- [x] Tạo `docker-compose.yml` cho SQL Server 2022 và Redis
- [x] Cấu hình Spring datasource qua `DB_URL`, `DB_USERNAME`, `DB_PASSWORD`
- [ ] Chạy migration trên SQL Server và xác nhận khởi động backend

### Backend (Spring Boot)
- [x] Khởi tạo project Spring Boot (Web, Data JPA, Security, SQL Server Driver, Validation, Flyway, DevTools)
- [x] Giải nén đúng vào `backend/` (đã sửa lỗi lồng thư mục `backend/backend/`)
- [x] Tổ chức backend theo module nghiệp vụ (`auth/`, `job/`, `company/`, `application/`...) và lớp dùng chung (`domain/`, `repository/`, `shared/`)
- [x] Tạo Flyway `V1` từ schema SQL Server gồm 39 bảng và 53 khóa ngoại
- [x] Thêm Flyway `V2` cho unique nullable, quan hệ sở hữu và các CHECK quan trọng
- [ ] Viết/mapping 39 Entity (`domain/`) — hiện là class scaffold; `BackendApplicationTests` chưa qua vì repository đang tham chiếu class chưa được JPA quản lý
- [ ] Viết custom query method cho 39 Repository — hiện chỉ có `extends JpaRepository`
- [ ] Module `auth/` (User, OAuth, OTP, PasswordReset) — khung đã có, chưa có logic
- [ ] Module `candidate/`, `cv/`, `company/`, `job/`, `application/` — khung đã có, chưa có logic
- [ ] Module `candidatepool/`, `messaging/` (WebSocket STOMP), `ai/` — khung đã có, chưa có logic
- [ ] Module `payment/`, `notification/`, `admin/` — khung đã có, chưa có logic

### Frontend (React)
- [x] Dời HTML/CSS/JS cũ vào `frontend/legacy-static/` để tham chiếu
- [x] Khởi tạo project React 19 (Vite + TypeScript)
- [x] Cài Tailwind CSS (`@tailwindcss/vite`, cấu hình qua `@import "tailwindcss"` trong `index.css`)
- [x] Cài thư viện chính: `react-router-dom`, `axios`, `@reduxjs/toolkit` + `react-redux`, `react-hook-form` + `zod` + `@hookform/resolvers`, `lucide-react`, `@stomp/stompjs` + `sockjs-client` (WebSocket), `clsx`
- [x] Đổi tên project trong `package.json` → `vietjob-frontend`
- [x] Tổ chức frontend theo `app/`, `features/`, `shared/`, `layouts/` và `pages/`
- [x] Phát hiện 2 nhóm trang chưa có backend tương ứng (Cẩm nang nghề nghiệp, Công cụ) — tạm scaffold `features/content/` dạng trang tĩnh, không gọi API, chờ quyết định sau
- [ ] Viết logic thật cho từng feature (đang là stub `// TODO`)
- [ ] Nối `axiosClient.ts` với backend Spring Boot thật
- [ ] Nối `useWebSocket.ts` với `messaging/` (WebSocket STOMP) để chạy real-time
- [ ] Thay màn hình mặc định Vite trong `App.tsx` bằng ứng dụng VietJob và hoàn thiện route trong `app/router.tsx`

### Tài liệu
- [x] Schema SQL Server được đưa vào Flyway và version hoá
- [x] Hướng dẫn tạo database và cấu hình kết nối SQL Server trong README
- [x] README.md theo dõi tiến độ — file này

---

## 4. Cấu hình và chạy project

```bash
# Frontend
cd frontend
npm install
npm run dev
```

Frontend chạy bằng Vite; các màn hình và API của VietJob vẫn đang trong giai đoạn scaffold.

### SQL Server và Redis

```powershell
Copy-Item backend\.env.example backend\.env
```

Mở `backend/.env`, đặt `MSSQL_SA_PASSWORD` thành mật khẩu local đủ mạnh rồi chạy:

```powershell
docker compose --env-file backend\.env -f backend\docker-compose.yml up -d sqlserver redis
```

Container dùng SQL Server Developer, chỉ dành cho môi trường phát triển.
Kết nối SQL Server bằng SSMS tại `localhost,1433` (login `sa`), sau đó mở và chạy
[`database/create_vietjob_database.sql`](./database/create_vietjob_database.sql) để tạo database rỗng `vietjob`.
Flyway sẽ tự tạo 39 bảng và cập nhật các ràng buộc khi backend khởi động.

Nếu dùng SQL Server đã cài sẵn trên máy thay vì Docker, bỏ qua phần Compose và chỉnh `DB_URL`
cho đúng host/port/instance của SQL Server. Cấu hình mặc định trong `application.yaml` là:

```text
jdbc:sqlserver://localhost:1433;databaseName=vietjob;encrypt=true;trustServerCertificate=true
```

### Chạy backend trên Windows

Đặt `DB_PASSWORD` là mật khẩu SQL Server login dùng cho ứng dụng (local có thể dùng `sa`):

```powershell
$env:DB_USERNAME = "sa"
$env:DB_PASSWORD = "your-local-sql-server-password"
Set-Location backend
.\mvnw.cmd spring-boot:run
```

`DB_URL`, `DB_USERNAME` và `DB_PASSWORD` có thể override bằng biến môi trường. Không commit file
`backend/.env` hoặc mật khẩu thật. Với database đã có schema nhưng chưa có Flyway history,
Flyway sẽ baseline ở version 1 rồi áp dụng migration `V2`; database rỗng sẽ chạy cả `V1` và `V2`.
Các Entity/Repository hiện vẫn là scaffold, nên ứng dụng chưa thể khởi động hoàn chỉnh cho tới khi
mapping JPA được triển khai.

**Tắt khi xong việc:**
```powershell
Set-Location backend
docker compose stop         # tắt container, giữ dữ liệu
# Lưu ý: docker compose down -v sẽ xoá volume SQL Server local
```

---

## 5. Nhật ký thay đổi

> Ghi theo thứ tự mới nhất lên trên. Mỗi dòng: ngày — việc đã làm.

- **2026-12-12** — Chốt SQL Server 2022 làm database chính thức thay cho cấu hình PostgreSQL cũ. Đưa schema 39 bảng vào Flyway `V1`, thêm `V2` để sửa unique nullable và tăng cường toàn vẹn dữ liệu; cập nhật SQL Server JDBC, Docker Compose và hướng dẫn cấu hình.
- **2026-08-07** — Scaffold khung frontend: khởi tạo React + Vite + TypeScript (`react-ts` template), cài Tailwind CSS v4 (qua `@tailwindcss/vite`), cài `react-router-dom`, `axios`, Redux Toolkit, `react-hook-form` + `zod`, `lucide-react`, `@stomp/stompjs` + `sockjs-client` (chuẩn bị cho WebSocket). Chạy `scaffold-frontend.sh` tạo 184 file rỗng khớp cấu trúc thiết kế, verify tổng 186 file (184 + `App.tsx`/`main.tsx` có sẵn từ Vite). Phát hiện 2 trang "Cẩm nang nghề nghiệp" + "Công cụ" trong `legacy-static/` chưa có bảng DB tương ứng — tạm xử lý như trang tĩnh trong `features/content/`.
- **2026-08-06** — Commit + push lên GitHub: `chore: scaffold backend structure (242 java files + 13 flyway migrations)` (commit `a85c93e`). 390 file thay đổi (9301 dòng thêm, 1648 dòng xoá) — bao gồm scaffold backend + xác nhận lại toàn bộ HTML cũ đã nằm đúng trong `frontend/legacy-static/`.
- **2026-08-XX** — Scaffold khung backend: chạy `scaffold-backend.sh` (tạo 242 file `.java` rỗng — 39 Entity, 39 Repository, 10 file config, 8 file shared, 12 module nghiệp vụ) và `scaffold-migrations.sh` (tạo 13 file Flyway `V1`–`V13` chỉ có header comment). Verify bằng `find ... | wc -l` ra đúng 243 file `.java` (242 + `BackendApplication.java` có sẵn) và 13 file `.sql`.
- **2026-08-XX** — Cài xong Docker Desktop (qua winget, sau khi gặp lỗi "installer already running" và vướng WSL2/virtualization chưa bật). Cấu hình ban đầu khi đó dùng `vietjob-postgres`, Redis và pgAdmin; đã được thay bằng SQL Server vào 2026-12-12.
- **2026-08-XX** — Phát hiện và xoá thư mục `backend/` chứa project .NET/C# không liên quan (nhầm lẫn từ trước), xoá luôn `backend_new/` rỗng tạo nhầm.
- **2026-08-XX** — Khởi tạo lại `backend/` bằng Spring Boot 4.1.0 (Java 21) qua Spring Initializr, sửa lỗi giải nén bị lồng thư mục con.
- **2026-08-XX** — Dời toàn bộ HTML/CSS/JS cũ (`Admin/`, `Component/`, `NhaTuyenDung/`, `Page/`, `img/`, `index.html`, `main.js`, `style.css`) từ root vào `frontend/legacy-static/`.
- **2026-08-XX** — Convert schema SQL gốc (MySQL) sang SQL Server theo yêu cầu ban đầu; đến 2026-12-12 chốt SQL Server làm database chính thức và chuyển schema vào Flyway.
- **2026-08-XX** — Viết file thiết kế cấu trúc project hợp nhất (backend Spring Boot + frontend React), đối chiếu đầy đủ với schema 43 bảng và các trang HTML cũ.

---

## 6. Việc cần làm tiếp theo (ưu tiên gần nhất)

1. Chạy Flyway `V1` + `V2` trên SQL Server local và kiểm tra schema đã tạo đủ.
2. Viết/mapping Entity JPA theo 39 bảng, bắt đầu từ `User`.
3. Hoàn thiện module auth backend rồi nối `features/auth/` frontend.
4. Tiếp tục theo module nghiệp vụ; làm messaging/WebSocket sau khi hoàn tất các luồng nền tảng.

---

## 7. Ghi chú migration

`V1__create_vietjob_schema.sql` là schema baseline SQL Server được trích từ database hiện có
(không chứa đường dẫn file database gắn với một máy cụ thể). `V2__harden_sqlserver_constraints.sql`
chứa các điều chỉnh có thể áp dụng lên database đã tồn tại. Không sửa migration đã chạy; mọi thay đổi
schema tiếp theo cần thêm migration mới (`V3`, `V4`, ...).
