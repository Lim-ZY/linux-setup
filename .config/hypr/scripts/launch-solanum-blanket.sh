#!/bin/bash

hyprctl dispatch workspace 3
hyprctl dispatch exec "[group set]" "solanum"

until hyprctl activewindow -j | grep -q '"class": "org.gnome.Solanum"'; do 
  sleep 0.02
done

hyprctl dispatch exec "blanket"

until hyprctl activewindow -j | grep -q '"class": "com.rafaelmardojai.Blanket"'; do 
  sleep 0.02
done

hyprctl dispatch lockactivegroup lock
