#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
if [[ $(uname -s) != Darwin ]] || ! xcrun --sdk iphoneos --show-sdk-path >/dev/null; then
    echo 'Нужен Mac с Xcode 26 и SDK для iOS.' >&2
    exit 1
fi
xcodebuild -version
sdk=$(xcrun --sdk iphoneos --show-sdk-version)
if [[ ${sdk%%.*} -lt 26 ]]; then
    echo 'Выберите Xcode 26 или новее в настройках Command Line Tools.' >&2
    exit 1
fi

# Only build the RU edition, with all dependencies resolved from the lock file.
test ! -e Flipper/Packages/MFKey32v2
test ! -e Flipper/Packages/Core/Sources/ReaderAttack
test ! -e Flipper/iOS/UI/Hub/ReaderAttack
grep -q 'developmentRegion = ru;' Flipper/Flipper.xcodeproj/project.pbxproj
mkdir -p build
checks=$(mktemp -d "$PWD/build/check.XXXXXX")
mkdir "$checks/sample"
printf 'Import test\n' > "$checks/sample/update.fuf"
tar -czf "$checks/sample.tgz" -C "$checks" sample
xcrun --sdk macosx swiftc -parse-as-library \
    Flipper/Packages/Core/Sources/Update/FirmwareFile.swift \
    .github/check-firmware-file.swift -o "$checks/check"
"$checks/check" "$checks/sample.tgz"

derived="$PWD/build/DerivedData"
xcodebuild -project Flipper/Flipper.xcodeproj \
    -scheme 'Flipper(iOS)' -configuration Release \
    -destination 'generic/platform=iOS' -sdk iphoneos \
    -derivedDataPath "$derived" \
    -onlyUsePackageVersionsFromResolvedFile \
    -skipMacroValidation \
    CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO \
    CODE_SIGN_IDENTITY="" DEVELOPMENT_TEAM="" \
    CURRENT_PROJECT_VERSION=2 FLIPPER_PACKAGE_RU=YES build

app="$derived/Build/Products/Release-iphoneos/Flipper.app"
test -x "$app/Flipper"
test "$(plutil -extract CFBundleDevelopmentRegion raw "$app/Info.plist")" = ru
test "$(plutil -extract CFBundleVersion raw "$app/Info.plist")" = 2
xcrun lipo "$app/Flipper" -verify_arch arm64
for ext in KeyPreview ActivityWidget LiveWidgetExtension; do
    test -x "$app/PlugIns/$ext.appex/$ext"
done

stage=$(mktemp -d "$PWD/build/ipa.XXXXXX")
mkdir "$stage/Payload"
ditto "$app" "$stage/Payload/Flipper.app"
ipa="$PWD/build/Flipper-RU-unsigned.ipa"
(cd "$stage" && /usr/bin/zip -qry app.ipa Payload)
unzip -tq "$stage/app.ipa"
mv "$stage/app.ipa" "$ipa"
echo "IPA без подписи сохранён в $ipa"
