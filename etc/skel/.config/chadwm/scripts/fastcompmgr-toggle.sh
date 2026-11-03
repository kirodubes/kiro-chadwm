#!/bin/bash

# Messages go through gettext (domain kiro-chadwm, catalogs in ./locale next to this script); English is the fallback.
export TEXTDOMAIN=kiro-chadwm
TEXTDOMAINDIR="$(dirname "$(readlink -f "$0")")/locale"
export TEXTDOMAINDIR
if command -v gettext &>/dev/null && command -v gettext.sh &>/dev/null; then
    _t() { gettext "$1"; }
    # shellcheck source=/dev/null
    . gettext.sh
    _tf() { eval_gettext "$1"; }
else
    _t() { printf '%s' "$1"; }
    _tf() { local _s="$1"; eval "printf '%s' \"${_s//\"/\\\"}\""; }
fi


if pgrep -x "fastcompmgr" > /dev/null; then
    notify-send "Fastcompmgr" "$(_t "Stopping compositor…")"
    killall fastcompmgr
else
    notify-send "Fastcompmgr" "$(_t "Starting compositor…")"
    fastcompmgr -c &
fi
