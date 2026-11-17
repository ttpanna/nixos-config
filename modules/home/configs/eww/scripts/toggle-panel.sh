#!/usr/bin/env bash

panel="$1"
[ -z "$panel" ] && exit 0

panels=" audio wifi bluetooth battery quicksettings "
case "$panels" in
    *" $panel "*) ;;
    *) exit 0 ;;
esac

# Lock non bloccante: se un altro click è in corso, ignora il nuovo click.
exec 9>"${XDG_RUNTIME_DIR:-/tmp}/eww-panel-toggle.lock"
flock -n 9 || exit 0

# Evita che i processi Eww ereditino il descrittore del lock.
if eww active-windows 2>/dev/null | grep -q "^${panel}: "; then
    eww close "$panel" 9>&-
    exit 0
fi

for p in audio wifi bluetooth battery quicksettings; do
    [ "$p" = "$panel" ] && continue
    eww close "$p" 9>&- 2>/dev/null
done

eww open "$panel" 9>&-
