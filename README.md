# Тестовое задание ALD Pro
# Выполнила Ислибаева Арина

Bash-скрипт создаёт файл `/etc/cron.d/test_cron`

В файле содержится cron-задание, которое каждые пять минут
записывает текущее время в `/tmp/runtime.txt`

## Запуск

```bash
chmod +x create_test_cron.sh
sudo ./create_test_cron.sh
