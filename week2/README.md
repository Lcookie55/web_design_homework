# INS3064 – Bài tập Tuần 2

Sinh viên: Lê Quang Hưng – 24070084

- `schema_seed.sql`: tạo CSDL `cineclub` gồm 3 bảng, khoá chính, khoá ngoại và dữ liệu mẫu.
- `queries_week2.sql`: SELECT có ORDER BY, SELECT có WHERE, INSERT, UPDATE, DELETE.
- `erd.md`: sơ đồ quan hệ giữa các bảng.

## Chạy

1. Mở XAMPP Control Panel, bật Apache và MySQL.
2. Vào http://localhost/phpmyadmin, chọn tab **Import**, chọn `schema_seed.sql`.
3. Mở tab **SQL**, chạy từng câu trong `queries_week2.sql`.

Lưu ý: chạy lại `schema_seed.sql` sẽ xoá 3 bảng và nạp lại dữ liệu mẫu ban đầu.
