<?php
// Buổi 2: đọc danh sách từ mảng
$phim = ['Mắt Biếc', 'Bố Già'];
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Danh sách phim</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <div class="logo">🎬 Cine<span>Club</span></div>
        <nav>
            <a href="index.php">Trang chủ</a>
            <a href="read.php" class="dang-chon">Danh sách</a>
            <a href="create.php">Thêm phim</a>
        </nav>
    </header>
    <main>
        <h1>Danh sách phim</h1>
        <p class="mo-ta">Những bộ phim đang có trong câu lạc bộ</p>
        <ul class="danh-sach">
            <?php foreach ($phim as $ten): ?>
                <li><?= htmlspecialchars($ten) ?></li>
            <?php endforeach; ?>
        </ul>
    </main>
</body>
</html>
