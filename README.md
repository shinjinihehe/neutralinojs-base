# Neutralino.js Base Template for Next.js Projects

This is a **reusable base template** for converting any Next.js project into a Neutralino.js desktop application.

## 🎯 Purpose

Use this directory as a base to convert your existing Next.js projects into cross-platform desktop apps using Neutralino.js.

## 📋 Prerequisites

- Node.js and npm installed
- Neutralino.js CLI: `npm install -g @neutralinojs/neu`
- An existing Next.js project with static export configured

## 🚀 How to Use This Template

### Step 1: Configure Your Next.js Project for Static Export

In your Next.js project, update `next.config.js`:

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

**Note:** With `output: 'export'`, Next.js automatically creates an `out` folder when you run `next build`. No need to specify `distDir`.

### Step 2: Build Your Next.js Project

```bash
cd /path/to/your/nextjs-project
npm run build
```

This automatically creates an `out` folder with your static site (when `output: 'export'` is set).

### Step 3: Copy the `out` Folder to This Neutralino Project

```bash
# From your Next.js project directory
cp -r out /Users/shinjini/myapp/
```

Or manually copy the `out` folder into this `myapp` directory.

### Step 4: Copy neutralino.js Client Library

```bash
cd /Users/shinjini/myapp
cp node_modules/@neutralinojs/neu/dist/neutralino.js out/
```

### Step 5: Run Your Desktop App

```bash
cd /Users/shinjini/myapp
neu run
```

## 🔧 Configuration

The `neutralino.config.json` is already configured to:
- Use `/out/` as the document root (matches Next.js export)
- Serve your static Next.js app
- Enable native APIs for desktop features

### Customizing Your App

Edit `neutralino.config.json` to change:
- **Window title**: `modes.window.title`
- **Window size**: `modes.window.width` and `height`
- **App name**: `cli.binaryName`
- **App ID**: `applicationId`

## 📦 Building for Distribution

```bash
# Build for all platforms
neu build

# Build for specific platform
neu build --linux
neu build --mac
neu build --win
```

Binaries will be in the `dist/` folder.

## 🔄 Workflow for New Projects

1. Keep this `myapp` directory as your base template
2. For each new Next.js project:
   - Build with `npm run build` (creates `out` folder)
   - Copy `out` folder here
   - Copy `neutralino.js` to `out/`
   - Run with `neu run`
3. Customize `neutralino.config.json` for each project

## 📝 Notes

- The `out` folder is gitignored by default
- Make sure your Next.js app uses `output: 'export'` mode
- Images must have `unoptimized: true` in Next.js config
- API routes won't work in static export mode
