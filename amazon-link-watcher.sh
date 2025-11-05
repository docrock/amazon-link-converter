#!/bin/bash

# Amazon Link Watcher Service for macOS
# Monitors clipboard and auto-converts Amazon links
# Hardcoded Store ID: infophreak-20

STORE_ID="infophreak-20"
LOG_FILE="$HOME/Library/Logs/amazon-link-converter.log"
LAST_CLIPBOARD=""

# Create log directory if it doesn't exist
mkdir -p "$(dirname "$LOG_FILE")"

# Function to log messages
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# Function to convert Amazon link
convert_amazon_link() {
    local url="$1"

    # Check if it's an Amazon link
    if [[ ! "$url" =~ amazon\.com ]]; then
        return 1
    fi

    # Find the position of the first question mark and strip everything after it
    local base_url="${url%%\?*}"

    # Construct the new URL with the affiliate tag
    local converted_url="${base_url}?tag=${STORE_ID}"

    echo "$converted_url"
}

# Function to check and convert clipboard
check_clipboard() {
    local current_clipboard
    current_clipboard=$(pbpaste 2>/dev/null)

    # Check if clipboard has changed and contains an Amazon link
    if [ -n "$current_clipboard" ] && [ "$current_clipboard" != "$LAST_CLIPBOARD" ]; then
        if [[ "$current_clipboard" =~ amazon\.com ]]; then
            # Check if it's not already converted
            if [[ ! "$current_clipboard" =~ tag=$STORE_ID ]]; then
                converted=$(convert_amazon_link "$current_clipboard")
                if [ $? -eq 0 ]; then
                    echo "$converted" | pbcopy
                    log_message "✓ Converted: $current_clipboard -> $converted"

                    # Send notification
                    osascript -e "display notification \"Amazon link converted!\" with title \"Link Converter\"" 2>/dev/null

                    # Play success sound (Purr)
                    afplay /System/Library/Sounds/Purr.aiff 2>/dev/null &
                else
                    log_message "✗ Failed to convert: $current_clipboard"

                    # Play failure sound (Sosumi)
                    afplay /System/Library/Sounds/Sosumi.aiff 2>/dev/null &
                fi
            fi
        fi
        LAST_CLIPBOARD="$current_clipboard"
    fi
}

# Log startup
log_message "Amazon Link Watcher started"

# Main monitoring loop
while true; do
    check_clipboard
    sleep 2  # Check every 2 seconds
done
