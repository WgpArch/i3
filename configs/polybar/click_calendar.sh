#!/bin/bash

# Get current month and today's date
current_month=$(date '+%B %Y')
today=$(date '+%d')

# Get the number of days in the current month
days_in_month=$(date -d "$(date +%Y-%m-01) +1 month -1 day" +%d)

# Build the list
{
    echo "📅 $current_month"
    echo "----------------"
    for (( i=1; i<=$days_in_month; i++ )); do
        day=$(printf "%02d" $i)
        if [ "$day" == "$today" ]; then
            echo "👉 $day - Today"
        else
            echo "   $day"
        fi
    done
} | rofi -dmenu -p "Calendar" -theme ~/.config/i3/rofi/Indego.rasi
