#!/bin/sh
# Sample aggregate CPU counters over one second. Exclude idle and I/O wait.
export LC_ALL=C
{
    head -n 1 /proc/stat
    sleep 1
    head -n 1 /proc/stat
    cat /proc/meminfo
    battery=/sys/class/power_supply/BAT0
    if [ -r "$battery/capacity" ] && [ -r "$battery/status" ]; then
        read -r charge < "$battery/capacity"
        read -r state < "$battery/status"
        printf "Battery %s %s\n" "$charge" "$state"
    fi
} | awk '
    $1 == "cpu" {
        total = $2 + $3 + $4 + $5 + $6 + $7 + $8 + $9
        idle = $5 + $6
        if (total > prev_total)
            cpu = 100 * (1 - (idle - prev_idle) / (total - prev_total))
        prev_total = total
        prev_idle = idle
    }
    $1 == "MemTotal:" { ram = $2 }
    $1 == "MemAvailable:" { available = $2 }
    $1 == "Battery" { battery = sprintf("  #[fg=#e0af68]BAT %d%%%s", $2, ($3 == "Charging" ? "+" : "")) }
    END {
        printf "#[fg=#7aa2f7]CPU %3.0f%%  #[fg=#bb9af7]RAM %.1f/%.1f GiB%s\n", cpu, (ram - available) / 1048576, ram / 1048576, battery
    }
'
