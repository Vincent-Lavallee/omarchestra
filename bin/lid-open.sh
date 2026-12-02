#!/bin/bash
# Lid-open handler installed by omarchestra (replaces Omarchy's
# omarchy-hyprland-monitor-clamshell binding). Does what Omarchy does, then
# turns the internal panel back on, since lid-close.sh may have turned it off
# without locking.
set -uo pipefail

omarchy-hyprland-monitor-clamshell

hyprctl dispatch "hl.dsp.dpms({ action = \"on\", monitor = \"$(omarchy-hyprland-monitor-laptop)\" })" >/dev/null 2>&1 || true
