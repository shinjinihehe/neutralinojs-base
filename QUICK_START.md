# Quick Start Guide

## 🎯 Goal
Convert your existing Next.js project (`/Users/shinjini/Tradesim-frontend`) into a desktop app.

## ⚡ Quick Commands

### Option 1: Using the Helper Script (Recommended)
```bash
cd /Users/shinjini/myapp
./import-nextjs.sh /Users/shinjini/Tradesim-frontend
neu run
```

### Option 2: Manual Steps
```bash
# 1. Build your Next.js project
cd /Users/shinjini/Tradesim-frontend
npm run build

# 2. Copy the out folder
cp -r out /Users/shinjini/myapp/

# 3. Copy Neutralino.js client library
cd /Users/shinjini/myapp
cp node_modules/@neutralinojs/neu/dist/neutralino.js out/

# 4. Run the desktop app
neu run
```

## 📝 Before You Start

Make sure your `/Users/shinjini/Tradesim-frontend/next.config.js` has:
```js
/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'export',  // Enable static export
  images: {
    unoptimized: true,  // Required for static export
  },
};

module.exports = nextConfig;
```

**Note:** With `output: 'export'`, running `npm run build` automatically creates the `out` folder.

## 🎨 Customize Your App

Edit `neutralino.config.json`:
- Change `"title": "myapp"` to your app name
- Adjust window size: `"width": 800, "height": 500`
- Change binary name: `"binaryName": "myapp"`

## 📦 Build for Distribution

```bash
# Build for all platforms
neu build

# Or specific platform
neu build --mac
neu build --win
neu build --linux
```

Your app will be in the `dist/` folder!

## 🔄 Update Workflow

When you make changes to your Next.js project:
```bash
cd /Users/shinjini/Tradesim-frontend
npm run build
cd /Users/shinjini/myapp
rm -rf out
cp -r /Users/shinjini/Tradesim-frontend/out .
cp node_modules/@neutralinojs/neu/dist/neutralino.js out/
neu run
```

Or simply run: `./import-nextjs.sh /Users/shinjini/Tradesim-frontend`
