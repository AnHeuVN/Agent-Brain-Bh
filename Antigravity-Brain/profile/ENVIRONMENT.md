# Environment & Installed Plugins

Tài liệu mô tả môi trường chuẩn trên máy chính để Antigravity trên máy mới biết cần những công cụ và plugin nào.

## 1. Hệ điều hành & Shell

- OS: Windows
- Shell mặc định: Windows PowerShell 5.1 (không dùng `&&` / `||`; dùng `;` và kiểm tra `$LASTEXITCODE` / `$?`, ưu tiên cmdlet PowerShell thay vì lệnh POSIX).
- Đường dẫn cấu hình Antigravity toàn cục: `%USERPROFILE%\.gemini\config\`
  + Rules: `%USERPROFILE%\.gemini\config\rules\`
  + Skills: `%USERPROFILE%\.gemini\config\skills\`
  + Plugins: `%USERPROFILE%\.gemini\config\plugins\`
- Thư mục đầu ra mặc định: `%USERPROFILE%\Downloads\`

## 2. Công cụ cần có trên máy mới

- Git (đã xác thực GitHub qua HTTPS Credential Manager hoặc SSH).
- Python (`py` launcher, dùng cho script trong `epub-bh`, `humanizer-bh`, `package-bh`).
- Node.js / `npx` (dùng cho `find-skills` và `shadcn`).
- GitHub CLI (`gh`) - tùy chọn, giúp tạo repo và push nhanh từ terminal.

## 3. Plugins đang cài trên máy chính

| Plugin | Phiên bản | Nguồn / Ghi chú |
| :--- | :--- | :--- |
| `agy-skill-bh` | `1.0.0` | Local bundle chứa 11 skills và 5 rules (bản mới nhất của skills và rules đã được sao lưu trực tiếp trong repo `Agent-Brain-Bh` này). |
| `agy-fast` | `0.3.5` | https://github.com/INK-Q/agy-fast (MCP server `agy-fast_fast` tối ưu batch search, outline, read_slices, apply_edits, run_checks). |
| `agy-powertools` | `2.20.7` | Plugin mở rộng tiện ích Antigravity. |
| `chrome-devtools-plugin` | `1.14.0` | https://github.com/ChromeDevTools/chrome-devtools-mcp (debug web, a11y, LCP, cookies, memory). |
| `superpowers` | `7.0.2-agy.a9b6a98c` | https://github.com/obra/superpowers (bộ kỹ năng quy trình phát triển phần mềm nâng cao). |
| `agy-supplier-models` | - | Plugin quản lý/tích hợp model bổ sung (nếu có dùng). |

## 4. Hooks & Lưu ý

- Máy chính có cấu hình hook `impeccable` trong `%USERPROFILE%\.gemini\config\hooks.json` (tự bỏ qua nếu không tồn tại file script).
- Repo `Agy-Brain` **không** lưu binary của các plugin bên thứ ba để giữ repo gọn nhẹ; khi cài máy mới, hãy cài lại các plugin cần thiết từ nguồn gốc ở bảng trên.
