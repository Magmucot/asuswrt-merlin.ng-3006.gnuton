# USB WebDAV (Dufs), Syncthing и rclone на RT-BE58U

Штатный ASUS WebDAV/AiCloud/SmartSync отключён (`WEBDAV=n`, `SMARTSYNCBASE=n`, `NATNL_AICLOUD=n`). Вместо него в прошивку для RT-BE58U встроен [Dufs 0.47.0](https://github.com/sigoden/dufs/releases/tag/v0.47.0) (MIT), а **Syncthing v2.2.0** (MPL-2.0) и **rclone v1.76.1** (MIT) устанавливаются отдельно на USB через **Администрирование → Сервисы**.

## 1. Управление WebDAV через WebUI (`USB-приложения → WebDAV и Sync`)

Страница `Tools_USBWebDAV.asp` позволяет без SSH:

- Включить / отключить / запустить / остановить сервер Dufs.
- Выбрать **одну выделенную папку** вида `/tmp/mnt/VOLUME/FOLDER` (доступ к корню `/`, `/jffs` и символическим ссылкам запрещён).
- Выбрать режим `ro` (по умолчанию, только чтение) или `rw` (загрузка и удаление).
- Настроить порт (по умолчанию `9443`, диапазон `1024–65535`).
- Просмотреть отпечаток SHA-256 и срок действия TLS-сертификата, перевыпустить сертификат для нового LAN IP.
- Добавлять и удалять дополнительных пользователей (пароль передаётся через stdin и хранится как SHA-512 хэш `$6$`).
- Просмотреть последние 100 строк журнала (`/var/run/usb-webdav/log`, в RAM).

При первом включении сгенерированный пароль пользователя `dav` показывается один раз. Сервер работает от непривилегированного UID/GID `65532:65532` и привязывается **только к LAN IPv4**.

> [!WARNING]
> Не пробрасывайте порт `9443` (или GUI Syncthing `8384`) из интернета. Для удалённого доступа используйте VPN роутера (WireGuard / OpenVPN / AmneziaWG / Tailscale / NetBird).

## 2. Настройка WebDAV по SSH

```sh
ls /tmp/mnt
usb-webdav enable "/tmp/mnt/USB_DISK/WebDAV"       # ro (по умолчанию)
usb-webdav enable "/tmp/mnt/USB_DISK/WebDAV" rw    # чтение и запись
usb-webdav status
usb-webdav stop
usb-webdav start
usb-webdav disable
```

Для клиентов, требующих доверенный сертификат, импортируйте публичный `/jffs/configs/usb-webdav/cert.pem`. Приватный ключ остаётся на роутере.

## 3. Syncthing и rclone (отдельные пакеты на USB)

1. Установите **Syncthing** и/или **rclone** через **Администрирование → Сервисы** (`Tools_ServiceCenter.asp`).
2. **Syncthing**: конфигурация и база данных хранятся **строго на USB** (`<usb>/magmucot/data/syncthing`), GUI привязан только к `http://<lan_ip>:8384` (автообновление и автооткрытие браузера отключены). При извлечении USB сервис корректно останавливается.
3. **rclone**: удалённые хранилища настраиваются в `/jffs/configs/magmucot/rclone/rclone.conf` (`chmod 600`). В `Tools_USBWebDAV.asp` добавляются задачи с расписанием cron (`cru`), ограничением скорости `--bwlimit`, запуском вручную, просмотром логов (`/var/run/magmucot/rclone.log`, до 200 строк) и историей последних ошибок (`rclone/errors.log`, до 20 строк). Исходный путь строго ограничен `/tmp/mnt/VOLUME/FOLDER`.

## 4. Сборка и тестирование

Скрипт `release/src/router/rom/dufs/install.sh` проверяет SHA-256 архива `dufs-v0.47.0-aarch64-unknown-linux-musl.tar.gz` (`faf1c961...`). Для офлайн-сборки задайте `DUFS_ARCHIVE`.

На Linux x86-64 тест `python3 tests/usb-webdav/test.py /path/to/dufs` проверяет реальный Dufs (HTTPS, Basic Auth, `PROPFIND`, `ro`/`rw`, отказ на симлинки, `unmount`/`mount`/`disable`). На физическом RT-BE58U требуется отдельная проверка UID `65532` и горячего отключения USB.
