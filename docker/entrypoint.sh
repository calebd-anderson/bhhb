#!/bin/sh
set -eu

if [ "${1:-}" != "nginx" ] && [ "${1:-}" != "nginx-debug" ]; then
    exec /docker-entrypoint.sh "$@"
fi

/docker-entrypoint.sh "$@" &
nginx_pid=$!

shutdown() {
    kill -QUIT "$nginx_pid" 2>/dev/null || true
    wait "$nginx_pid" 2>/dev/null || true
    exit 0
}
trap shutdown TERM INT

attempts=0
while ! wget -q -O /dev/null http://127.0.0.1/; do
    if ! kill -0 "$nginx_pid" 2>/dev/null; then
        printf 'ERROR: Nginx exited before BHHB became ready.\n' >&2
        wait "$nginx_pid" 2>/dev/null || true
        exit 1
    fi

    attempts=$((attempts + 1))
    if [ "$attempts" -ge 30 ]; then
        printf 'ERROR: BHHB did not become ready within 30 seconds.\n' >&2
        kill -TERM "$nginx_pid" 2>/dev/null || true
        wait "$nginx_pid" 2>/dev/null || true
        exit 1
    fi
    sleep 1
done

app_url="${APP_URL:-http://localhost:8080}"
if [ -n "${NO_COLOR:-}" ]; then
    printf 'BHHB startup successful. Open %s\n' "$app_url"
else
    printf '\033[1;32mBHHB startup successful\033[0m. Open \033[1;36m%s\033[0m\n' "$app_url"
fi

wait "$nginx_pid"
