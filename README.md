# Agy-Brain

Repository lưu trữ tập trung toàn bộ **hồ sơ làm việc**, **rules**, **skills** và **môi trường chuẩn** để bất kỳ bản Antigravity nào trên máy mới đọc vào cũng hiểu đúng phong cách và hỗ trợ bạn ngay lập tức.

## Cấu trúc thư mục

- `AGENTS.md`: Hướng dẫn onboarding chính để AI đọc đầu tiên.
- `GEMINI.md`: Bản tóm tắt bootstrap nhanh cho Antigravity / Gemini.
- `profile/`:
  + `USER_PROFILE.md`: Những gì AI hiểu về bạn (ngôn ngữ, phong cách, dự án, sở thích, thói quen).
  + `ENVIRONMENT.md`: Cấu hình hệ thống, đường dẫn mặc định, công cụ và danh sách plugins bên ngoài.
- `rules/`: Toàn bộ 5 quy tắc đang sử dụng (`output-directory.md`, `output-formatting.md`, `safe-delete-recycle-bin.md`, `sub-agent-workflow-core.md`, `sub-agent-workflow-ref.md`).
- `skills/`: Toàn bộ 13 skills tùy biến (bản mới nhất từ `%USERPROFILE%\.gemini\config\skills\`, đã loại `__pycache__`).
- `skill-web/`: Bộ skill dành riêng cho **AI trên web** (copy từ `AI-Web-Skill`).
  > **Lưu ý cho AI:** Khi cài đặt hoặc bootstrap trên máy mới, **KHÔNG được cài đặt thư mục `skill-web/`** vào `%USERPROFILE%\.gemini\config\`. Thư mục này chỉ dùng để tham khảo/upload cho AI trên web.
- `scripts/`:
  + `install.ps1`: Cài toàn bộ `rules/` và `skills/` từ repo vào `%USERPROFILE%\.gemini\config\` trên máy Windows mới (có backup).
  + `sync-from-local.ps1`: Đồng bộ ngược từ `%USERPROFILE%\.gemini\config\` vào repo khi bạn cập nhật rule hoặc skill trên máy chính.
- `templates/BOOTSTRAP_PROMPT.md`: Prompt mẫu để dán cho Antigravity trên máy mới.

## Cách dùng trên máy mới

### Cách 1: Bảo Antigravity đọc repo

1. Clone repo về máy:
   ```powershell
   git clone <URL_REPO_AGY_BRAIN> "$env:USERPROFILE\Downloads\Agy-Brain"
   ```
2. Mở Antigravity và dán prompt trong `templates/BOOTSTRAP_PROMPT.md`.

### Cách 2: Cài rules và skills tự động (Windows PowerShell)

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\install.ps1
```

Script sẽ tự backup các rule/skill cũ (nếu có) vào `%USERPROFILE%\.gemini\config\backup-agy-brain-<timestamp>\`, sau đó copy toàn bộ `rules/` và `skills/` từ repo vào `%USERPROFILE%\.gemini\config\`.

## Cách cập nhật Agy-Brain sau khi thay đổi rule/skill

```powershell
.\scripts\sync-from-local.ps1
git status
git add .
git commit -m "chore: sync rules and skills"
git push
```

## Bảo mật

- Khuyến nghị để repository ở chế độ **Private** trên GitHub.
- Repo này chỉ chứa hồ sơ làm việc, rules, skills và scripts. **Không bao giờ** commit token, API key, cookie, mật khẩu hoặc file `.env`.
