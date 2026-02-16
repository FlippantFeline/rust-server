FROM steamcmd-base

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        netcat-openbsd \
        unzip \
    && rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /opt/entrypoint.sh
COPY healthcheck.sh /opt/healthcheck.sh
RUN chmod 755 /opt/entrypoint.sh /opt/healthcheck.sh

USER steam

ENV SERVER_NAME="Rust Server" \
    SERVER_MAP="Procedural Map" \
    SERVER_SEED="12345" \
    SERVER_WORLDSIZE="3000" \
    SERVER_MAXPLAYERS="50" \
    SERVER_PORT="28015" \
    RCON_PORT="28016" \
    RCON_PASSWORD="changeme" \
    OXIDE_ENABLED="1"

EXPOSE 28015/udp 28015/tcp 28016/tcp

ENTRYPOINT ["/opt/entrypoint.sh"]
