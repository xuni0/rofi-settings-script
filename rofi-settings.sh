#!/bin/bash

# Define the terminal emulator (change this to your preferred terminal)
TERMINAL="kitty"

# Define the menu options
options="Network
Bluetooth
Audio Mixer"

# Show rofi menu and capture selection
selected=$(echo -e "$options" | rofi -dmenu -i -p "Select Tool:")

# Execute the selected tool
case "$selected" in
    "Network")
        $TERMINAL --class "floating-tool" -e nmtui
        ;;
    "Bluetooth")
        $TERMINAL --class "floating-tool" -e bluetui
        ;;
    "Audio Mixer")
        $TERMINAL --class "floating-tool" -e wiremix
        ;;
    *)
        # Exit if nothing selected or invalid selection
        exit 0
        ;;
esac
