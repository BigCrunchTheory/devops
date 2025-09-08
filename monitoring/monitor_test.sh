#!/bin/bash

PROCESS_NAME="test"
LOG_FILE="/var/log/monitoring.log"
API_URL="https://test.com/monitoring/test/api"
PID_FILE="/var/run/monitor_test.pid"

# Получаем текущий PID процесса
get_pid() {
    pgrep -xo "$PROCESS_NAME"
}

# Проверяем доступность сервера мониторинга
check_api() {
    curl -fsS --max-time 5 "$API_URL" > /dev/null
}

main() {
    PID=$(get_pid)
    if [[ -z "$PID" ]]; then
        # Процесс не запущен, ничего не делаем
        exit 0
    fi

    # Проверяем, был ли перезапуск
    if [[ -f "$PID_FILE" ]]; then
        OLD_PID=$(cat "$PID_FILE")
        if [[ "$PID" != "$OLD_PID" ]]; then
            echo "$(date '+%Y-%m-%d %H:%M:%S') Process $PROCESS_NAME restarted (old PID: $OLD_PID, new PID: $PID)" >> "$LOG_FILE"
        fi
    fi
    echo "$PID" > "$PID_FILE"

    # Проверяем доступность API
    if ! check_api; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') Monitoring server unavailable" >> "$LOG_FILE"
    fi
}

main
