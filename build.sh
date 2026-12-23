#!/bin/sh
# Build the basalt-icon-theme Debian package.
set -e
cd "$(dirname "$0")"
dpkg-buildpackage -us -uc -b
mkdir -p debs
mv ../basalt-icon-theme_*.deb debs/
rm -f ../basalt-icon-theme_*.buildinfo ../basalt-icon-theme_*.changes
echo "Package built in debs/"
