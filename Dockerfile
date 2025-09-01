# Базовый образ (Ubuntu — самый простой вариант)
FROM ubuntu:22.04

# Обновляем пакеты и ставим curl + bash
RUN apt-get update && apt-get install -y curl bash && rm -rf /var/lib/apt/lists/*

# Скачиваем скрипт
RUN curl -O https://raw.githubusercontent.com/GamerVII-NET/Gml.Backend.Installer/master/gml-installer-rus.sh

# Делаем его исполняемым
RUN chmod +x ./gml-installer-rus.sh

# Запускаем установку
RUN ./gml-installer-rus.sh

# Если у тебя есть серверное приложение — можно указать CMD
# например, если скрипт ставит бинарник gml-backend:
# CMD ["./gml-backend"]
