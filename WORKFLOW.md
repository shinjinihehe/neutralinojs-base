# Simple Workflow: Next.js to Desktop App

## 🎯 Goal
Replace the `out` folder and generate a Windows .exe (and other platform executables).

## 📋 Super Simple Steps

### 1. Get Your Next.js `out` Folder
From your Next.js project:
```bash
cd /path/to/your/nextjs-project
npm run build
```
(Make sure `output: 'export'` is in your `next.config.js`)

### 2. Replace the `out` Folder
```bash
# Delete old out folder
rm -rf /Users/shinjini/myapp/out

# Copy your new out folder
cp -r /path/to/your/nextjs-project/out /Users/shinjini/myapp/
```

### 3. Build Desktop Apps
```bash
cd /Users/shinjini/myapp
./build-app.sh
```

That's it! Your executables are ready.

## 📦 Where Are My Files?

All executables are in: `/Users/shinjini/myapp/dist/myapp/`

- **Windows**: `myapp-win_x64.exe` (2.6 MB)
- **macOS (Intel)**: `myapp-mac_x64`
- **macOS (Apple Silicon)**: `myapp-mac_arm64`
- **Linux**: `myapp-linux_x64`

## 🚀 Using the Windows .exe

1. Copy `myapp-win_x64.exe` to your Windows laptop
2. Copy `resources.neu` to the same folder
3. Double-click the .exe - it just works!

**Important**: The `.exe` needs `resources.neu` in the same directory.

## 🔄 Quick Workflow Summary

```bash
# 1. Build Next.js
cd /path/to/nextjs-project && npm run build

# 2. Replace out folder
rm -rf /Users/shinjini/myapp/out
cp -r /path/to/nextjs-project/out /Users/shinjini/myapp/

# 3. Build desktop apps
cd /Users/shinjini/myapp && ./build-app.sh

# 4. Get your .exe
# It's in: dist/myapp/myapp-win_x64.exe
```

## 🧪 Test Locally First

Before building, test it works:
```bash
cd /Users/shinjini/myapp
neu run
```

## 📝 Optional: Customize Your App

Edit `neutralino.config.json` to change:
- App name: `"binaryName": "YourAppName"`
- Window title: `"title": "Your App Title"`
- Window size: `"width": 1200, "height": 800"`
- App ID: `"applicationId": "com.yourcompany.yourapp"`

Then rebuild with `./build-app.sh`

## 🎨 Using the Helper Script (Alternative)

If your Next.js project is at a fixed location:
```bash
cd /Users/shinjini/myapp
./import-nextjs.sh /path/to/your/nextjs-project
./build-app.sh
```

Done! Your .exe is ready in `dist/myapp/`
