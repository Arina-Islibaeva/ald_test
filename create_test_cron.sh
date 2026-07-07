#!/usr/bin/env bash

set -euo pipefail

CRON_FILE="/etc/cron.d/test_cron"
CRON_JOB="*/5 * * * * root /usr/bin/date >> /tmp/runtime.txt 2>&1"

if [[ "${EUID}" -ne 0 ]]; then
    echo "Ошибка: скрипт необходимо запустить с правами root." >&2
    exit 1
fi

printf '%s\n' "${CRON_JOB}" > "${CRON_FILE}"

chown root:root "${CRON_FILE}"
chmod 0644 "${CRON_FILE}"

echo "Cron-задание создано в файле ${CRON_FILE}"
