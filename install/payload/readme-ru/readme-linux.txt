Порядок установки приложения "Договоры" (DELTA:Contracts)
Операционная система Linux

Конфигурация: docker/env/.env.dev
Имя проекта: contracts
Порт: 8080

Установка
- установить docker и make; пользователь должен быть в группе docker
- из папки docker выполнить: make up
- в браузере: http://localhost:8080

Первый запуск качает образы с https://github.com/orgs/dela-soft/packages
Нужен интернет; в зависимости от канала это может занять несколько минут.

Вход
  admin / admin — администратор
  user / user — пользователь

Повторный запуск
- из папки docker: make up

Обновление
- из папки docker: make upd

Остановка
- из папки docker: make down
