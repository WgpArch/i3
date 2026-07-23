#!/bin/bash

# Get current connection
current_ssid=$(nmcli -t -f active,ssid dev wifi | grep '^yes' | cut -d: -f2)

# Get list of unique networks (SSID:Signal:Security)
networks=$(nmcli -t -f ssid,signal,security dev wifi list | sort -u -t: -k1,1)

# Build the menu
menu=""
while IFS=: read -r ssid signal security; do
    # Skip empty SSIDs (hidden networks)
    [ -z "$ssid" ] && continue
    
    if [ "$ssid" = "$current_ssid" ]; then
        menu+="* $ssid (Connected)\n"
    else
        menu+="$ssid\n"
    fi
done <<< "$networks"

menu+="Disconnect\n"

# Show in Rofi
choice=$(echo -e "$menu" | rofi -dmenu -p "Wi-Fi" -theme ~/.config/i3/rofi/Indego.rasi)

# Exit if nothing selected
[ -z "$choice" ] && exit 0

# Handle Disconnect
if [ "$choice" = "Disconnect" ]; then
    nmcli dev disconnect wlp2s0
    notify-send "Network" "Disconnected"
    exit 0
fi

# Clean up the choice string (remove "* " and " (Connected)")
ssid="${choice#* }"
ssid="${ssid% (Connected)}"

# Try to activate an existing saved profile first
nmcli connection up id "$ssid" 2>/dev/null
if [ $? -eq 0 ]; then
    notify-send "Network" "Connected to $ssid"
    exit 0
fi

# If not saved, check if it needs a password
security=$(echo "$networks" | grep "^$ssid:" | head -n1 | cut -d: -f3)

if [[ "$security" == "WPA2" || "$security" == "WPA" || "$security" == "WEP" ]]; then
    password=$(rofi -dmenu -password -p "Password for $ssid" -theme ~/.config/i3/rofi/Indego.rasi)
    if [ -n "$password" ]; then
        nmcli dev wifi connect "$ssid" password "$password"
        notify-send "Network" "Connecting to $ssid..."
    fi
else
    nmcli dev wifi connect "$ssid"
    notify-send "Network" "Connecting to $ssid..."
fi
