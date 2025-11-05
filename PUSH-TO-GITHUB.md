# Push to GitHub Commands

## Step 1: Configure Git (if not already done)

```bash
# Set your name and email for commits
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"

# Or use GitHub's no-reply email to keep your email private:
git config --global user.email "docrock@users.noreply.github.com"
```

## Step 2: Create Initial Commit

```bash
cd ~/amazon-link-converter-package

# Add all files to git
git add .

# Create initial commit
git commit -m "Initial release v1.2.0

- Background clipboard monitoring service
- Automatic Amazon link conversion with affiliate tag
- Audio feedback (Purr for success, Sosumi for failure)
- Desktop notifications
- Organized macOS installation structure
- Auto-start on login via LaunchAgent
- Comprehensive documentation and installer"
```

## Step 3: Create GitHub Repository

Go to https://github.com/new and:
- Repository name: `amazon-link-converter`
- Description: `Automatically convert Amazon links to affiliate links with audio feedback for macOS`
- Public or Private: Choose your preference
- **DO NOT** initialize with README, .gitignore, or license (we already have these)
- Click "Create repository"

## Step 4: Push to GitHub

```bash
# Add GitHub as remote (replace 'docrock' with your username if different)
git remote add origin https://github.com/docrock/amazon-link-converter.git

# Rename branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

## Step 5: Verify

Go to https://github.com/docrock/amazon-link-converter and you should see:
- Beautiful README with badges
- All files and documentation
- Version history in CHANGELOG.md

## Alternative: Use GitHub CLI (if installed)

```bash
cd ~/amazon-link-converter-package

# Add and commit
git add .
git commit -m "Initial release v1.2.0"

# Create repo and push in one command
gh repo create amazon-link-converter --public --source=. --remote=origin --push
```

## Sharing with Your Friend

Once pushed, they can install with:

```bash
curl -L https://github.com/docrock/amazon-link-converter/archive/main.zip -o amazon-link-converter.zip
unzip amazon-link-converter.zip
cd amazon-link-converter-main
./install-service.sh
```

Or just send them the link: https://github.com/docrock/amazon-link-converter

## Future Updates

When you make changes:

```bash
cd ~/amazon-link-converter-package
git add .
git commit -m "Description of changes"
git push
```

Remember to update VERSION and CHANGELOG.md for each release!
