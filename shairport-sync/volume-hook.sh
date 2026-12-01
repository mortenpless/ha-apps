#!/bin/sh
# Called by Shairport Sync with the AirPlay volume as the last argument
# (0.0 = max, -30.0 = min, -144.0 = mute). Forwards it to the Home Assistant
# webhook "shairport_airplay_volume", which sets the Pi master volume.
# The HTTP call runs in the background so Shairport Sync is never held up.
VOL="$1"
echo "volume-hook: AirPlay volume $VOL" >&2
(
  DATA="{\"airplay_db\": $VOL}"
  for BASE in https://127.0.0.1:8123 http://127.0.0.1:8123; do
    CODE=$(curl -sk -m 3 -o /dev/null -w '%{http_code}' -X POST \
      -H 'Content-Type: application/json' -d "$DATA" \
      "$BASE/api/webhook/shairport_airplay_volume")
    case "$CODE" in 2*) exit 0 ;; esac
  done
  echo "volume-hook: could not reach Home Assistant (HTTP $CODE)" >&2
) </dev/null >/dev/null 2>&1 &
exit 0
