# ru-ros.org

Сайт и зеркало пакетов для российского сообщества [Robot Operating System (ROS)](https://www.ros.org/).

- **Сайт:** https://ru-ros.org
- **Зеркало ROS 2:** https://mirror.ru-ros.org

## Структура репозитория

```
ru-ros.org/
├── site/          # Nuxt 3 (статическая генерация)
├── mirror/        # Скрипты rsync + systemd units
├── caddy/         # Caddyfile
└── scripts/       # install.sh, deploy.sh
```

## Локальная разработка сайта

```bash
cd site
npm install
npm run dev
```

Сайт доступен на http://localhost:3000.

## Сборка статики

```bash
cd site
npm run generate
# результат в site/.output/public/
```

## Деплой на сервер

### Первоначальная установка (root)

```bash
sudo bash scripts/install.sh
```

Скрипт:
- устанавливает Caddy, rsync
- создаёт системного пользователя `ros-mirror`
- устанавливает systemd units и включает таймер
- копирует Caddyfile

### Деплой обновлений сайта

```bash
bash scripts/deploy.sh
```

### Первая синхронизация зеркала

```bash
sudo systemctl start ros2-mirror.service
sudo journalctl -fu ros2-mirror.service
```

> Первая синхронизация может занять несколько часов — полное зеркало ROS 2 весит несколько десятков ГБ.

## Как работает зеркало

1. Systemd timer запускает `ros2-mirror.service` каждые 6 часов.
2. Сервис выполняет `rsync --archive --delete rsync://packages.ros.org/repos/ros2/ /var/lib/ros-mirror/ros2/`.
3. Caddy раздаёт файлы зеркала по `https://mirror.ru-ros.org` с включённым листингом директорий.
4. GPG-подпись пакетов остаётся оригинальной от OSRF — `apt` проверяет её автоматически.

## Требования к серверу

- Ubuntu 22.04+ / 24.04
- Минимум 200 ГБ свободного места (для полного зеркала ROS 2)
- Открытые порты 80 и 443
- Node.js 20+ (для сборки сайта)
