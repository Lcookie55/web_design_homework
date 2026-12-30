-- INS3064 - Tuần 2: 5 câu lệnh SQL cốt lõi
-- Chạy schema_seed.sql trước, rồi chạy lần lượt từng câu.
USE cineclub;

-- 1. SELECT có ORDER BY: phim mới nhất đứng đầu
SELECT id, ten, ngay_khoi_chieu FROM phim ORDER BY ngay_khoi_chieu DESC;

-- 2. SELECT có WHERE: phim dài hơn 120 phút
SELECT id, ten, thoi_luong FROM phim WHERE thoi_luong > 120;

-- 3. INSERT: thêm một phim mới (id tự tăng)
INSERT INTO phim (ten, the_loai_id, ngay_khoi_chieu, thoi_luong)
VALUES ('Đất Rừng Phương Nam', 2, '2023-10-20', 110);

-- 4. UPDATE có WHERE id: đổi giá vé của đúng một suất chiếu
UPDATE suat_chieu SET gia_ve = 70000.00 WHERE id = 1;

-- 5. DELETE có WHERE id: xoá đúng một suất chiếu
DELETE FROM suat_chieu WHERE id = 6;
