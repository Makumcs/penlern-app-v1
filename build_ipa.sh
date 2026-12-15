#!/bin/bash

# Penlern Build Script
# This script generates the Xcode project, archives it, and exports an IPA.

PROJECT_NAME="Penlern"
OUTPUT_DIR="./build"

echo "--- Generating Xcode Project ---"
if command -v xcodegen &> /dev/null; then
    xcodegen generate
else
    echo "Error: xcodegen not found. Please install it to use this script."
    exit 1
fi

echo "--- Archiving Project ---"
xcodebuild archive \
    -scheme $PROJECT_NAME \
    -destination 'generic/platform=iOS' \
    -archivePath "$OUTPUT_DIR/$PROJECT_NAME.xcarchive" \
    SKIP_INSTALLS=NO \
    CODE_SIGNING_ALLOWED=YES

echo "--- Exporting IPA ---"
mkdir -p "$OUTPUT_DIR"
xcodebuild -exportArchive \
    -archivePath "$OUTPUT_DIR/$PROJECT_NAME.xcarchive" \
    -destination 'generic/platform=iOS' \
    -exportOptionsPlist export_options.plist \
    -exportPath "$OUTPUT_DIR"

echo "Build complete! IPA is located in $OUTPUT_DIR"
