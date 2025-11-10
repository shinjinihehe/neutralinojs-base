# Distribution Guide: Sharing Your Desktop App

## 📦 What Gets Generated

When you run `./build-app.sh`, Neutralino.js creates:

### Files in `dist/myapp/`:
1. **Executables** (one per platform)
   - `myapp-win_x64.exe` - Windows 64-bit
   - `myapp-mac_x64` - macOS Intel
   - `myapp-mac_arm64` - macOS Apple Silicon
   - `myapp-linux_x64` - Linux 64-bit

2. **Resources** (shared by all)
   - `resources.neu` - Contains your app (HTML, CSS, JS, images, etc.)

## 🪟 Windows Distribution

### What to Share:
```
📁 YourApp/
  ├── myapp-win_x64.exe
  └── resources.neu
```

**Both files must be in the same folder!**

### How Users Run It:
1. Extract both files to a folder
2. Double-click `myapp-win_x64.exe`
3. That's it! No installation needed.

### Creating a ZIP for Distribution:
```bash
cd /Users/shinjini/myapp/dist/myapp
zip -r myapp-windows.zip myapp-win_x64.exe resources.neu
```

Now share `myapp-windows.zip` with Windows users.

## 🍎 macOS Distribution

### What to Share:
```
📁 YourApp/
  ├── myapp-mac_arm64 (for Apple Silicon)
  └── resources.neu
```

Or use `myapp-mac_universal` which works on both Intel and Apple Silicon.

### How Users Run It:
1. Extract files
2. Make executable: `chmod +x myapp-mac_arm64`
3. Run: `./myapp-mac_arm64`

## 🐧 Linux Distribution

Same as macOS - share the Linux binary with `resources.neu`.

## 📏 File Sizes

- Windows .exe: ~2.6 MB
- macOS binary: ~2.3 MB
- Linux binary: ~1.8 MB
- resources.neu: ~850 KB (contains your Next.js app)

**Total distribution size: ~3.5 MB** (Windows)

## 🔒 Security Notes

### Windows SmartScreen Warning
First-time users might see "Windows protected your PC" warning because the .exe isn't signed.

**Users can bypass this:**
1. Click "More info"
2. Click "Run anyway"

**To avoid this (optional):**
- Get a code signing certificate
- Sign your .exe with `signtool`

### macOS Gatekeeper
Similar to Windows, unsigned apps show a warning.

**Users can bypass:**
1. Right-click the app
2. Select "Open"
3. Click "Open" in the dialog

## 🎨 Customizing Before Distribution

Edit `/Users/shinjini/myapp/neutralino.config.json`:

```json
{
  "applicationId": "com.yourcompany.yourapp",
  "version": "1.0.0",
  "cli": {
    "binaryName": "YourAppName"
  },
  "modes": {
    "window": {
      "title": "Your App Title",
      "width": 1200,
      "height": 800
    }
  }
}
```

Then rebuild: `./build-app.sh`

## 📤 Distribution Checklist

- [ ] Test the app locally with `neu run`
- [ ] Customize app name and title in `neutralino.config.json`
- [ ] Run `./build-app.sh`
- [ ] Test the .exe on a Windows machine
- [ ] Create a ZIP with both .exe and resources.neu
- [ ] Write a simple README for users
- [ ] Share the ZIP file

## 🌐 Advanced: Web-Based Distribution

You can also host the files and let users download:

```
https://yoursite.com/downloads/
  ├── myapp-windows.zip
  ├── myapp-mac.zip
  └── myapp-linux.zip
```

## 💡 Pro Tips

1. **Keep resources.neu with the .exe** - They must be together
2. **Test on target platform** - Always test the .exe on actual Windows
3. **Version your builds** - Rename to `myapp-v1.0.0-win_x64.exe`
4. **Provide instructions** - Include a README.txt in the ZIP
5. **Update workflow** - Just replace `out` folder and rebuild for updates

## 🔄 Updating Your App

When you have a new version:
```bash
# 1. Get new Next.js build
cd /path/to/nextjs-project && npm run build

# 2. Replace out folder
rm -rf /Users/shinjini/myapp/out
cp -r /path/to/nextjs-project/out /Users/shinjini/myapp/

# 3. Update version in neutralino.config.json
# Change "version": "1.0.1"

# 4. Rebuild
cd /Users/shinjini/myapp && ./build-app.sh

# 5. Distribute new version
```

Your users just download the new ZIP and replace their old files!
