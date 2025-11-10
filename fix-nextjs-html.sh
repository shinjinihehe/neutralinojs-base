#!/bin/bash

# Script to add Neutralino.js scripts to Next.js exported HTML files

set -e

NEUTRALINO_DIR="$(cd "$(dirname "$0")" && pwd)"
OUT_DIR="$NEUTRALINO_DIR/out"

echo "🔧 Adding Neutralino.js scripts to HTML files..."

# Find all HTML files in the out directory
find "$OUT_DIR" -name "*.html" -type f | while read -r html_file; do
    echo "   Processing: $(basename "$html_file")"
    
    # Check if neutralino.js script is already added
    if grep -q "neutralino.js" "$html_file"; then
        echo "   ✓ Already has neutralino.js"
    else
        # Add neutralino.js script before </head>
        sed -i '' 's|</head>|  <script src="/neutralino.js"></script>\n</head>|' "$html_file"
        
        # Add Neutralino init script before </body>
        sed -i '' 's|</body>|  <script>\n    if (typeof Neutralino !== "undefined") {\n      Neutralino.init();\n      Neutralino.events.on("windowClose", () => {\n        Neutralino.app.exit();\n      });\n    }\n  </script>\n</body>|' "$html_file"
        
        echo "   ✓ Added Neutralino.js scripts"
    fi
done

echo ""
echo "✅ Done! All HTML files have been updated."
echo ""
