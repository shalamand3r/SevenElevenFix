#!/bin/bash
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
xcrun -sdk iphoneos clang -arch arm64 -arch arm64e -mios-version-min=15.0 -dynamiclib \
  -install_name /Library/MobileSubstrate/DynamicLibraries/SevenElevenFix.dylib \
  -framework Foundation "$DIR/SevenElevenFix.m" -o "$DIR/SevenElevenFix.dylib"
ldid -S "$DIR/SevenElevenFix.dylib"
