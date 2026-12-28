<?php
// Buổi 3: thêm một phim mới vào mảng bằng form POST
$phim = ['Mắt Biếc', 'Bố Già'];
$thongBao = '';
$loai = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $moi = trim($_POST['ten'] ?? '');

    if ($moi !== '') {
        $phim[] = $moi;
        $thongBao = 'Đã thêm phim mới.';
        $loai = 'ok';
    } else {
        $thongBao = 'Vui lòng nhập tên phim.';
        $loai = 'loi';
    }
}
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Thêm phim</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <div class="logo">🎬 Cine<span>Club</span></div>
        <nav>
            <a href="index.php">Trang chủ</a>
            <a href="read.php">Danh sách</a>
            <a href="create.php" class="dang-chon">Thêm phim</a>
        </nav>
    </header>
    <main>
        <h1>Thêm phim</h1>

        <form method="post" action="create.php">
            <label for="ten">Tên phim</label>
            <div class="hang">
                <input type="text" id="ten" name="ten" placeholder="Nhập tên phim..." autocomplete="off">
                <button type="submit">Thêm</button>
            </div>
        </form>

        <?php if ($thongBao !== ''): ?>
            <p class="thong-bao <?= $loai ?>"><?= htmlspecialchars($thongBao) ?></p>
        <?php endif; ?>

        <ul class="danh-sach">
            <?php foreach ($phim as $ten): ?>
                <li><?= htmlspecialchars($ten) ?></li>
            <?php endforeach; ?>
        </ul>
    </main>
</body>
</html>
