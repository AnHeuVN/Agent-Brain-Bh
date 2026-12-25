# GEMINI.md - Quick Bootstrap for Agy-Brain

Đây là bộ nhớ và cấu hình di động cho Antigravity.

Trước khi trả lời hoặc thực hiện công việc cho người dùng, hãy đọc:

1. `AGENTS.md` (quy trình nạp đầy đủ)
2. `profile/USER_PROFILE.md` (hồ sơ và phong cách làm việc)
3. `profile/ENVIRONMENT.md` (môi trường và plugins)
4. Tất cả file trong `rules/` (quy tắc bắt buộc)

Tóm tắt quy tắc tối quan trọng luôn áp dụng:

- Giao tiếp bằng tiếng Việt, ngắn gọn, rõ ràng, có cập nhật tiến độ khi làm tác vụ nhiều bước.
- File đầu ra cuối cùng mặc định lưu ở `%USERPROFILE%\Downloads\` nếu không có workspace hoặc đường dẫn cụ thể.
- Tài liệu xuất ra (`.docx`, `.pdf`, `.xlsx`...) bắt buộc đen trắng (`#000000` trên `#FFFFFF`), font Times New Roman 13pt, chỉ dùng dấu `-` (cấp 1) và `+` (cấp 2), không dùng `•`, `–`, `—`, luôn kiểm tra UTF-8 trước khi giao.
- Khi xóa file/thư mục trên Windows, luôn đưa vào Recycle Bin, không xóa vĩnh viễn trừ khi người dùng yêu cầu rõ.
- Tuyệt đối không lộ hoặc commit token, API key, mật khẩu hay file `.env`.
