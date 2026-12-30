# Sơ đồ quan hệ (ERD) – cơ sở dữ liệu cineclub

```mermaid
erDiagram
    the_loai ||--o{ phim : "co nhieu"
    phim ||--o{ suat_chieu : "co nhieu"

    the_loai {
        INT id PK
        VARCHAR ten
        VARCHAR mo_ta
    }
    phim {
        INT id PK
        VARCHAR ten
        INT the_loai_id FK
        DATE ngay_khoi_chieu
        INT thoi_luong
    }
    suat_chieu {
        INT id PK
        INT phim_id FK
        DATETIME bat_dau
        VARCHAR phong
        DECIMAL gia_ve
    }
```

| Khoá ngoại | Nối tới | Ý nghĩa |
|---|---|---|
| `phim.the_loai_id` | `the_loai.id` | Một thể loại có nhiều phim, mỗi phim thuộc một thể loại. |
| `suat_chieu.phim_id` | `phim.id` | Một phim có nhiều suất chiếu, mỗi suất chiếu thuộc một phim. |
