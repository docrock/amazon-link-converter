# 🔗 Amazon Link Converter for macOS

> Automatically convert Amazon links to affiliate links with audio feedback

[![Version](https://img.shields.io/badge/version-1.2.0-blue.svg)](https://github.com/docrock/amazon-link-converter)
[![macOS](https://img.shields.io/badge/macOS-10.15+-success.svg)](https://www.apple.com/macos)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

A lightweight macOS background service that monitors your clipboard and automatically converts Amazon product links to affiliate links. Get instant audio feedback with every conversion!

## ✨ Features

- 🎯 **Automatic Conversion** - Just copy any Amazon link, conversion happens in 2 seconds
- 🔊 **Audio Feedback** - Purr sound on success, Sosumi on failure
- 🔔 **Desktop Notifications** - Visual confirmation of conversions
- 📁 **Organized Installation** - Follows macOS conventions (`~/Library/Scripts/`, `~/Library/LaunchAgents/`)
- 🚀 **Auto-Start** - Runs automatically at login
- 📝 **Activity Logging** - Track all conversions in `~/Library/Logs/`
- 🎨 **ADHD-Friendly** - Immediate sensory feedback, organized structure

## 📸 How It Works

**Before:**
```
https://www.amazon.com/dp/B082X7K6F3?psc=1&th=1&ref=xyz&tag=other-20
```

**After (automatically in clipboard):**
```
https://www.amazon.com/dp/B082X7K6F3?tag=infophreak-20
```

## 🚀 Quick Start

### Installation (30 seconds)

```bash
# 1. Download and extract
curl -L https://github.com/docrock/amazon-link-converter/archive/main.zip -o amazon-link-converter.zip
unzip amazon-link-converter.zip
cd amazon-link-converter-main

# 2. Run installer
./install-service.sh

# 3. Done! Test by copying an Amazon link
```

### What Gets Installed

```
~/Library/
├── Scripts/amazon-link-converter/
│   ├── amazon-link-converter.sh       # Manual CLI tool
│   └── amazon-link-watcher.sh         # Background service
├── LaunchAgents/
│   └── com.infophreak.amazonlinkconverter.plist
└── Logs/
    └── amazon-link-converter.log      # Activity log
```

## 🎵 Audio Feedback

- **Purr** 😺 - Conversion successful
- **Sosumi** 🔔 - Conversion failed (rare)

## 🛠 Configuration

### Change Your Affiliate Store ID

**Before installing:**
```bash
# Edit the store ID in the package
nano amazon-link-watcher.sh
# Change: STORE_ID="infophreak-20" to your ID
./install-service.sh
```

**After installing:**
```bash
# Edit the installed version
nano ~/Library/Scripts/amazon-link-converter/amazon-link-watcher.sh
# Change: STORE_ID="infophreak-20" to your ID

# Restart service
launchctl stop com.infophreak.amazonlinkconverter
launchctl start com.infophreak.amazonlinkconverter
```

### Manual Command-Line Usage

```bash
# Convert from clipboard
~/Library/Scripts/amazon-link-converter/amazon-link-converter.sh

# Convert specific URL
~/Library/Scripts/amazon-link-converter/amazon-link-converter.sh "https://amazon.com/..."

# Add to PATH for easier access
echo 'export PATH="$HOME/Library/Scripts/amazon-link-converter:$PATH"' >> ~/.zshrc
```

## 📋 Management Commands

```bash
# Check if service is running
launchctl list | grep amazonlinkconverter

# Stop service
launchctl stop com.infophreak.amazonlinkconverter

# Start service
launchctl start com.infophreak.amazonlinkconverter

# View logs
tail -f ~/Library/Logs/amazon-link-converter.log

# Uninstall completely
launchctl stop com.infophreak.amazonlinkconverter
launchctl unload ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist
rm ~/Library/LaunchAgents/com.infophreak.amazonlinkconverter.plist
rm -rf ~/Library/Scripts/amazon-link-converter
rm ~/Library/Logs/amazon-link-converter*.log
```

## 🧪 Testing

```bash
# Test the conversion manually
echo "https://www.amazon.com/dp/B082X7K6F3?psc=1" | pbcopy
# Wait 2 seconds, then paste - should be converted!

# Check recent conversions
tail -5 ~/Library/Logs/amazon-link-converter.log
```

## 📚 Documentation

- [QUICKSTART.md](QUICKSTART.md) - Fast installation guide
- [INSTALL.md](INSTALL.md) - Detailed installation and troubleshooting
- [CHANGELOG.md](CHANGELOG.md) - Version history

## 🤝 Contributing

Contributions welcome! Feel free to:
- Report bugs via [Issues](https://github.com/docrock/amazon-link-converter/issues)
- Submit pull requests
- Suggest new features
- Share your affiliate success stories!

## 📄 License

MIT License - feel free to use and modify!

## 🙏 Acknowledgments

- Built with love for the ADHD community 🧠
- Inspired by the need for instant feedback and organization
- System sounds courtesy of Apple's classic Mac audio library

## 💡 Tips

- **For Teams:** Fork and customize with your team's affiliate ID
- **Multiple Stores:** Create separate services for different affiliate programs
- **Keyboard Maestro:** Trigger manual conversion with a hotkey
- **Analytics:** Parse the log file for conversion statistics

## 🐛 Troubleshooting

**No sound playing?**
- Check System Preferences → Sound → Sound Effects volume
- Test: `afplay /System/Library/Sounds/Purr.aiff`

**Service not starting?**
- Check logs: `tail -f ~/Library/Logs/amazon-link-converter.err.log`
- Verify permissions: `ls -la ~/Library/Scripts/amazon-link-converter/`

**Links not converting?**
- Ensure it's an amazon.com link
- Service only converts new clipboard content (copy again)
- Check service status: `launchctl list | grep amazonlinkconverter`

## 📊 Stats

- **Install Time:** ~30 seconds
- **Memory Usage:** <2MB
- **CPU Usage:** Negligible (~0.1% when active)
- **Clipboard Check Interval:** 2 seconds

---

**Made with ❤️ by [docrock](https://github.com/docrock)**

⭐ Star this repo if it helps you earn those affiliate commissions!
