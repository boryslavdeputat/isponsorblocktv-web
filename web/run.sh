#!/bin/sh
# iSponsorBlockTV service: restarts itself when config.json changes (after setup in the web page)
CFG=/app/data/config.json
cd /app
while true; do
  M=$(stat -c %Y "$CFG" 2>/dev/null)
  if grep -q screen_id "$CFG" 2>/dev/null; then
    python3 -u main.pyc start & P=$!
    while kill -0 $P 2>/dev/null; do
      sleep 5
      if [ "$(stat -c %Y "$CFG" 2>/dev/null)" != "$M" ]; then echo "config changed, restarting"; kill $P; for i in 1 2 3 4 5 6 7 8 9 10; do kill -0 $P 2>/dev/null || break; sleep 1; done; kill -9 $P 2>/dev/null; break; fi
    done
    wait $P 2>/dev/null
  else
    echo "No Apple TV paired yet. Open the web page (app icon) and add a device with 'Link with TV code'."
    while [ "$(stat -c %Y "$CFG" 2>/dev/null)" = "$M" ]; do sleep 5; done
  fi
  sleep 2
done
