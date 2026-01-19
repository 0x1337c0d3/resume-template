#!/bin/bash

# Resume conversion script
# Usage: ./word.sh [input.md] [output-name]

INPUT="${1:-base.md}"
OUTPUT_NAME="${2:-resume}"
OUTPUT_DIR="output"

# Ensure output directory exists
mkdir -p "$OUTPUT_DIR"

# Metadata
TITLE="Resume - Peter Johnson"
AUTHOR="Peter Johnson"

echo "Converting $INPUT to Word and PDF..."

# Convert to Word (.docx)
pandoc "$INPUT" \
  -o "$OUTPUT_DIR/${OUTPUT_NAME}.docx" \
  --metadata title="$TITLE" \
  --metadata author="$AUTHOR" \
  --standalone

echo "✓ Created $OUTPUT_DIR/${OUTPUT_NAME}.docx"

# Convert to HTML (intermediate step for PDF)
pandoc "$INPUT" \
  -o "$OUTPUT_DIR/${OUTPUT_NAME}.html" \
  --metadata title="$TITLE" \
  --metadata author="$AUTHOR" \
  --standalone \
  --css=styles.css 2>/dev/null || \
  pandoc "$INPUT" \
  -o "$OUTPUT_DIR/${OUTPUT_NAME}.html" \
  --metadata title="$TITLE" \
  --metadata author="$AUTHOR" \
  --standalone

# Convert HTML to PDF using Chrome headless
/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome \
  --headless \
  --disable-gpu \
  --no-pdf-header-footer \
  --print-to-pdf="$OUTPUT_DIR/${OUTPUT_NAME}.pdf" \
  "$OUTPUT_DIR/${OUTPUT_NAME}.html" 2>/dev/null

echo "✓ Created $OUTPUT_DIR/${OUTPUT_NAME}.pdf"

# Clean up intermediate HTML file
rm "$OUTPUT_DIR/${OUTPUT_NAME}.html"
echo ""
echo "Done! Files created in $OUTPUT_DIR/"
