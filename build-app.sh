#!/bin/bash

# Script to build distributable desktop apps for all platforms

set -e

NEUTRALINO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🏗️  Building desktop application..."
echo ""

# Check if out folder exists
if [ ! -d "$NEUTRALINO_DIR/out" ]; then
    echo "❌ Error: 'out' folder not found!"
    echo "   Please copy your Next.js 'out' folder here first."
    exit 1
fi

# Check if neutralino.js exists in out folder
if [ ! -f "$NEUTRALINO_DIR/out/neutralino.js" ]; then
    echo "📚 Updating Neutralino.js..."
    neu update > /dev/null 2>&1
fi

# Fix HTML files if needed
echo "🔧 Ensuring Neutralino.js scripts are in HTML files..."
"$NEUTRALINO_DIR/fix-nextjs-html.sh"

# Build for all platforms
echo "📦 Building for Windows, macOS, and Linux..."
neu build

echo ""
echo "✅ Build complete!"
echo ""
echo "📂 Your distributable apps are in the 'dist/' folder:"
echo "   - Windows: dist/myapp/myapp-win_x64.exe"
echo "   - macOS: dist/myapp/myapp-mac_x64 (Intel) and myapp-mac_arm64 (Apple Silicon)"
echo "   - Linux: dist/myapp/myapp-linux_x64"
echo ""
echo "🚀 You can now:"
echo "   1. Copy the .exe file to a Windows laptop"
echo "   2. Run it directly - no installation needed!"
echo ""
