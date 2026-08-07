# VietJob — Hệ Thống Web Tuyển Dụng & Tạo CV

> File này là tài liệu **sống** — cập nhật liên tục mỗi khi có thay đổi lớn về cấu trúc,
> công nghệ, hoặc tiến độ. Xem phần **Nhật ký thay đổi** ở cuối để biết lịch sử.

---

## 1. Tech Stack

| Thành phần | Công nghệ | Ghi chú |
|---|---|---|
| Backend | Spring Boot **4.1.0**, Java **21** | Maven project, package gốc `com.vietjob.backend` |
| Database | PostgreSQL 16 | Chạy qua Docker container `vietjob-postgres` |
| Cache | Redis 7 | Chạy qua Docker container `vietjob-redis` |
| DB Admin UI | pgAdmin 4 | Chạy qua Docker container `vietjob-pgadmin`, truy cập `localhost:5050` |
| Frontend | React 18 + TypeScript + Tailwind | **CHƯA khởi tạo project thật**, hiện chỉ có bản HTML/CSS/JS tĩnh cũ trong `frontend/legacy-static/` để tham chiếu UI |
| Migration | Flyway | Sẽ viết version `V1`...`V13` theo schema 43 bảng |
| Containerize | Docker Desktop (WSL2 backend) | Đã cài và verify OK trên máy dev |

---

## 2. Cấu trúc thư mục gốc (hiện tại)

```
VietJob/
├── .claude/                  # Cấu hình Claude Code (không phải code app)
├── .git/
├── backend/                  # Spring Boot project — ĐÃ tạo khung, CHƯA có code nghiệp vụ
│   ├── .mvn/
│   ├── src/main/java/com/vietjob/backend/BackendApplication.java
│   ├── src/main/resources/application.yaml   # CHƯA cấu hình kết nối DB
│   ├── src/main/resources/db/migration/       # RỖNG — chưa có file Flyway nào
│   ├── src/test/java/.../BackendApplicationTests.java
│   ├── docker-compose.yml    # postgres + redis + pgadmin — ĐÃ chạy OK
│   ├── pom.xml
│   ├── mvnw / mvnw.cmd
│   └── HELP.md
├── frontend/
│   └── legacy-static/        # Bản HTML/CSS/JS cũ dời từ root vào, CHỈ để tham khảo UI
│       ├── Admin/            # 16 trang quản trị viên
│       ├── Component/        # Header/Footer + các Modal dùng chung
│       ├── NhaTuyenDung/     # 15 trang nhà tuyển dụng
│       ├── Page/             # 9 nhóm trang: auth, việc làm, công ty, CV, hồ sơ, ứng tuyển...
│       ├── img/
│       ├── index.html / main.js / style.css
│   # src/ (project React thật) — CHƯA khởi tạo
├── database/
│   ├── vietjob_schema_mysql.sql        # bản gốc, chỉ để đối chiếu ERD
│   └── vietjob_schema_sqlserver.sql    # bản convert SQL Server, KHÔNG dùng trực tiếp (backend chạy Postgres)
├── docs/                     # CHƯA có nội dung
└── README.md                 # file này
```

> **Lưu ý:** trước đây có nhầm 1 thư mục `backend/` chứa project **.NET/C#** không liên quan tới VietJob
> (dính do OneDrive hoặc thao tác nhầm) — đã xác nhận và **xoá sạch**. Cũng có 1 lần gõ lệnh sai tạo ra
> `backend_new/` rỗng — đã xoá. Thư mục `backend/` hiện tại là Spring Boot project mới, sạch, tạo lại từ đầu.

---

## 3. Trạng thái hiện tại (checklist)

### Hạ tầng / Môi trường
- [x] Cài JDK 24 (build vẫn target Java 21 qua `pom.xml`, không xung đột)
- [x] Cài WSL2
- [x] Cài Docker Desktop (qua `winget install Docker.DockerDesktop`, bản 29.6.2)
- [x] Tạo `docker-compose.yml` (postgres 16 + redis 7 + pgadmin4)
- [x] `docker compose up -d` chạy thành công, 3 container đều `Up`
- [ ] Cập nhật `application.yaml` để Spring Boot kết nối Postgres + Redis (**đang làm dở**)
- [ ] Chạy `./mvnw spring-boot:run` verify kết nối DB thành công

