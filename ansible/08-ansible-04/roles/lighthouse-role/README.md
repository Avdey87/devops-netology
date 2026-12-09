# Lighthouse Role

Роль для установки Nginx и развертывания статики LightHouse.

## Переменные (Variables)

Переопределяемые переменные (`defaults/main.yml`):
- `lighthouse_repo_url`: URL архива (по умолчанию `https://github.com/VKCOM/lighthouse/archive/refs/heads/master.zip`).
- `lighthouse_web_root`: Путь для распаковки (по умолчанию `/var/www/html/lighthouse-master`).

Внутренние переменные (`vars/main.yml`):
- `nginx_package`: Имя пакета Nginx.
- `nginx_config_path`: Путь к конфигу Nginx.

## Пример использования
```yaml
- hosts: lighthouse
  roles:
    - lighthouse-role