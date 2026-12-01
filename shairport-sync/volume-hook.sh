#!/bin/sh
# Called by Shairport Sync with the AirPlay volume as the last argument
# (0.0 = max, -30.0 = min, -144.0 = mute).
echo "volume-hook: AirPlay volume $1" >&2
