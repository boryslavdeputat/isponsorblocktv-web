<img src="assets/icon.svg" width="128" height="128" alt="iSponsorBlockTV Web icon">

# iSponsorBlockTV Web

**Fork [iSponsorBlockTV](https://github.com/dmunozv04/iSponsorBlockTV) із вебсторінкою налаштування: вимикає звук і пропускає рекламу та спонсорські вставки в YouTube на Apple TV та інших телевізорах.**

[English](README.md) · [Оригінальний README](README.upstream.md)

Програма підключається до YouTube на телевізорі, як пульт із телефона. DNS не змінюється, тому YouTube працює як завжди.

- Вимикає звук реклами і натискає **Skip Ad**, щойно кнопка з'являється
- Пропускає спонсорів, саморекламу і заклики підписатися (SponsorBlock)
- **Вебсторінка налаштування** на порту 8797: телевізор додається в браузері, без терміналу
- Після збереження нових налаштувань сервіс перезапускається сам

## Встановлення

**Магазин застосунків домашнього сервера:** додайте `https://github.com/boryslavdeputat/isponsorblocktv-web` як сторонній магазин (community app store) і встановіть **iSponsorBlockTV**.

**Docker:**

```bash
git clone https://github.com/boryslavdeputat/isponsorblocktv-web
cd isponsorblocktv-web/web
docker compose up -d
```

Потім відкрийте `http://<ip-сервера>:8797`.

## Як додати телевізор

1. На телевізорі: YouTube > Settings > **Link with TV code**
2. На сторінці налаштування: **Add device** > введіть код
3. Натисніть **Save** унизу (без цього нічого не збережеться)

## Примітки

- Кожен телевізор підключайте лише до **одного** сервера. Кілька серверів на одному телевізорі заважають один одному.
- У звичайному Docker сторінка налаштування без пароля: використовуйте її лише в домашній мережі.
- Образ `ghcr.io/boryslavdeputat/isponsorblocktv-web` (amd64 + arm64) = оригінальний образ + [ttyd](https://github.com/tsl0922/ttyd) + скрипти з `web/`.
- iSponsorBlockTV має ліцензію GPL-3.0, автор dmunozv04. Цей fork додає сторінку налаштування і пакування.
