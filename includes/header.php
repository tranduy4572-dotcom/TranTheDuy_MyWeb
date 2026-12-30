
<?php require_once __DIR__ . "/../config/app.php"; ?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MyShop | Thiết bị công nghệ</title>
    <link rel="stylesheet" href="<?= htmlspecialchars(BASE_URL . '/assets/styles.css', ENT_QUOTES, 'UTF-8') ?>">
</head>
<body>
    <nav class="navbar">
        <a class="brand" href="index.php">Myshop</a>
        <ul class="menu">
            <li><a class="active" href="index.php">Trang chủ</a></li>
            <li><a href="#categories">Danh mục</a></li>
            <li class="dropdown">
            <a href="#categories">Sản phẩm</a>
            <ul class="submenu">
                <li><a href="#categories">Thiết bị công nghệ</a></li>
                <li><a href="#categories">Phụ kiện</a></li>
            </ul>
        </li>
        <li><a href="#footer">Liên hệ</a></li>
    
      </ul>
      <form class="search">
        <input type="search" placeholder="Tìm kiếm..." aria-label="Tìm kiếm">
        <button type="submit">Tìm</button>
      </form>
    </nav>
</head>
<body>
    