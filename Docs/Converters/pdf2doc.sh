#!/data/data/com.termux/files/usr/bin/bash
# PDF to DOCX converter – uses pandoc for speed, falls back to pdf2docx

INPUT="$1"
OUTPUT="${2:-${INPUT%.pdf}.docx}"

if [ -z "$INPUT" ]; then
    echo "Usage: pdf2doc.sh <input.pdf> [output.docx]"
    exit 1
fi

# Check for required tools and install if missing
if ! command -v pdftotext &>/dev/null || ! command -v pandoc &>/dev/null; then
    echo "📦 Installing poppler and pandoc (required for conversion)..."
    pkg install poppler pandoc -y
fi

# Convert using the fast pipeline
pdftotext -layout "$INPUT" - | pandoc -f markdown -t docx -o "$OUTPUT"

if [ $? -eq 0 ]; then
    echo "✅ Converted to $OUTPUT (Pandoc)"
else
    echo "❌ Conversion failed. Try using pdf2docx (python) if formatting is critical."
fi
