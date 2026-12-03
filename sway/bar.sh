#!/bin/sh

while true; do
    BAT=$(sysctl -n hw.acpi.battery.life)
    AC=$(sysctl -n hw.acpi.acline)
    VOL=$(mixer vol.volume | awk -F ':' '{print $2 * 100}')
    if route -n get default >/dev/null 2>&1; then
        NET="UP"
    else
        NET="DOWN"
    fi
    DISK=$(df -h / | awk 'NR==2 {print $4}')

    if [ "$AC" = "1" ]; then
        PWR="AC"
    else
        PWR="BAT"
    fi

    echo "NET:$NET | VOL:${VOL} | BAT:${BAT}%($PWR) | DISK:$DISK | $(date '+%H:%M')"

    sleep 2
done
