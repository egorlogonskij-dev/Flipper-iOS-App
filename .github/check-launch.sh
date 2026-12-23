#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
derived="$PWD/build/Simulator"
udid=$(xcrun simctl list devices available -j | python3 -c '
import json, sys
devices = json.load(sys.stdin)["devices"]
for runtime in sorted(devices, reverse=True):
    if ".iOS-" not in runtime:
        continue
    for device in devices[runtime]:
        if device["name"].startswith("iPhone"):
            print(device["udid"])
            sys.exit(0)
sys.exit("No iPhone simulator available")
')
# Let Xcode select the SDK per target. MacroPlugin runs on the Mac.
xcodebuild -project Flipper/Flipper.xcodeproj \
    -scheme 'Flipper(iOS)' -configuration Release \
    -destination "platform=iOS Simulator,id=$udid" \
    -derivedDataPath "$derived" -onlyUsePackageVersionsFromResolvedFile \
    -skipMacroValidation CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO \
    CODE_SIGN_IDENTITY="" DEVELOPMENT_TEAM="" ONLY_ACTIVE_ARCH=YES \
    SWIFT_ENABLE_EXPLICIT_MODULES=NO \
    CURRENT_PROJECT_VERSION=1 FLIPPER_PACKAGE_RU=YES build

app="$derived/Build/Products/Release-iphonesimulator/Flipper.app"
bundle=$(plutil -extract CFBundleIdentifier raw "$app/Info.plist")
xcrun simctl bootstatus "$udid" -b
xcrun simctl install "$udid" "$app"
data=$(xcrun simctl get_app_container "$udid" "$bundle" data)
support="$data/Library/Application Support"
mkdir -p "$support"
touch "$support/unrelated"

check_launch() {
    result=$(xcrun simctl launch "$udid" "$bundle" -NoAppGroup)
    echo "$result"
    pid=${result##* }
    sleep 15
    xcrun simctl io "$udid" screenshot "build/launch-$1.png"
    if ! kill -0 "$pid" 2>/dev/null; then
        echo "Flipper exited on launch $1"
        find "$HOME/Library/Logs/DiagnosticReports" -name 'Flipper*.ips' \
            -exec head -c 8000 {} \;
        exit 1
    fi
    test -f "$support/unrelated"
    test -d "$support/Flipper/logs"
}

check_launch first
touch "$support/Flipper/persist"
xcrun simctl terminate "$udid" "$bundle"
check_launch second
test -f "$support/Flipper/persist"
echo "Both launches passed. Local data persisted."
