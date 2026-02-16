#!/bin/bash
set -e

echo ">>> Updating Rust Dedicated Server via SteamCMD..."
/opt/steamcmd/steamcmd.sh \
    +login anonymous \
    +force_install_dir /data/gameserver \
    +app_update 258550 validate \
    +quit

if [ "$OXIDE_ENABLED" = "1" ]; then
    echo ">>> Installing/updating Oxide (uMod)..."
    OXIDE_URL="https://umod.org/games/rust/download"
    curl -fsSL -o /tmp/oxide.zip "$OXIDE_URL"
    unzip -o -q /tmp/oxide.zip -d /data/gameserver
    rm -f /tmp/oxide.zip
    echo ">>> Oxide installed."
fi

# Symlink server identity dir into /data/serverdata so saves land on the right volume
mkdir -p /data/gameserver/server
ln -sfn /data/serverdata /data/gameserver/server/rustserver

echo ">>> Starting RustDedicated..."
exec /data/gameserver/RustDedicated \
    -batchmode \
    +server.hostname "$SERVER_NAME" \
    +server.level "$SERVER_MAP" \
    +server.seed "$SERVER_SEED" \
    +server.worldsize "$SERVER_WORLDSIZE" \
    +server.maxplayers "$SERVER_MAXPLAYERS" \
    +server.port "$SERVER_PORT" \
    +server.identity "rustserver" \
    +rcon.port "$RCON_PORT" \
    +rcon.password "$RCON_PASSWORD" \
    +rcon.web 1 \
    +server.saveinterval 300 \
    -logfile /data/serverdata/server.log
