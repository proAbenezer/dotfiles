#!/usr/bin/env bash

HOTSPOT="Hotspot"
WIFI="wlan0"

is_hotspot_active() {
    nmcli -t -f NAME connection show --active | grep -Fxq "$HOTSPOT"
}

if [[ "$1" == "--toggle" ]]; then
    if is_hotspot_active; then
        nmcli connection down "$HOTSPOT"
    else
        nmcli radio wifi on
        nmcli connection up "$HOTSPOT"
    fi
    exit $?
fi

if is_hotspot_active; then
    printf '{"text":"󰖩 Hotspot","tooltip":"Hotspot: ON\\nInternet source: Ethernet\\nClick to disable","class":"hotspot"}\n'
elif [[ "$(nmcli -g GENERAL.STATE device show "$WIFI" 2>/dev/null)" == 100* ]]; then
    SSID=$(nmcli -g GENERAL.CONNECTION device show "$WIFI")
    printf '{"text":"󰖩 Wi-Fi","tooltip":"Connected to: %s\\nClick to enable hotspot","class":"wifi"}\n' "$SSID"
elif nmcli -t -f DEVICE,TYPE,STATE device status | grep -qE '^[^:]+:ethernet:connected$'; then
    printf '{"text":"󰈀 Ethernet","tooltip":"Ethernet connected\\nClick to enable hotspot","class":"ethernet"}\n'
else
    printf '{"text":"󰖪 Offline","tooltip":"No active network connection","class":"offline"}\n'
fi

