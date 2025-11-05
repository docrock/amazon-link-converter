# Amazon Link Converter Service for macOS

Automatically converts Amazon links to affiliate links with store ID: **infophreak-20**

## Organized Installation Locations

After installation, files will be properly organized in macOS standard locations:

- **Scripts:** `~/Library/Scripts/amazon-link-converter/`
  - `amazon-link-converter.sh` - Command-line tool for manual conversion
  - `amazon-link-watcher.sh` - Background service that monitors clipboard
- **Service:** `~/Library/LaunchAgents/`
  - `com.infophreak.amazonlinkconverter.plist` - LaunchAgent configuration
- **Logs:** `~/Library/Logs/`
  - `amazon-link-converter.log` - Conversion activity log
  - `amazon-link-converter.out.log` - Standard output
  - `amazon-link-converter.err.log` - Error log

## Installation Instructions

### Option 1: Install as Auto-Running Service (Recommended - One Command!)

This will automatically monitor your clipboard and convert Amazon links in the background.

```bash
# Run the installer (that's it!)
./install-service.sh
```

Or manually:

```bash
# 1. Create directories and copy files
mkdir -p ~/Library/Scripts/amazon-link-converter
cp amazon-link-converter.sh amazon-link-watcher.sh ~/Library/Scripts/amazon-link-converter/
chmod +x ~/Library/Scripts/amazon-link-converter/*.sh

# 2. Install and load the service
cp com.infophreak.amazonlinkconverter.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist
launchctl start com.infophreak.amazonlinkconverter
```

The service will now:
- Start automatically when you log in
- Monitor your clipboard every 2 seconds
- Auto-convert any Amazon links you copy
- Show a notification when a link is converted

### Option 2: Manual Command-Line Usage

Use the script manually whenever you need to convert a link:

```bash
# Convert a link from clipboard and copy result back
~/Library/Scripts/amazon-link-converter/amazon-link-converter.sh

# Convert a specific URL
~/Library/Scripts/amazon-link-converter/amazon-link-converter.sh "https://www.amazon.com/dp/B082X7K6F3?psc=1&th=1"

# Convert multiple URLs
~/Library/Scripts/amazon-link-converter/amazon-link-converter.sh "url1" "url2" "url3"

# Pipe URLs from a file
cat links.txt | ~/Library/Scripts/amazon-link-converter/amazon-link-converter.sh

# Optional: Add to PATH for easier access
echo 'export PATH="$HOME/Library/Scripts/amazon-link-converter:$PATH"' >> ~/.zshrc
# Then you can just use: amazon-link-converter.sh "url"
```

## Managing the Service

### Check if service is running
```bash
launchctl list | grep amazonlinkconverter
```

### Stop the service
```bash
launchctl stop com.infophreak.amazonlinkconverter
```

### Restart the service
```bash
launchctl stop com.infophreak.amazonlinkconverter
launchctl start com.infophreak.amazonlinkconverter
```

### Unload the service (prevent auto-start)
```bash
launchctl unload ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist
```

### View logs
```bash
# Service logs
tail -f ~/Library/Logs/amazon-link-converter.log

# Error logs
tail -f ~/Library/Logs/amazon-link-converter.err.log

# Output logs
tail -f ~/Library/Logs/amazon-link-converter.out.log
```

## Examples

### Before
```
https://www.amazon.com/dp/B082X7K6F3?psc=1&th=1
```

### After
```
https://www.amazon.com/dp/B082X7K6F3?tag=infophreak-20
```

## Troubleshooting

### Service not starting
1. Check permissions: `ls -la ~/Library/Scripts/amazon-link-converter/` (scripts should show `-rwxr-xr-x`)
2. Check logs: `tail -f ~/Library/Logs/amazon-link-converter.err.log`
3. Verify paths in plist: `cat ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist`

### Links not converting
1. Make sure the service is running: `launchctl list | grep amazonlinkconverter`
2. Check if it's an Amazon.com link (must contain "amazon.com")
3. The service only converts new clipboard content (copy the link again)
4. Check the conversion log: `tail -f ~/Library/Logs/amazon-link-converter.log`

### Change the store ID
Edit `~/Library/Scripts/amazon-link-converter/amazon-link-watcher.sh` and change the line:
```bash
STORE_ID="infophreak-20"
```
Then restart the service:
```bash
launchctl stop com.infophreak.amazonlinkconverter
launchctl start com.infophreak.amazonlinkconverter
```

## Uninstall

```bash
# Stop and unload the service
launchctl stop com.infophreak.amazonlinkconverter
launchctl unload ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist

# Remove all files
rm ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist
rm -rf ~/Library/Scripts/amazon-link-converter
rm ~/Library/Logs/amazon-link-converter*.log
```
