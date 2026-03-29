#!/bin/bash

CARD=$(awk '/sof-hda-dsp/{print $1; exit}' /proc/asound/cards)
HW="/dev/snd/hwC${CARD}D0"

[[ -z "$CARD" ]] && { echo "Sound card not found" >&2; exit 1; }

verb() { hda-verb "$HW" "$@" >/dev/null; }

apply() {
    if amixer -c "$CARD" get Headphone | grep -q '\[off\]'; then
        verb 0x16 0x701 0x0001  # connect 0x16 to speaker DAC
        verb 0x17 0x70C 0x0002  # enable speaker EAPD
        verb 0x01 0x715 0x0002  # GPIO: disable headphone amp
    else
        verb 0x16 0x701 0x0000  # connect 0x16 to headphone DAC
        verb 0x17 0x70C 0x0000  # disable speaker EAPD
        verb 0x01 0x717 0x0002  # GPIO direction: output
        verb 0x01 0x716 0x0002  # GPIO enable mask
        verb 0x01 0x715 0x0000  # GPIO: enable headphone amp
    fi
}

apply
journalctl --user -u wireplumber -f | grep --line-buffered "suspend-hook" | while read -r _; do apply; done
