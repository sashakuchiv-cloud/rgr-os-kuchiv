# РГР з операційних систем: WordPress через Docker Compose

Авторка: Олександра Кучів, група ПП-14. Локальне ім’я сайту: `oleksandra-kuchiv.local`.

Репозиторій: https://github.com/sashakuchiv-cloud/rgr-os-kuchiv

## Структура

Три сервіси: MySQL 8.4 (`db`), WordPress/PHP-FPM (`wordpress`) і Nginx (`webserver`). Дані зберігаються в томах `dbdata` і `wordpress`; усі сервіси працюють у мережі `app-network`. Назовні опубліковано лише 80 і 443. Nginx переспрямовує HTTP на HTTPS.

## Запуск на Ubuntu

```bash
cp .env.example .env
# Замініть обидва REPLACE_WITH... на унікальні випадкові паролі.
./automation/create-cert.sh
docker compose config --quiet
docker compose up -d
docker compose ps
curl -k -L -o /dev/null -w 'HTTP %{http_code}\n' https://oleksandra-kuchiv.local/
```

У `/etc/hosts` Ubuntu додайте `127.0.0.1 oleksandra-kuchiv.local`. На хості Windows із перенаправленням порту VirtualBox додайте таке саме ім’я з адресою `127.0.0.1`; для доступу з іншої VM використайте адресу Ubuntu `10.77.0.10`.

Для першого налаштування WordPress можна використати вебмайстер або `automation/run-site-install.sh` із персональним паролем адміністратора у файлі `~/.rgr-admin-password` з правами `0600`. Сценарій створює головну сторінку «Про РГР». Пароль не зберігайте в репозиторії.

## Windows VM

Встановіть Docker Desktop із WSL 2, перенесіть цей каталог у Windows VM, створіть локальний `.env` за зразком і згенеруйте сертифікат через WSL: `wsl bash ./automation/create-cert.sh`. Потім виконайте `docker compose config --quiet`, `docker compose up -d`, `docker compose ps`. Додайте локальне ім’я в Windows `hosts` і відкрийте сайт через HTTPS.

## Сертифікат і секрети

`automation/renew-cert.sh` оновлює самопідписний сертифікат, коли до завершення строку дії залишається менше 30 днів. У Ubuntu щоденний запуск забезпечує `rgr-cert-renew.timer`. Файли `.env`, приватний ключ і каталог `nginx-conf/certs/` виключені з Git. Публікуйте тільки вихідний код, `.env.example` та документацію.

Докладний хід роботи та фактичні результати — у файлах `REPORT.docx` і `REPORT.pdf` у цьому архіві.
