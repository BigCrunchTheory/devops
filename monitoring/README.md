# Monitoring test process

## Описание
Скрипт и systemd-юниты для мониторинга процесса `test` в Linux. Проверяет процесс каждую минуту, стучится на API, логирует перезапуски и недоступность сервера.

## Установка
1. Скопируйте файлы на сервер:
   - `monitor_test.sh` → `/usr/local/bin/monitor_test.sh`
   - `monitor_test.service` → `/etc/systemd/system/monitor_test.service`
   - `monitor_test.timer` → `/etc/systemd/system/monitor_test.timer`
2. Дайте права на исполнение:
   ```sh
   chmod +x /usr/local/bin/monitor_test.sh
   ```
3. Перезагрузите systemd:
   ```sh
   systemctl daemon-reload
   ```
4. Включите и запустите таймер:
   ```sh
   systemctl enable --now monitor_test.timer
   ```

## Проверка
- Логи: `/var/log/monitoring.log`
- Проверить статус таймера:
  ```sh
  systemctl status monitor_test.timer
  ```
- Проверить статус сервиса:
  ```sh
  systemctl status monitor_test.service
  ```

## Примечания
- Для работы скрипта нужны права на запись в `/var/log/monitoring.log` и `/var/run/monitor_test.pid`.
- Для HTTPS-запросов требуется установленный `curl`.
