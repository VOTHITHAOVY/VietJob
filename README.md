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
| Frontend | React 19 + TypeScript + Vite + Tailwind CSS 4 | Ứng dụng nằm trong `frontend/src/`, chia theo `features/`, `shared/`, `layouts/` và `app/` |
| Migration | Flyway | Có 13 file migration dạng khung; chưa có câu lệnh tạo bảng hoàn chỉnh |
| Containerize | Docker Compose | Cấu hình PostgreSQL, Redis và pgAdmin nằm trong `backend/docker-compose.yml` |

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
│   │   ├── db/migration/                 # V1–V13 (khung SQL)
│   │   └── application.yaml
│   ├── src/test/java/
│   ├── docker-compose.yml                # PostgreSQL + Redis + pgAdmin
│   ├── pom.xml
│   └── mvnw / mvnw.cmd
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
- [x] Tạo `docker-compose.yml` (postgres 16 + redis 7 + pgadmin4)
- [x] `docker compose up -d` chạy thành công, 3 container đều `Up`
- [ ] Cấu hình kết nối Spring Boot tới PostgreSQL (hiện `application.yaml` chỉ có tên ứng dụng)
- [ ] Thêm cấu hình Redis vào backend nếu các tính năng cần dùng cache
- [ ] Chạy backend và xác minh kết nối database sau khi hoàn tất cấu hình

### Backend (Spring Boot)
- [x] Khởi tạo project qua Spring Initializr (Web, Data JPA, Security, PostgreSQL Driver, Validation, Flyway, DevTools)
- [x] Giải nén đúng vào `backend/` (đã sửa lỗi lồng thư mục `backend/backend/`)
- [x] Tổ chức backend theo module nghiệp vụ (`auth/`, `job/`, `company/`, `application/`...) và lớp dùng chung (`domain/`, `repository/`, `shared/`)
- [x] Tạo khung 13 file Flyway migration `V1`–`V13`
- [ ] Hoàn thiện SQL migration (hiện các file mới là ghi chú TODO, chưa có `CREATE TABLE`)
- [ ] Viết nội dung 39 Entity (`domain/`) — hiện là class rỗng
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
- [x] Schema SQL gốc (MySQL, 43 bảng) — đã có
- [x] Schema convert SQL Server — đã có (không dùng trực tiếp, chỉ tham chiếu)
- [x] File thiết kế cấu trúc project hợp nhất (`vietjob-project-structure.md`)
- [x] README.md theo dõi tiến độ — file này

---

## 4. Chạy project

```bash
# Frontend
cd frontend
npm install
npm run dev
```

Frontend chạy bằng Vite; các màn hình và API của VietJob vẫn đang trong giai đoạn scaffold.

```powershell
# Backend dependencies
cd backend
docker compose up -d

# Backend (sau khi cấu hình datasource trong application.yaml)
.\mvnw.cmd spring-boot:run
```

`application.yaml` hiện chưa có cấu hình kết nối PostgreSQL, nên cần hoàn thiện datasource trước khi chạy backend.
pgAdmin, nếu cần, được phục vụ tại `http://localhost:5050`.

**Tắt khi xong việc:**
```bash
cd backend
docker compose stop         # tắt container, giữ dữ liệu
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