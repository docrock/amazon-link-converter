#!/bin/bash

# Quick installation script for Amazon Link Converter Service

set -e  # Exit on error

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "========================================="
echo "Amazon Link Converter Service Installer"
echo "Store ID: infophreak-20"
echo "========================================="
echo ""

# Create necessary directories
echo "Creating directories..."
mkdir -p ~/Library/Scripts/amazon-link-converter
mkdir -p ~/Library/Logs
mkdir -p ~/Library/LaunchAgents

# Copy scripts to organized location
echo "Installing scripts to ~/Library/Scripts/amazon-link-converter/..."
cp "$SCRIPT_DIR/amazon-link-converter.sh" ~/Library/Scripts/amazon-link-converter/
cp "$SCRIPT_DIR/amazon-link-watcher.sh" ~/Library/Scripts/amazon-link-converter/
chmod +x ~/Library/Scripts/amazon-link-converter/*.sh

# Create plist with correct home directory
echo "Creating LaunchAgent configuration..."
cat > ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.infophreak.amazonlinkconverter</string>

    <key>ProgramArguments</key>
    <array>
        <string>$HOME/Library/Scripts/amazon-link-converter/amazon-link-watcher.sh</string>
    </array>

    <key>RunAtLoad</key>
    <true/>

    <key>KeepAlive</key>
    <true/>

    <key>StandardOutPath</key>
    <string>$HOME/Library/Logs/amazon-link-converter.out.log</string>

    <key>StandardErrorPath</key>
    <string>$HOME/Library/Logs/amazon-link-converter.err.log</string>

    <key>EnvironmentVariables</key>
    <dict>
        <key>PATH</key>
        <string>/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin</string>
    </dict>

    <key>ProcessType</key>
    <string>Background</string>

    <key>Nice</key>
    <integer>1</integer>
</dict>
</plist>
EOF

# Unload if already loaded (ignore errors)
echo "Checking for existing service..."
launchctl unload ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist 2>/dev/null || true

# Load the service
echo "Loading service..."
launchctl load ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist

# Start the service
echo "Starting service..."
launchctl start com.infophreak.amazonlinkconverter

# Wait a moment
sleep 2

# Check if running
if launchctl list | grep -q "amazonlinkconverter"; then
    echo ""
    echo "✓ Service installed and running successfully!"
    echo ""
    echo "Installation locations:"
    echo "  • Scripts: ~/Library/Scripts/amazon-link-converter/"
    echo "  • Service: ~/Library/LaunchAgents/"
    echo "  • Logs: ~/Library/Logs/"
    echo ""
    echo "The service will now:"
    echo "  • Monitor your clipboard for Amazon links"
    echo "  • Automatically convert them to affiliate links"
    echo "  • Start automatically when you log in"
    echo ""
    echo "Test it by copying this link:"
    echo "https://www.amazon.com/dp/B082X7K6F3?psc=1&th=1"
    echo ""
    echo "View logs: tail -f ~/Library/Logs/amazon-link-converter.log"
else
    echo ""
    echo "⚠ Warning: Service may not be running properly."
    echo "Check errors: tail -f ~/Library/Logs/amazon-link-converter.err.log"
fi
