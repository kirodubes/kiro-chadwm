#!/bin/dash

# ^c$var^ = fg color
# ^b$var^ = bg color

interval=0

# load colors
. ~/.config/chadwm/scripts/bar_themes/onedark

cpu() {
  cpu_val=$(grep -o "^[^ ]*" /proc/loadavg)

  printf "^c$white^  ^b$black^ CPU"
  printf "^c$white^ ^b$black^ $cpu_val"
}

pkg_updates() {
  #updates=$({ timeout 20 doas xbps-install -un 2>/dev/null || true; } | wc -l) # void
  list=$(timeout 20 checkupdates 2>/dev/null) # arch
  # 0 = updates, 2 = none, anything else = no answer (no internet yet): say nothing
  case $? in 0 | 2) ;; *) return ;; esac
  updates=$(printf '%s' "$list" | grep -c '')
  # updates=$({ timeout 20 aptitude search '~U' 2>/dev/null || true; } | wc -l)  # apt (ubuntu, debian etc)

  if [ "$updates" -eq 0 ]; then
    printf "  ^c$green^     Fully Updated"
  else
    printf "  ^c$green^     $updates"" updates"
  fi
}

battery() {
  get_capacity="$(cat /sys/class/power_supply/BAT1/capacity)"
  printf "^c$blue^   $get_capacity"
}

brightness() {
  printf "^c$red^   "
  printf "^c$red^%.0f\n" $(cat /sys/class/backlight/*/brightness)
}

mem() {
  printf "^c$blue^^b$black^  "
  printf "^c$blue^ $(free -h | awk '/^Mem/ { print $3 }' | sed s/i//g)"
}

wlan() {
	case "$(cat /sys/class/net/wl*/operstate 2>/dev/null)" in
	up) printf "^c$black^ ^b$blue^ 󰤨 ^d^%s" " ^c$blue^Connected" ;;
	down) printf "^c$black^ ^b$blue^ 󰤭 ^d^%s" " ^c$blue^Disconnected" ;;
	esac
}

clock() {
	#printf "^c$black^ ^b$darkblue^ 󱑆 "
	printf "^c$black^^b$blue^ $(date '+%d/%m/%y %H:%M')  "
}

while true; do

  # count the updates every hour (1200 rounds of 3 s), right after pacman changed something, and every minute
  # as long as there is no answer
  packages=$(stat -c %Y /var/lib/pacman/local)
  if [ ! -e /var/lib/pacman/db.lck ] && { [ $((interval % 1200)) = 0 ] || [ "$packages" != "$counted" ] ||
    { [ -z "$updates" ] && [ $((interval % 20)) = 0 ]; }; }; then
    updates=$(pkg_updates)
    counted=$packages
  fi
  interval=$((interval + 1))

#  sleep 3 && xsetroot -name "$updates $(battery) $(brightness) $(cpu) $(mem) $(wlan) $(clock)"
  sleep 3
  # xsetroot fails once X is gone, so the bar ends with the session instead of outliving the logout.
  xsetroot -name "$updates  $(cpu) $(mem) $(clock)" || exit 0
done