### Backend (Spring Boot)
- [x] Khởi tạo project qua Spring Initializr (Web, Data JPA, Security, PostgreSQL Driver, Validation, Flyway, DevTools)
- [x] Giải nén đúng vào `backend/` (đã sửa lỗi lồng thư mục `backend/backend/`)
- [x] **Scaffold khung thư mục + file rỗng đúng theo thiết kế** (script `scaffold-backend.sh` + `scaffold-migrations.sh`)
  - 243 file `.java` (242 file scaffold mới + `BackendApplication.java` có sẵn từ Initializr)
  - 13 file Flyway migration `V1`–`V13` (mới có header comment, CHƯA có `CREATE TABLE` thật)
- [ ] Viết nội dung SQL thật cho 13 file Flyway migration
- [ ] Viết nội dung 39 Entity (`domain/`) — hiện là class rỗng
- [ ] Viết custom query method cho 39 Repository — hiện chỉ có `extends JpaRepository`
- [ ] Module `auth/` (User, OAuth, OTP, PasswordReset) — khung đã có, chưa có logic
- [ ] Module `candidate/`, `cv/`, `company/`, `job/`, `application/` — khung đã có, chưa có logic
- [ ] Module `candidatepool/`, `messaging/` (WebSocket STOMP), `ai/` — khung đã có, chưa có logic
- [ ] Module `payment/`, `notification/`, `admin/` — khung đã có, chưa có logic

### Frontend (React)
- [x] Dời HTML/CSS/JS cũ vào `frontend/legacy-static/` để tham chiếu
- [x] Khởi tạo project React (Vite + TypeScript, template `react-ts`)
- [x] Cài Tailwind CSS (`@tailwindcss/vite`, cấu hình qua `@import "tailwindcss"` trong `index.css`)
- [x] Cài thư viện chính: `react-router-dom`, `axios`, `@reduxjs/toolkit` + `react-redux`, `react-hook-form` + `zod` + `@hookform/resolvers`, `lucide-react`, `@stomp/stompjs` + `sockjs-client` (WebSocket), `clsx`
- [x] Đổi tên project trong `package.json` → `vietjob-frontend`
- [x] **Scaffold khung thư mục + file rỗng đúng theo thiết kế** (script `scaffold-frontend.sh`) — 186 file `.ts`/`.tsx` (184 file scaffold mới + `App.tsx`, `main.tsx` có sẵn từ Vite): `app/`, `shared/` (component/hook/util/type/schema/constant/api), 12 module `features/*`, `layouts/`, `pages/`
- [x] Phát hiện 2 nhóm trang chưa có backend tương ứng (Cẩm nang nghề nghiệp, Công cụ) — tạm scaffold `features/content/` dạng trang tĩnh, không gọi API, chờ quyết định sau
- [ ] Viết logic thật cho từng feature (đang là stub `// TODO`)
- [ ] Nối `axiosClient.ts` với backend Spring Boot thật
- [ ] Nối `useWebSocket.ts` với `messaging/` (WebSocket STOMP) để chạy real-time
- [ ] Route thật trong `app/router.tsx` (`react-router-dom`)

### Tài liệu
- [x] Schema SQL gốc (MySQL, 43 bảng) — đã có
- [x] Schema convert SQL Server — đã có (không dùng trực tiếp, chỉ tham chiếu)
- [x] File thiết kế cấu trúc project hợp nhất (`vietjob-project-structure.md`)
- [x] README.md theo dõi tiến độ — file này

---

## 4. Hướng dẫn chạy project (cho lần sau / máy khác)

```bash
# 1. Bật Docker Desktop trước (mở app, đợi icon cá voi ổn định)

# 2. Bật database + cache
cd backend
docker compose start        # nếu lần đầu thì dùng: docker compose up -d
docker ps                   # kiểm tra 3 container đều Up

# 3. Chạy backend
./mvnw spring-boot:run
```

Truy cập:
- API: `http://localhost:8080`
- pgAdmin: `http://localhost:5050` (đăng nhập `admin@vietjob.com` / `admin123`)

**Tắt khi xong việc:**
```bash
docker compose stop         # tắt container, GIỮ dữ liệu
# (không dùng "docker compose down -v" trừ khi muốn XOÁ SẠCH dữ liệu DB)
```

---

## 5. Nhật ký thay đổi

> Ghi theo thứ tự mới nhất lên trên. Mỗi dòng: ngày — việc đã làm.

