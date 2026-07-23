#!/usr/bin/env python3
import sys
from datetime import datetime, timedelta

def show_polybar():
    now = datetime.now()
    # Short format for the bar: "Thu 04 Jul"
    print(now.strftime("%a %d %b"))

def show_detail():
    now = datetime.now()
    print(f"📅 {now.strftime('%B %Y')}")
    print("")
    
    # Show the current week with today highlighted
    start_of_week = now - timedelta(days=now.weekday())
    for i in range(7):
        day = start_of_week + timedelta(days=i)
        marker = "👉" if day.date() == now.date() else "  "
        print(f"{marker} {day.strftime('%A, %d %B')}")

if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == '--detail':
        show_detail()
    else:
        show_polybar()
