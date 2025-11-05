#!/bin/bash

# Amazon Link Converter for macOS
# Hardcoded Store ID: infophreak-20

STORE_ID="infophreak-20"

# Function to convert Amazon link
convert_amazon_link() {
    local url="$1"

    # Check if URL is empty
    if [ -z "$url" ]; then
        echo "Error: No URL provided" >&2
        return 1
    fi

    # Check if it's an Amazon link
    if [[ ! "$url" =~ amazon\.com ]]; then
        echo "Error: Not an Amazon URL" >&2
        return 1
    fi

    # Find the position of the first question mark and strip everything after it
    local base_url="${url%%\?*}"

    # Construct the new URL with the affiliate tag
    local converted_url="${base_url}?tag=${STORE_ID}"

    echo "$converted_url"
}

# Main script logic
main() {
    if [ $# -eq 0 ]; then
        # No arguments provided, read from stdin or clipboard
        if [ -t 0 ]; then
            # Interactive mode - try to get from clipboard
            if command -v pbpaste &> /dev/null; then
                url=$(pbpaste)
                if [ -n "$url" ]; then
                    converted=$(convert_amazon_link "$url")
                    if [ $? -eq 0 ]; then
                        echo "$converted"
                        # Copy back to clipboard
                        echo "$converted" | pbcopy
                        echo "✓ Converted link copied to clipboard" >&2
                    fi
                else
                    echo "Error: Clipboard is empty" >&2
                    exit 1
                fi
            else
                echo "Error: pbpaste not found" >&2
                exit 1
            fi
        else
            # Reading from stdin
            while IFS= read -r url; do
                converted=$(convert_amazon_link "$url")
                if [ $? -eq 0 ]; then
                    echo "$converted"
                fi
            done
        fi
    else
        # Arguments provided - convert each one
        for url in "$@"; do
            converted=$(convert_amazon_link "$url")
            if [ $? -eq 0 ]; then
                echo "$converted"
            fi
        done
    fi
}

main "$@"
