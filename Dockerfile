FROM ubuntu:22.04

# Установка зависимостей
RUN apt-get update && apt-get install -y \
    curl \
    bash \
    git \
    wget \
    jq \
    && rm -rf /var/lib/apt/lists/*

# Скачиваем твой скрипт
RUN curl -O https://raw.githubusercontent.com/GamerVII-NET/Gml.Backend.Installer/master/gml-installer-rus.sh

# Делаем исполняемым
RUN chmod +x ./gml-installer-rus.sh

# ⚠️ Запускаем только нужные шаги, НЕ ставим docker внутри docker!
# Например, если там есть установка самого GML-backend, то надо вызывать этот шаг.
# RUN ./gml-installer-rus.sh --only-gml

# В конце указываем, какой бинарник запускать
# (замени "gml-backend" на свой)
CMD ["./gml-backend"]
