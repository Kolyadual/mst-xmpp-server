# Используем официальный образ Ejabberd
FROM ghcr.io/processone/ejabberd:latest

# Копируем наш конфиг в стандартную директорию
COPY ejabberd.yml /opt/ejabberd/conf/ejabberd.yml

# Указываем порт, который будет слушать Render
EXPOSE 10000

# Стартуем ejabberd в основном режиме
CMD ["/opt/ejabberd/bin/ejabberdctl", "foreground"]
