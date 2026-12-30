#!/bin/bash
# Region screenshot to clipboard: click a window to grab it whole, or drag for
# a free-form region. --freeze: pick over a still image of the screen.

source "$(dirname "$0")/lib_select_region.sh"

if [ "${1:-}" = "--freeze" ]; then
	region=$(select_region_frozen) || exit 0
else
	region=$(select_region) || exit 0
fi

grim -g "$region" - | wl-copy
