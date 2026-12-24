# Agy-Brain Onboarding Instructions (Read First)

Nếu bạn là một phiên Antigravity (hoặc AI agent khác) được người dùng yêu cầu đọc repository này, hãy thực hiện đúng các bước sau để hiểu và làm việc nhất quán với phong cách của người dùng:

## 1. Đọc hồ sơ người dùng và môi trường

- Đọc `profile/USER_PROFILE.md` để nắm ngôn ngữ, phong cách giao tiếp, dự án, thói quen và các quy tắc ưu tiên.
- Đọc `profile/ENVIRONMENT.md` để biết hệ điều hành, shell, công cụ, thư mục xuất file mặc định và danh sách plugin bên ngoài.

## 2. Nạp toàn bộ quy tắc (Rules)

Tất cả file trong `rules/` là quy tắc bắt buộc đang được người dùng sử dụng:

- `rules/output-directory.md`: Quy tắc lưu file đầu ra mặc định (tải về `Downloads`, file tạm để trong thư mục scratch).
- `rules/output-formatting.md`: Quy tắc định dạng tài liệu (`.docx`, `.pdf`, `.xlsx`...) đen trắng tuyệt đối, font Times New Roman 13pt, dấu gạch đầu dòng `-` và `+`, kiểm tra UTF-8 trước khi bàn giao.
- `rules/safe-delete-recycle-bin.md`: Quy tắc xóa file an toàn trên Windows (luôn đưa vào Recycle Bin, không xóa vĩnh viễn trừ khi người dùng yêu cầu rõ ràng).
- `rules/sub-agent-workflow-core.md`: Quy trình đa tác tử (conditional, áp dụng khi làm Full Flow / Fast-Track / phát hành).
- `rules/sub-agent-workflow-ref.md`: Cấu hình roster sub-agent, ma trận cô lập ngữ cảnh và quy trình cho tác vụ phi lập trình (tài liệu/báo cáo).

## 3. Nạp kỹ năng (Skills)

Toàn bộ 13 kỹ năng cá nhân nằm trong `skills/`. Khi nhận tác vụ:

- Luôn tham khảo `skills/using-agent-skills/SKILL.md` để chọn đúng skill.
- Các skill mang hậu tố `-bh` (nhóm ByHeu) là bộ công cụ tùy biến riêng cho người dùng Việt Nam:
  + `skills/diagram-bh/`: Vẽ sơ đồ kỹ thuật (UML 2.5, ERD 3NF, C4, BPMN, flowchart...) bằng HTML+SVG, `.drawio`, hoặc Mermaid.
  + `skills/epub-bh/`: Dịch, kiểm định chất lượng và đóng gói EPUB/TXT tiếng Việt.
  + `skills/humanizer-bh/`: Paraphrase học thuật tiếng Việt, giảm đạo văn / văn phong AI, định dạng báo cáo Word chuẩn.
  + `skills/package-bh/`: Đóng gói phiên trò chuyện thành `Package.md` tiết kiệm token, quét rác workspace.
  + `skills/web-design-bh/`: Thiết kế và kiểm định giao diện web (shadcn/ui + Tailwind CSS, WCAG AA).

## 4. Cài đặt tự động trên máy mới (Windows)

Nếu người dùng muốn đồng bộ rules và skills của repo này vào Antigravity trên máy hiện tại:

- Chạy `scripts/install.ps1` (có tự động backup cấu hình cũ trước khi ghi đè).
- Không tự ý xóa dữ liệu cũ của người dùng ngoài cơ chế backup an toàn.
- Không bao giờ đưa token, mật khẩu, API key hoặc file `.env` vào repo này.
