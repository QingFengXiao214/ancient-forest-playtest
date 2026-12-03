#!/bin/sh
set -eu

site_url=http://127.0.0.1:8000/index.html
if curl -fsS -o /dev/null "$site_url" 2>/dev/null; then
    exit 0
fi

log=/tmp/ancient-forest-server.log
nohup python3 -m http.server 8000 --bind 0.0.0.0 --directory site </dev/null >"$log" 2>&1 &
server_pid=$!
for attempt in 1 2 3 4 5 6 7 8 9 10; do
    if curl -fsS -o /dev/null "$site_url" 2>/dev/null; then
        exit 0
    fi
    if ! kill -0 "$server_pid" 2>/dev/null; then
        break
    fi
    sleep 1
done
cat "$log" >&2
exit 1
