# DELTA:Contracts – установка на Windows

Конфигурация: `docker\env\.env.dev`  
Имя проекта: `contracts`  
Порт: `8080`

## Установка

- установить и запустить [Docker Desktop](https://docs.docker.com/desktop/setup/install/windows-install/)
- распаковать архив установки
- запустить `start.bat`
- дождаться установки
- приложение откроется в браузере: http://localhost:8080

Первый запуск качает образы с [GHCR](https://github.com/orgs/dela-soft/packages). Нужен интернет; в зависимости от канала это может занять несколько минут.

## Вход

- `admin` / `admin` – администратор
- `user` / `user` – пользователь

## Повторный запуск

Docker Desktop запущен, затем `start.bat`.

## Обновление

Docker Desktop запущен, затем `update.bat` (скачивает образы), затем `start.bat`.

## Остановка

`stop.bat`
