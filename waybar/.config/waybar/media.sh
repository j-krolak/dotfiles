#!/usr/bin/env bash
# usage: media.sh head|rest - the title is split so that a waybar drawer can reveal the rest
len=20

status=$(playerctl status 2>/dev/null)
[[ $status == Playing || $status == Paused ]] || exit 0
title=$(playerctl metadata title 2>/dev/null)
artist=$(playerctl metadata artist 2>/dev/null)

escape() {
  local s=${1//&/\&amp;}
  s=${s//</\&lt;}
  printf '%s' "${s//>/\&gt;}"
}

if [[ $1 == head ]]; then
  icon=󰏤
  [[ $status == Paused ]] && icon=󰐊
  printf "<span color='#ffd866'>%s</span> %s\n" "$icon" "$(escape "${title:0:len}")"
else
  rest=${title:len}
  [[ $rest ]] || exit 0
  rest=$(escape "$rest")
  # waybar trims plain leading spaces
  printf '%s\n' "${rest/#\ /\&#32;}"
fi
escape "${artist:+$artist – }$title"
