# DELTA:Contracts – установка на Linux

Конфигурация: `docker/env/.env.dev`  
Имя проекта: `contracts`  
Порт: `8080`

## Установка

- установить docker и make; пользователь должен быть в группе `docker`
- распаковать архив установки
- из папки `docker` выполнить: `make up`
- в браузере: http://localhost:8080

Первый запуск качает образы с [GHCR](https://github.com/orgs/dela-soft/packages). Нужен интернет; в зависимости от канала это может занять несколько минут.

## Вход

- `admin` / `admin` – администратор
- `user` / `user` – пользователь

## Повторный запуск

Из папки `docker`: `make up`.

## Обновление

Из папки `docker`: `make upd`.

## Остановка

Из папки `docker`: `make down`.
