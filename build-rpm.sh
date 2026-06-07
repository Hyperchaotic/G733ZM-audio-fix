#!/usr/bin/env bash
set -euo pipefail

PKG=g733zm-audio-fix

if ! command -v rpmbuild >/dev/null; then
    echo "rpmbuild not found"
    exit 1
fi

TOPDIR="$(pwd)/rpmbuild"

rm -rf "$TOPDIR"

mkdir -p \
    "$TOPDIR/BUILD" \
    "$TOPDIR/BUILDROOT" \
    "$TOPDIR/RPMS" \
    "$TOPDIR/SOURCES" \
    "$TOPDIR/SPECS" \
    "$TOPDIR/SRPMS"

cp hda-jack-retask.fw "$TOPDIR/SOURCES/"
cp hda-jack-retask.conf "$TOPDIR/SOURCES/"
cp ${PKG}.spec "$TOPDIR/SPECS/"

rpmbuild \
    --define "_topdir $TOPDIR" \
    -bb "$TOPDIR/SPECS/${PKG}.spec"

echo
echo "RPM created:"
find "$TOPDIR/RPMS" -name '*.rpm'
