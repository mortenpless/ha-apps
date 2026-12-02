## 1.3.0
- AirPlay name is now "Musik".
- Debug logging removed again.

## 1.2.3
- Bind to the LAN interface (end0) only. Music Assistant connected via HA's internal Docker network and timing packets were lost, so its streams stayed silent.

## 1.2.2
- Log verbosity 2 (temporary, for debugging).

## 1.2.1
- Volume hook runs the HTTP call in the background.
- Log verbosity 1 (temporary, for debugging).

## 1.2.0
- Volume hook forwards the AirPlay volume to the Home Assistant webhook `shairport_airplay_volume`, so the sender's volume buttons control the master volume.

## 1.1.0
- Add volume hook (test): logs the AirPlay volume the sender sets.

## 1.0.0
- First version: official Shairport Sync classic image, PulseAudio output, session interruption, ignores sender volume.
