#!/usr/bin/env bash
# Report agent state to Rex (OSC 7501). Hooks have no controlling tty: write to the nearest ancestor's tty.
state=$1
p=$$
while [ "$p" -gt 1 ]; do
    t=$(ps -o tty= -p "$p" | tr -d ' ')
    if [ -n "$t" ] && [ "$t" != "??" ]; then
        printf '\e]7501;state=%s:app=cursor\e\\' "$state" > "/dev/$t"
        exit 0
    fi
    p=$(ps -o ppid= -p "$p" | tr -d ' ')
done
