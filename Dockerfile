FROM grafana/alloy:v1.8.3

COPY config/config.alloy /etc/alloy/config.alloy

EXPOSE 4317
EXPOSE 4318

CMD ["run", "/etc/alloy/config.alloy"]
