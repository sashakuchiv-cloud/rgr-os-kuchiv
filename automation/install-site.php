<?php
declare(strict_types=1);
define('WP_INSTALLING', true);
$_SERVER['HTTP_HOST'] = 'oleksandra-kuchiv.local';
$_SERVER['HTTPS'] = 'on';
require '/var/www/html/wp-load.php';
require_once ABSPATH . 'wp-admin/includes/upgrade.php';
$passwordFile = '/tmp/rgr-admin-password';
if (!is_blog_installed()) {
    $password = trim(file_get_contents($passwordFile));
    if ($password === '') { throw new RuntimeException('Admin password missing'); }
    wp_install('РГР Олександри Кучів — WordPress і Docker Compose', 'rgr_admin', 'rgr@example.invalid', false, '', $password, 'uk');
    echo "WORDPRESS_INSTALLED\n";
} else {
    echo "WORDPRESS_ALREADY_INSTALLED\n";
}
update_option('siteurl', 'https://oleksandra-kuchiv.local');
update_option('home', 'https://oleksandra-kuchiv.local');
$body = <<<'HTML'
<h1>Розрахунково-графічна робота з операційних систем</h1>
<p><strong>Олександра Кучів, група ПП-14.</strong> Навчальний вебзастосунок WordPress розгорнуто за допомогою Docker Compose.</p>
<p>Сторінка демонструє поділ вебзастосунку на окремі сервіси, збереження даних у томах і захищене з'єднання HTTPS.</p>
<h2>Архітектура</h2>
<ul>
<li><strong>MySQL 8.4</strong> зберігає дані сайту в постійному томі <code>dbdata</code>.</li>
<li><strong>WordPress/PHP-FPM</strong> виконує PHP-код і взаємодіє з базою у внутрішній мережі Compose.</li>
<li><strong>Nginx</strong> обслуговує HTTP та HTTPS, перенаправляє HTTP на HTTPS і передає PHP-запити через FastCGI.</li>
</ul>
<h2>Безпека й автоматизація</h2>
<p>Для локального домену використано самопідписний сертифікат OpenSSL. Щоденний таймер перевіряє строк його дії і за потреби оновлює сертифікат. Секрети бази даних та приватний ключ виключені з Git.</p>
<h2>Потік запиту</h2>
<p>Браузер → Nginx (TLS) → WordPress/PHP-FPM → MySQL. Назовні відкриті лише вебпорти 80 і 443; порт бази даних доступний тільки контейнерам.</p>
HTML;
$existing = get_page_by_path('pro-rgr');
$args = [
    'post_type' => 'page',
    'post_status' => 'publish',
    'post_title' => 'Про РГР',
    'post_name' => 'pro-rgr',
    'post_content' => $body,
    'post_author' => 1,
];
if ($existing) { $args['ID'] = $existing->ID; }
$pageId = wp_insert_post($args, true);
if (is_wp_error($pageId)) { throw new RuntimeException($pageId->get_error_message()); }
update_option('show_on_front', 'page');
update_option('page_on_front', $pageId);
echo 'PAGE_ID=' . $pageId . "\n";
echo 'SITE_URL=' . get_option('home') . "\n";
