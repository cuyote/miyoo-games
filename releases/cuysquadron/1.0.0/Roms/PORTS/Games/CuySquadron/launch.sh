#!/bin/sh
# Mijo's Cuy Squadron - OnionOS launcher
cd "$(dirname "$0")" || exit 1
export LD_LIBRARY_PATH="/mnt/SDCARD/miyoo/lib:$LD_LIBRARY_PATH"
touch /tmp/disable_menu_button
./cuysquadron > cuysquadron.log 2>&1
rc=$?
rm -f /tmp/disable_menu_button
if [ -e /sys/class/gpio/gpio48/value ]; then
    echo 1 > /sys/class/gpio/gpio48/value 2>/dev/null
fi
exit $rc
