#!/bin/sh
MAX=5
cur=$(hyprctl activeworkspace -j | grep -m1 '"id"' | tr -dc '0-9')
[ -z "$cur" ] && cur=1

if [ "$1" = "prev" ]; then
	next=$(( (cur + MAX - 2) % MAX + 1 ))
else
	next=$(( cur % MAX + 1 ))
fi

hyprctl dispatch "hl.dsp.focus({ workspace = $next })"
