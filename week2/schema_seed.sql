-- INS3064 - Tuần 2: cơ sở dữ liệu CineClub
-- Quan hệ: the_loai 1-N phim 1-N suat_chieu

CREATE DATABASE IF NOT EXISTS cineclub CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cineclub;
SET NAMES utf8mb4;

DROP TABLE IF EXISTS suat_chieu;
DROP TABLE IF EXISTS phim;
DROP TABLE IF EXISTS the_loai;

CREATE TABLE the_loai (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    ten      VARCHAR(100) NOT NULL UNIQUE,
    mo_ta    VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE phim (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    ten              VARCHAR(150) NOT NULL,
    the_loai_id      INT NOT NULL,
    ngay_khoi_chieu  DATE NOT NULL,
    thoi_luong       INT NOT NULL COMMENT 'phút',
    CONSTRAINT fk_phim_the_loai FOREIGN KEY (the_loai_id) REFERENCES the_loai(id)
) ENGINE=InnoDB;

CREATE TABLE suat_chieu (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    phim_id     INT NOT NULL,
    bat_dau     DATETIME NOT NULL,
    phong       VARCHAR(20) NOT NULL,
    gia_ve      DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_suat_chieu_phim FOREIGN KEY (phim_id) REFERENCES phim(id) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO the_loai (id, ten, mo_ta) VALUES
    (1, 'Tình cảm',  'Chuyện tình yêu'),
    (2, 'Gia đình',  'Quan hệ trong gia đình'),
    (3, 'Hành động', 'Rượt đuổi, võ thuật'),
    (4, 'Âm nhạc',   'Phim về âm nhạc và nghệ sĩ'),
    (5, 'Hoạt hình', 'Phim cho mọi lứa tuổi');

INSERT INTO phim (id, ten, the_loai_id, ngay_khoi_chieu, thoi_luong) VALUES
    (1, 'Mắt Biếc',    1, '2019-12-20', 117),
    (2, 'Bố Già',      2, '2021-03-05', 128),
    (3, 'Mai',         1, '2024-02-10', 131),
    (4, 'Lật Mặt 7',   2, '2024-04-26', 138),
    (5, 'Em và Trịnh', 4, '2022-06-10', 136),
    (6, 'Nhà Bà Nữ',   2, '2023-01-22', 102);

INSERT INTO suat_chieu (id, phim_id, bat_dau, phong, gia_ve) VALUES
    (1, 1, '2027-01-04 18:00:00', 'P1', 60000.00),
    (2, 2, '2027-01-04 20:30:00', 'P2', 65000.00),
    (3, 3, '2027-01-05 19:00:00', 'P1', 75000.00),
    (4, 4, '2027-01-06 17:45:00', 'P3', 80000.00),
    (5, 5, '2027-01-07 19:15:00', 'P2', 55000.00),
    (6, 3, '2027-01-08 21:00:00', 'P3', 75000.00);
