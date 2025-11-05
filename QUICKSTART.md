# Amazon Link Converter for macOS

**Automatically converts Amazon links to affiliate links with store ID: infophreak-20**

## What This Does

When you copy an Amazon link like:
```
https://www.amazon.com/dp/B082X7K6F3?psc=1&th=1
```

It automatically converts it to:
```
https://www.amazon.com/dp/B082X7K6F3?tag=infophreak-20
```

## Quick Start (5 seconds)

1. **Extract this folder** to your Mac
2. **Open Terminal** and navigate to this folder:
   ```bash
   cd ~/Downloads/amazon-link-converter-package
   ```
3. **Run the installer:**
   ```bash
   ./install-service.sh
   ```
4. **Done!** Just copy any Amazon link and it'll auto-convert

## What Gets Installed

Everything is organized in proper macOS locations:
- **Scripts:** `~/Library/Scripts/amazon-link-converter/`
- **Service:** `~/Library/LaunchAgents/`
- **Logs:** `~/Library/Logs/`

The service will:
- Monitor your clipboard automatically
- Run at login
- Show notifications when converting links
- Play audio feedback (Purr = success, Sosumi = failure)
- Keep organized logs of all conversions

## Need to Change the Store ID?

Before installing, edit `amazon-link-watcher.sh` and change this line:
```bash
STORE_ID="infophreak-20"
```
to your own affiliate ID. Or after installing, edit:
```bash
~/Library/Scripts/amazon-link-converter/amazon-link-watcher.sh
```
Then restart the service.

## Files Included

- `amazon-link-converter.sh` - Manual conversion tool
- `amazon-link-watcher.sh` - Background clipboard monitor
- `com.infophreak.amazonlinkconverter.plist` - macOS service configuration
- `install-service.sh` - One-click installer
- `INSTALL.md` - Detailed documentation
- `README.md` - This file

## Uninstall

```bash
launchctl stop com.infophreak.amazonlinkconverter
launchctl unload ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist
rm ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist
rm -rf ~/Library/Scripts/amazon-link-converter
rm ~/Library/Logs/amazon-link-converter*.log
```

## Questions or Issues?

See `INSTALL.md` for complete documentation including troubleshooting, manual installation, and advanced usage.

---

**Requirements:** macOS (any recent version)
**License:** Free to use and modify
