#!/bin/sh

for battery in /sys/class/power_supply/BAT*; do
    [ -r "$battery/status" ] && [ -r "$battery/capacity" ] || continue
    read -r status < "$battery/status" || continue
    read -r capacity < "$battery/capacity" || continue

    if [ "$status" = Discharging ] && [ "$capacity" -lt 20 ]; then
        printf '󰁺 %s%% ' "$capacity"
        break
    fi
done
