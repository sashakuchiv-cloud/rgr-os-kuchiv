# Звіт до РГР з операційних систем

**Авторка:** Олександра Кучів, група ПП-14.
**Тема:** Розгортання WordPress вебзастосунку за допомогою Docker Compose.

Адреса репозиторію: https://github.com/sashakuchiv-cloud/rgr-os-kuchiv

У гілці `main` опубліковано 22 файли; `.env` і приватний ключ відсутні.

Повний оформлений звіт міститься в `REPORT.docx` та `REPORT.pdf`.

## Підтверджені результати Ubuntu VM

- VM `RGR-Ubuntu-26.04`, ім’я `rgr-ubuntu`, адреса `10.77.0.10` у NAT Network `rgr-os-net`.
- Docker Engine 29.10.1 і Docker Compose 5.8.1.
- Контейнери `db`, `wordpress`, `webserver` працюють; MySQL має стан `healthy`.
- Локальний HTTPS-сайт `oleksandra-kuchiv.local` відповідає `HTTP 200` і показує власну сторінку «Про РГР».
- Самопідписний сертифікат має CN `oleksandra-kuchiv.local`; таймер `rgr-cert-renew.timer` активний.

Реальний скриншот консолі VM включено до Word/PDF-звіту.
