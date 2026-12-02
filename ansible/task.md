# Ansible Playbook: ClickHouse, Vector, Lighthouse

Плейбук разворачивает три сервиса на трех отдельных хостах.

## Что делает playbook
1. **ClickHouse**: Скачивает deb-пакеты с официального репозитория, устанавливает сервер и клиент, запускает службу.
2. **Vector**: Скачивает deb-пакет, устанавливает его, применяет конфигурацию (демо-источник и вывод в консоль), запускает службу.
3. **Lighthouse**: Устанавливает Nginx, скачивает статику LightHouse с GitHub, распаковывает в `/var/www/html/`, настраивает конфиг Nginx и перезапускает его.

## Теги
* `clickhouse` — только установка ClickHouse.
* `vector` — только установка Vector.
* `lighthouse` — только установка Lighthouse.

## Запуск
```bash
ansible-playbook -i inventory/prod.yml site.yml
