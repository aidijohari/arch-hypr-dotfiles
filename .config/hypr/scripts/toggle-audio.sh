#!/bin/bash

# List your devices
SPEAKER="alsa_output.pci-0000_00_1f.3-platform-skl_hda_dsp_generic.HiFi__Speaker__sink"
HEADSET="bluez_output.AC_12_2F_A1_CD_39.1"

SPEAKER_ICON=""   # Font Awesome speaker icon
HEADSET_ICON=""   # Font Awesome headset icon

# If --status is passed, just output icon
if [[ "$1" == "--status" ]]; then
    CURRENT=$(pactl get-default-sink)
    if [ "$CURRENT" = "$SPEAKER" ]; then
        echo "$SPEAKER_ICON"
    else
        echo "$HEADSET_ICON"
    fi
    exit 0
fi

# Otherwise toggle device
CURRENT=$(pactl get-default-sink)
if [ "$CURRENT" = "$SPEAKER" ]; then
    pactl set-default-sink "$HEADSET"
    pactl list short sink-inputs | awk '{print $1}' | xargs -r -n1 pactl move-sink-input "$HEADSET"
else
    pactl set-default-sink "$SPEAKER"
    pactl list short sink-inputs | awk '{print $1}' | xargs -r -n1 pactl move-sink-input "$SPEAKER"
fi

