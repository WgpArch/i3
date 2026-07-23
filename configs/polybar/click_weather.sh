#!/bin/bash
python ~/.config/polybar/weather.py --details | rofi -dmenu -p "Weather" -theme ~/.config/i3/rofi/Indego.rasi
