#!/bin/bash

# Chrome Extension Icons - Comprehensive Test Suite
# Run this script to verify all functionality

set -e  # Exit on error

echo "======================================"
echo "Chrome Extension Icons - Test Suite"
echo "======================================"
echo ""

# Setup
TEST_DIR="$(pwd)/test-output-$(date +%s)"
mkdir -p "$TEST_DIR"
cd "$TEST_DIR"

echo "Test directory: $TEST_DIR"
echo ""

# Test 1: Search
echo "[1/4] Testing search functionality..."
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js search "calendar" > /dev/null
if [ $? -eq 0 ]; then
  echo "✅ Search test passed"
else
  echo "❌ Search test failed"
  exit 1
fi
echo ""

# Test 2: Generate from Iconify
echo "[2/4] Testing icon generation from Iconify..."
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js generate \
  --icon "mdi:home" \
  --output "./icons" \
  --manifest "./manifest.json" > /dev/null

if [ -f "icons/icon16.png" ] && [ -f "icons/icon32.png" ] && [ -f "icons/icon48.png" ] && [ -f "icons/icon128.png" ] && [ -f "manifest.json" ]; then
  echo "✅ Icon generation test passed"
else
  echo "❌ Icon generation test failed"
  exit 1
fi
echo ""

# Test 3: Convert local SVG
echo "[3/4] Testing local SVG conversion..."
echo '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="40" fill="blue"/></svg>' > test.svg

node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js convert \
  --input "./test.svg" \
  --output "./icons-local" \
  --manifest "./manifest-local.json" > /dev/null

if [ -f "icons-local/icon16.png" ] && [ -f "icons-local/icon128.png" ]; then
  echo "✅ Local SVG conversion test passed"
else
  echo "❌ Local SVG conversion test failed"
  exit 1
fi
echo ""

# Test 4: Batch generation
echo "[4/4] Testing batch generation..."
cat > batch-config.json << 'EOF'
{
  "projects": [
    {
      "name": "Batch Test 1",
      "icon": "mdi:star",
      "output": "./batch1/icons",
      "manifest": "./batch1/manifest.json"
    },
    {
      "name": "Batch Test 2",
      "icon": "mdi:heart",
      "output": "./batch2/icons",
      "manifest": "./batch2/manifest.json"
    }
  ]
}
EOF

node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js batch \
  --config batch-config.json > /dev/null

if [ -d "batch1/icons" ] && [ -d "batch2/icons" ]; then
  echo "✅ Batch generation test passed"
else
  echo "❌ Batch generation test failed"
  exit 1
fi
echo ""

# Summary
echo "======================================"
echo "All tests passed! ✅"
echo "======================================"
echo ""
echo "Test files created in: $TEST_DIR"
echo "You can safely delete this directory."
echo ""
echo "Skill is ready to use! Try asking Claude:"
echo "  'I need a calendar icon for my Chrome extension'"
