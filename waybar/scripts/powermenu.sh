#!/bin/bash

options="Shutdown\nReboot\nSuspend"

chosen=$(echo -e "$options" | rofi -dmenu -i -p "Power" -theme-str 'mainbox{children:[prompt,listview];} window{location:northeast;anchor:northeast;x-offset:-8px;y-offset:8px;}' -l 3 -no-custom)

case "$chosen" in 
	Shutdown) systemctl poweroff ;;
	Reboot) systemctl reboot ;;
	Suspend) systemctl suspend ;;
esac


