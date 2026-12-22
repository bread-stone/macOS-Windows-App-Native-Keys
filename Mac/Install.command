#!/bin/bash
set -eu
cd "$(dirname "$0")"
if ! xcode-select -p >/dev/null 2>&1 || ! xcrun --find swiftc >/dev/null 2>&1; then
    echo "Command Line Tools 설치 후 다시 실행하세요."
    xcode-select --install || true
    exit 1
fi
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
app="$stage/RDPKeys.app"
mkdir -p "$app/Contents/MacOS" "$HOME/Applications"
cp Info.plist "$app/Contents/"
dest="$HOME/Applications/RDPKeys.app"
# Preserve the preference domain of an existing RDPKeys installation.
if [[ -f "$dest/Contents/Info.plist" ]]; then
    oldID=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$dest/Contents/Info.plist" || true)
    if [[ "$oldID" =~ ^local\.[a-zA-Z0-9-]+\.RDPKeys$ ]]; then
        /usr/libexec/PlistBuddy -c "Set :CFBundleIdentifier $oldID" "$app/Contents/Info.plist"
    fi
fi
xcrun swiftc -framework ServiceManagement -swift-version 5 -O -import-objc-header Router.h main.swift -o "$app/Contents/MacOS/RDPKeys"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
if [[ -e "$dest" ]]; then
    if pgrep -x RDPKeys >/dev/null; then
        echo "기존 RDPKeys를 메뉴 막대에서 종료한 뒤 다시 실행하세요."
        exit 1
    fi
    mv "$dest" "$dest.backup-$(date +%s)"
fi
mv "$app" "$dest"
echo "설치 완료. 손쉬운 사용에서 RDPKeys를 허용한 뒤 앱을 다시 실행하세요."
open "$dest"
