<?php
// Buổi 1: biến, hằng số và echo
define('TEN_CLB', 'CineClub');

$hoTen = 'Lê Quang Hưng';
$maSV  = '24070084';
$tuan  = 1;
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Trang chủ - Tuần 1</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <div class="logo">🎬 Cine<span>Club</span></div>
        <nav>
            <a href="index.php" class="dang-chon">Trang chủ</a>
            <a href="read.php">Danh sách</a>
            <a href="create.php">Thêm phim</a>
        </nav>
    </header>
    <main class="hero">
        <?php
        echo '<h1>Chào mừng đến với ' . htmlspecialchars(TEN_CLB) . '</h1>';
        echo '<p class="mo-ta">Câu lạc bộ dành cho những người yêu điện ảnh</p>';

        echo '<section class="thong-tin">';
        echo '<div><small>Sinh viên</small><strong>' . htmlspecialchars($hoTen) . '</strong></div>';
        echo '<div><small>Mã sinh viên</small><strong>' . htmlspecialchars($maSV) . '</strong></div>';
        echo '<div><small>Bài tập tuần</small><strong>' . $tuan . '</strong></div>';
        echo '</section>';
        ?>
        <a class="nut" href="read.php">Xem danh sách phim</a>
    </main>
</body>
</html>
