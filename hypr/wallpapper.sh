#!/bin/sh

DAY="$HOME/mysys/totoro-day.gif"
NIGHT="$HOME/mysys/totoro-night.gif"

DAY_CURSOR="Bibata-Modern-Ice"
NIGHT_CURSOR="Bibata-Modern-Classic"
SIZE=18

until awww query; do sleep 0.2; done

current=""
while true; do
	h=$((10#$(date +%H)))
	if [ "$h" -ge 7 ] && [ "$h" -lt 21 ]; then
		want="$DAY"
		cursor="$DAY_CURSOR"
	else
		want="$NIGHT"
		cursor="$NIGHT_CURSOR"
	fi
	
	if [ "$want" != "$current" ]; then
		awww img "$want" --transition-type fade
		hyprctl setcursor "$cursor" "$SIZE"
		gsettings set org.gnome.interface cursor-theme "$cursor" 2>/dev/null
		current="$want"
	fi

	sleep 1
done
