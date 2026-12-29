#!/bin/bash
set -euo pipefail

rm -rf *.zip
rm -rf *.xcframework
xcodebuild -create-xcframework -framework VHBeautifyKit.framework -output VHBeautifyKit.xcframework
xcodebuild -create-xcframework -framework VHBFURender.framework -output VHBFURender.xcframework
zip -r -y VHBeautifyKit.xcframework.zip VHBeautifyKit.xcframework
zip -r -y VHBFURender.xcframework.zip VHBFURender.xcframework

FRAMEWORKS=("VHBeautifyKit" "VHBFURender")

for name in "${FRAMEWORKS[@]}"; do
    zip="${name}.xcframework.zip"
    checksum=$(swift package compute-checksum "$zip")
    echo "$name: $checksum"
done