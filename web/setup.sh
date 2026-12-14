#!/bin/sh
cd /app
python3 -u main.pyc setup
echo
echo "Settings saved. The service restarts automatically in a few seconds."
echo "You can close this tab. Press Enter to open the setup again."
read x
