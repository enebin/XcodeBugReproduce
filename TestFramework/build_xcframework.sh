#!/bin/bash

set -e

FRAMEWORK_NAME="TestFramework"
PROJECT_NAME="TestFramework.xcodeproj"
SCHEME_NAME="TestFramework"

BUILD_DIR="./build"
ARCHIVES_DIR="${BUILD_DIR}/archives"
OUTPUT_DIR="${BUILD_DIR}/output"

rm -rf "${BUILD_DIR}"
mkdir -p "${ARCHIVES_DIR}"
mkdir -p "${OUTPUT_DIR}"

echo "📱 Building for iOS..."
xcodebuild archive \
  -project "${PROJECT_NAME}" \
  -scheme "${SCHEME_NAME}" \
  -destination "generic/platform=iOS" \
  -archivePath "${ARCHIVES_DIR}/${FRAMEWORK_NAME}-iOS" \
  SKIP_INSTALL=NO \
  BUILD_LIBRARY_FOR_DISTRIBUTION=YES

echo "🖥️  Building for iOS Simulator..."
xcodebuild archive \
  -project "${PROJECT_NAME}" \
  -scheme "${SCHEME_NAME}" \
  -destination "generic/platform=iOS Simulator" \
  -archivePath "${ARCHIVES_DIR}/${FRAMEWORK_NAME}-iOS-Simulator" \
  SKIP_INSTALL=NO \
  BUILD_LIBRARY_FOR_DISTRIBUTION=YES

echo "💻 Building for macOS..."
xcodebuild archive \
  -project "${PROJECT_NAME}" \
  -scheme "${SCHEME_NAME}" \
  -destination "generic/platform=macOS" \
  -archivePath "${ARCHIVES_DIR}/${FRAMEWORK_NAME}-macOS" \
  SKIP_INSTALL=NO \
  BUILD_LIBRARY_FOR_DISTRIBUTION=YES

echo "📦 Creating XCFramework..."
xcodebuild -create-xcframework \
  -framework "${ARCHIVES_DIR}/${FRAMEWORK_NAME}-iOS.xcarchive/Products/Library/Frameworks/${FRAMEWORK_NAME}.framework" \
  -framework "${ARCHIVES_DIR}/${FRAMEWORK_NAME}-iOS-Simulator.xcarchive/Products/Library/Frameworks/${FRAMEWORK_NAME}.framework" \
  -framework "${ARCHIVES_DIR}/${FRAMEWORK_NAME}-macOS.xcarchive/Products/Library/Frameworks/${FRAMEWORK_NAME}.framework" \
  -output "${OUTPUT_DIR}/${FRAMEWORK_NAME}.xcframework"

echo "✅ XCFramework created successfully at ${OUTPUT_DIR}/${FRAMEWORK_NAME}.xcframework"
