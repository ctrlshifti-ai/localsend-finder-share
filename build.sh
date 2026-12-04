#!/bin/zsh
# Builds the installer and uninstaller packages into dist/.
# To sign them, set SIGN_IDENTITY to a "Developer ID Installer" identity:
#   SIGN_IDENTITY="Developer ID Installer: Your Name (TEAMID)" ./build.sh
set -e
cd "${0:A:h}"

VERSION="1.0.0"
ID="io.github.ctrlshifti-ai.localsend-finder-share"
BUILD="build"
DIST="dist"

rm -rf "$BUILD"
mkdir -p "$BUILD" "$DIST"

# Payload: everything in src/ goes to one shared folder. The postinstall
# script then sets it up for the logged-in user.
FILES="$BUILD/root/Library/Application Support/LocalSend Finder Share"
mkdir -p "$FILES"
cp -R src/ "$FILES/"
chmod +x "$FILES"/*.sh packaging/*/scripts/postinstall

pkgbuild --root "$BUILD/root" --install-location / \
  --scripts packaging/install/scripts \
  --identifier "$ID" --version "$VERSION" \
  "$BUILD/install-component.pkg"

# The uninstaller has no files, only a script that removes things.
pkgbuild --nopayload \
  --scripts packaging/uninstall/scripts \
  --identifier "$ID.uninstall" --version "$VERSION" \
  "$BUILD/uninstall-component.pkg"

# Wrap a component package in the installer window (welcome page, license).
# $1 = output name, $2 = folder in packaging/
build_product() {
  resources="$BUILD/resources-$2"
  mkdir -p "$resources"
  cp "packaging/$2/welcome.html" "$resources/"
  cp LICENSE "$resources/LICENSE.txt"
  sed "s/__VERSION__/$VERSION/" "packaging/$2/distribution.xml" > "$BUILD/$2-distribution.xml"

  sign=()
  if [[ -n $SIGN_IDENTITY ]]; then
    sign=(--sign "$SIGN_IDENTITY")
  fi

  productbuild --distribution "$BUILD/$2-distribution.xml" \
    --resources "$resources" --package-path "$BUILD" \
    $sign "$DIST/$1.pkg"
}

build_product "Install LocalSend Finder Share" install
build_product "Uninstall LocalSend Finder Share" uninstall

echo "Built:"
ls -1 "$DIST"
