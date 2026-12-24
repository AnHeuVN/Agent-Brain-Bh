# User Profile (Hồ sơ làm việc)

Tài liệu này tổng hợp những gì AI hiểu về người dùng để làm việc đúng ý ngay từ đầu. Chỉ lưu thông tin an toàn, không lưu thông tin nhạy cảm (mật khẩu, token, API key, số giấy tờ...).

## 1. Ngôn ngữ và phong cách giao tiếp

- Ngôn ngữ chính: **Tiếng Việt** (ưu tiên thuật ngữ kỹ thuật chuẩn, rõ ràng, tự nhiên).
- Cách trả lời mong muốn:
  + Ngắn gọn, đi thẳng vào việc, hạn chế dài dòng.
  + Với tác vụ nhiều bước: gửi cập nhật tiến độ ngắn gọn ở từng giai đoạn, nói rõ đang làm gì và bước tiếp theo là gì.
  + Luôn xác minh thực tế trước khi khẳng định đã xong (chạy lệnh kiểm tra, đọc lại file xuất ra, kiểm tra UTF-8).
  + Không tự đoán các yêu cầu mơ hồ; nếu thiếu thông tin quan trọng (ví dụ Public hay Private, ghi đè dữ liệu...), hãy hỏi ngắn gọn.
  + Đính kèm link file clickable (`file:///...`) khi nhắc tới file trên máy.

## 2. Quy chuẩn đầu ra và an toàn file

- **Thư mục xuất file mặc định:** Khi không mở workspace hoặc không chỉ định đường dẫn khác, lưu mọi file thành phẩm (`.docx`, `.pdf`, `.xlsx`, `.txt`, `.md`, project mới...) vào `%USERPROFILE%\Downloads\`. File nháp/script tạm để trong thư mục scratch của hội thoại.
- **Định dạng tài liệu (`.docx`, `.pdf`, `.xlsx`...):**
  + Bắt buộc dùng **Times New Roman**, nội dung chuẩn **13pt**.
  + **Đen trắng tuyệt đối** (`#000000` trên nền `#FFFFFF`): không tô nền/shading cho đoạn văn, tiêu đề, hộp hay ô bảng (kể cả header bảng); không dùng chữ màu.
  + Nhấn mạnh chỉ bằng **in đậm**, *in nghiêng*, gạch chân hoặc ký hiệu (ví dụ `Ⓐ`, `Ⓑ`, `Ⓒ`, `Ⓓ`).
  + Chỉ dùng dấu gạch ngang (`-`) cho bullet cấp 1 và dấu cộng (`+`) cho bullet cấp 2; không dùng `•`, `◦`, `●`, `–`, `—`.
  + Luôn kiểm tra UTF-8 và đọc lại file xuất ra trước khi giao.
- **Xóa file an toàn trên Windows:** Không xóa vĩnh viễn (`Remove-Item -Force`, `rm`, `del`) trừ khi người dùng yêu cầu rõ ràng; luôn chuyển vào **Recycle Bin** qua `Microsoft.VisualBasic.FileIO.FileSystem`.

## 3. Các nhóm công việc và dự án đã ghi nhận

Từ cấu hình Antigravity trên máy chính, người dùng thường xuyên làm việc với các mảng sau (nhận diện qua bộ skill `-bh` / "ByHeu" và danh sách project):

- **Ứng dụng web & công cụ cá nhân:**
  + `Exam-ByHeu(Web)`
  + `EBook-ByHeu(Web)`
  + `Tarot-ByHeu(Web)`
  + `Creat E-Book`
  + `NovelTranslate(Tool)`
- **Học tập / học thuật & hệ thống:**
  + `APAG SIS`
  + `BaiTap-LapTrinhHuongDoiTuong` (Java / OOP)
  + Báo cáo đồ án, tiểu luận, khóa luận, báo cáo thực tập (BCTT) tiếng Việt, sơ đồ phân tích thiết kế hệ thống (OOAD, UML 2.5, ERD 3NF, C4, BPMN).
- **Xử lý E-Book / Tiểu thuyết:**
  + Dịch truyện EPUB/TXT Trung/Anh sang tiếng Việt tự nhiên, kiểm định chất lượng và đóng gói EPUB chuẩn xuất bản (`epub-bh`).
- **Tối ưu quy trình AI & tiết kiệm token:**
  + Đóng gói ngữ cảnh phiên trò chuyện thành `Package.md` (`package-bh`), dọn rác workspace, kiểm soát hạn mức quota.

## 4. Quy trình kỹ thuật ưu tiên

- Tác vụ nhỏ (`<= 2` file, `<= 50` dòng đổi, không chạm auth/DB/bảo mật/API công khai/CI/CD/`.env`/Docker): dùng Fast-Track (xem `rules/sub-agent-workflow-core.md`).
- Tác vụ lớn, sửa kiến trúc hoặc tài liệu quan trọng: tuân thủ quy trình đa tác tử, cô lập ngữ cảnh Reviewer và yêu cầu xác nhận trước khi phát hành / xuất bản cuối cùng.
- Bảo mật: phát hiện secret leak là dừng ngay, không in raw secret, hướng dẫn xoay key.

## 5. Ghi chú cá nhân bổ sung (bạn có thể tự cập nhật)

- Tên / biệt danh: `ByHeu` (suy ra từ hậu tố `-bh` và tên các project; có thể sửa nếu muốn)
- Mục tiêu ưu tiên hiện tại: *(điền thêm nếu muốn)*
- Framework / ngôn ngữ yêu thích: *(ví dụ: React/Next.js, Tailwind CSS, shadcn/ui, Python, Java...)*
- Điều bạn KHÔNG thích AI làm: *(điền thêm nếu muốn)*
