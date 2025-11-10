#!/bin/bash

# Quick script to create a distributable ZIP for Windows users

set -e

NEUTRALINO_DIR="$(cd "$(dirname "$0")" && pwd)"
DIST_DIR="$NEUTRALINO_DIR/dist/myapp"

# Check if build exists
if [ ! -f "$DIST_DIR/myapp-win_x64.exe" ]; then
    echo "❌ Error: Build not found!"
    echo "   Run ./build-app.sh first"
    exit 1
fi

# Create a clean distribution folder
echo "📦 Creating Windows distribution package..."
rm -rf "$NEUTRALINO_DIR/windows-dist"
mkdir -p "$NEUTRALINO_DIR/windows-dist"

# Copy necessary files
cp "$DIST_DIR/myapp-win_x64.exe" "$NEUTRALINO_DIR/windows-dist/"
cp "$DIST_DIR/resources.neu" "$NEUTRALINO_DIR/windows-dist/"

# Create a README for users
cat > "$NEUTRALINO_DIR/windows-dist/README.txt" << 'EOF'
How to Run This App
===================

1. Keep both files (the .exe and resources.neu) in the same folder
2. Double-click the .exe file to run the app
3. That's it! No installation needed.

Note: Windows might show a security warning the first time.
Click "More info" then "Run anyway" to proceed.

Enjoy!
EOF

# Create ZIP
cd "$NEUTRALINO_DIR"
ZIP_NAME="myapp-windows-$(date +%Y%m%d).zip"
zip -r "$ZIP_NAME" windows-dist/
mv "$ZIP_NAME" "$NEUTRALINO_DIR/"

# Cleanup
rm -rf windows-dist

echo ""
echo "✅ Windows distribution package created!"
echo ""
echo "📂 File: $ZIP_NAME"
echo "📏 Size: $(du -h "$ZIP_NAME" | cut -f1)"
echo ""
echo "🚀 Share this ZIP file with Windows users!"
echo ""
