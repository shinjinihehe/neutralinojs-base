#!/bin/bash

# Helper script to import a Next.js project into Neutralino.js
# Usage: ./import-nextjs.sh /path/to/nextjs-project

set -e

if [ -z "$1" ]; then
    echo "❌ Error: Please provide the path to your Next.js project"
    echo "Usage: ./import-nextjs.sh /path/to/nextjs-project"
    exit 1
fi

NEXTJS_PROJECT="$1"
NEUTRALINO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🚀 Importing Next.js project to Neutralino.js..."
echo ""

# Check if Next.js project exists
if [ ! -d "$NEXTJS_PROJECT" ]; then
    echo "❌ Error: Directory $NEXTJS_PROJECT does not exist"
    exit 1
fi

# Check if out folder exists in Next.js project
if [ ! -d "$NEXTJS_PROJECT/out" ]; then
    echo "⚠️  Warning: 'out' folder not found in $NEXTJS_PROJECT"
    echo "📦 Building Next.js project first..."
    cd "$NEXTJS_PROJECT"
    npm run build
    cd "$NEUTRALINO_DIR"
fi

# Remove old out folder if exists
if [ -d "$NEUTRALINO_DIR/out" ]; then
    echo "🗑️  Removing old out folder..."
    rm -rf "$NEUTRALINO_DIR/out"
fi

# Copy out folder
echo "📋 Copying out folder..."
cp -r "$NEXTJS_PROJECT/out" "$NEUTRALINO_DIR/"

# Update Neutralino binaries and client library
echo "📚 Updating Neutralino.js..."
neu update > /dev/null 2>&1

# Fix HTML files to include Neutralino.js
echo "🔧 Adding Neutralino.js scripts to HTML files..."
"$NEUTRALINO_DIR/fix-nextjs-html.sh"

echo ""
echo "✅ Import complete!"
echo ""
echo "🎯 Next steps:"
echo "   1. Customize neutralino.config.json (app name, window size, etc.)"
echo "   2. Run: neu run"
echo "   3. Build: neu build"
echo ""
