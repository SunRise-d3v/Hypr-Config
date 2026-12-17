#!/bin/sh
unset HL_INITIAL_WORKSPACE_TOKEN
count() { hyprctl clients -j | grep -c '"class"'; }

launch() {
	hyprctl dispatch 'hl.dsp.focus({ workspace = 5 })'
	sleep 0.22

	before=$(count)
	"$@" >/dev/null 2>&1 &

	i=0
	while [ "$(count)" -le "$before" ] && [ "$i" -lt 100 ]; do
		sleep 0.22
		i=$((i + 1))
	done
	
	hyprctl dispatch 'hl.dsp.window.move({ workspace = 5  })'
}

launch kitty nvim "+Explore $HOME/Projects"
launch kitty
launch firefox

hyprctl dispatch 'hl.dsp.focus({ workspace = 1 })'
