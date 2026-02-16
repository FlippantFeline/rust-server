#!/bin/bash
# Source Engine A2S_INFO query
exec timeout 5 bash -c \
    'echo -ne "\xFF\xFF\xFF\xFF\x54Source Engine Query\x00" | nc -u -w2 127.0.0.1 '"$SERVER_PORT"' > /dev/null'
