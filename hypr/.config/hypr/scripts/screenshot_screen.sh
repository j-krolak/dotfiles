#!/bin/bash
# Whole-screen screenshot to clipboard. Default: focused monitor; --all: every monitor.

if [ "${1:-}" = "--all" ]; then
	grim - | wl-copy
else
	grim -o "$(hyprctl -j monitors | jq -r '.[] | select(.focused) | .name')" - | wl-copy
fi