- **2026-08-07** — Scaffold khung frontend: khởi tạo React + Vite + TypeScript (`react-ts` template), cài Tailwind CSS v4 (qua `@tailwindcss/vite`), cài `react-router-dom`, `axios`, Redux Toolkit, `react-hook-form` + `zod`, `lucide-react`, `@stomp/stompjs` + `sockjs-client` (chuẩn bị cho WebSocket). Chạy `scaffold-frontend.sh` tạo 184 file rỗng khớp cấu trúc thiết kế, verify tổng 186 file (184 + `App.tsx`/`main.tsx` có sẵn từ Vite). Phát hiện 2 trang "Cẩm nang nghề nghiệp" + "Công cụ" trong `legacy-static/` chưa có bảng DB tương ứng — tạm xử lý như trang tĩnh trong `features/content/`.
- **2026-08-06** — Commit + push lên GitHub: `chore: scaffold backend structure (242 java files + 13 flyway migrations)` (commit `a85c93e`). 390 file thay đổi (9301 dòng thêm, 1648 dòng xoá) — bao gồm scaffold backend + xác nhận lại toàn bộ HTML cũ đã nằm đúng trong `frontend/legacy-static/`.
- **2026-08-XX** — Scaffold khung backend: chạy `scaffold-backend.sh` (tạo 242 file `.java` rỗng — 39 Entity, 39 Repository, 10 file config, 8 file shared, 12 module nghiệp vụ) và `scaffold-migrations.sh` (tạo 13 file Flyway `V1`–`V13` chỉ có header comment). Verify bằng `find ... | wc -l` ra đúng 243 file `.java` (242 + `BackendApplication.java` có sẵn) và 13 file `.sql`.
- **2026-08-XX** — Cài xong Docker Desktop (qua winget, sau khi gặp lỗi "installer already running" và vướng WSL2/virtualization chưa bật). 3 container `vietjob-postgres`, `vietjob-redis`, `vietjob-pgadmin` chạy thành công.
- **2026-08-XX** — Phát hiện và xoá thư mục `backend/` chứa project .NET/C# không liên quan (nhầm lẫn từ trước), xoá luôn `backend_new/` rỗng tạo nhầm.
- **2026-08-XX** — Khởi tạo lại `backend/` bằng Spring Boot 4.1.0 (Java 21) qua Spring Initializr, sửa lỗi giải nén bị lồng thư mục con.
- **2026-08-XX** — Dời toàn bộ HTML/CSS/JS cũ (`Admin/`, `Component/`, `NhaTuyenDung/`, `Page/`, `img/`, `index.html`, `main.js`, `style.css`) từ root vào `frontend/legacy-static/`.
- **2026-08-XX** — Convert schema SQL gốc (MySQL) sang SQL Server theo yêu cầu ban đầu (sau đó xác định backend thật dùng PostgreSQL, 2 file SQL này chỉ giữ làm tài liệu tham chiếu ERD).
- **2026-08-XX** — Viết file thiết kế cấu trúc project hợp nhất (backend Spring Boot + frontend React), đối chiếu đầy đủ với schema 43 bảng và các trang HTML cũ.

---

## 6. Việc cần làm tiếp theo (ưu tiên gần nhất)

1. Chạy `scaffold-frontend.sh` thành công, verify 184 file
2. Cập nhật `backend/src/main/resources/application.yaml` — kết nối Postgres (`localhost:5432/vietjob`) + Redis (`localhost:6379`)
3. Chạy `./mvnw spring-boot:run` verify kết nối OK
4. Viết nội dung thật cho `V1__create_user_auth.sql` (Flyway) + `User.java` (Entity đầu tiên, hiện đang rỗng) — bắt đầu module `auth/` backend
5. Viết logic thật cho `features/auth/` frontend, nối `axiosClient.ts` gọi thử API `auth/` vừa xong
6. Từ đó build tiếp theo đúng thứ tự ở mục **4** trong file `vietjob-project-structure.md` — module nào xong backend thì nối frontend module đó luôn, tránh code dồn 1 phía
7. Module `messaging/` làm sau cùng (khi các module nền tảng đã xong) — nối WebSocket STOMP giữa `ChatWebSocketController` (backend) và `useWebSocket.ts` (frontend)

---

## 7. Ghi chú kỹ thuật — 2 script scaffold

Nằm trong `backend/`: `scaffold-backend.sh` (tạo 242 file `.java`) và `scaffold-migrations.sh`
(tạo 13 file Flyway). Cả 2 **chỉ tạo khung, không chứa logic nghiệp vụ** — an toàn chạy lại
nhiều lần miễn thư mục đích chưa có file trùng tên (nếu trùng, `cat > file` sẽ **ghi đè**, cẩn
thận không chạy lại sau khi đã code vào các file này).