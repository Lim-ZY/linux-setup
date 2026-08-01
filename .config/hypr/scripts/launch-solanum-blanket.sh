#!/bin/bash

hyprctl dispatch 'hl.dsp.focus({ workspace = "3" })'
hyprctl dispatch 'hl.dsp.exec_cmd("solanum")'

until hyprctl activewindow -j | grep -q '"class": "org.gnome.Solanum"'; do 
  sleep 0.02
done

hyprctl dispatch 'hl.dsp.group.toggle()'
hyprctl dispatch 'hl.dsp.exec_cmd("blanket")'

until hyprctl activewindow -j | grep -q '"class": "com.rafaelmardojai.Blanket"'; do 
  sleep 0.02
done

hyprctl dispatch 'hl.dsp.group.lock_active({ action = "on" })'
