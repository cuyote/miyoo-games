#!/bin/sh
# Mijo's Carrot Racer POV (native) - OnionOS Ports launcher
# Invoked via the standardized .port shortcut
# (Emu/PORTS/launch_standalone.sh with GameExecutable="launch.sh").
# cd into the game folder first: save.txt persists next to the binary.
cd "$(dirname "$0")" || exit 1

# Onion's SDL 1.2 lives in miyoo/lib on the card. Do NOT add
# .tmp_update/lib: it can shadow libSDL's own dependencies.
export LD_LIBRARY_PATH="/mnt/SDCARD/miyoo/lib:$LD_LIBRARY_PATH"

# Keep Onion from intercepting the Menu button so the game can exit
# cleanly itself (Menu, or Select+Start). Removed again on exit.
touch /tmp/disable_menu_button

./carrotracer > carrotracer.log 2>&1
rc=$?

rm -f /tmp/disable_menu_button
# Safety: make sure the rumble motor is off even if the game was killed.
if [ -e /sys/class/gpio/gpio48/value ]; then
    echo 1 > /sys/class/gpio/gpio48/value 2>/dev/null
fi
exit $rc
