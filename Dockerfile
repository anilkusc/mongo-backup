FROM mongo:6.0

RUN apt-get update && apt-get install -y cron && rm -rf /var/lib/apt/lists/*
COPY entrypoint.sh /entrypoint.sh
COPY backup.sh /backup.sh
RUN chmod 777 /entrypoint.sh
RUN chmod 777 /backup.sh
CMD ["/entrypoint.sh"]