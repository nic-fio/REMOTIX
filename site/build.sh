#!/bin/sh
# Builds the website into the directory given as argument (default: _site).
# The pages are in site/; the manuals are taken from each distribution directory, so there is one copy only.
set -eu
cd "$(dirname "$0")/.."
out=${1:-_site}
mkdir -p "$out/docs"
cp site/*.html "$out/"
cp site/docs/*.html "$out/docs/"
copy() { # directory, name of the distribution in the file, name on the website
	cp "$1/manuals/Technical Manual — $2.html" "$out/docs/technical-manual-$3.html"
	cp "$1/manuals/User Manual — $2.html" "$out/docs/user-manual-$3.html"
}
copy debian13 "Debian 13" debian13
copy ubuntu26.04 "Ubuntu 26.04" ubuntu2604
copy fedora45 "Fedora 45" fedora45
