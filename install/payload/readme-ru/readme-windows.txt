Порядок установки приложения "Договоры" (DELTA:Contracts)
Операционная система Windows

Конфигурация: docker\env\.env.dev
Имя проекта: contracts
Порт: 8080

Установка
- установить и запустить Docker Desktop
  https://docs.docker.com/desktop/setup/install/windows-install/
- запустить start.bat
- дождаться установки
- приложение откроется в браузере: http://localhost:8080

Первый запуск качает образы с https://github.com/orgs/dela-soft/packages
Нужен интернет. В зависимости от канала это может занять несколько минут.

Вход
  admin / admin — администратор
  user / user — пользователь

Повторный запуск
- запустить Docker Desktop
- выполнить start.bat

Обновление
- запустить Docker Desktop
- выполнить update.bat (скачивает новые образы)
- выполнить start.bat

Остановка
- stop.bat
