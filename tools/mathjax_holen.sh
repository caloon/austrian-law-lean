#!/bin/bash
# Holt MathJax für die API-Dokumentation (doc-gen4 lädt es sonst bei jedem Besuch von einem fremden CDN; die Webseite
# verspricht im Impressum, das nicht zu tun). Feste Version, Prüfsumme der npm-Registry.
#
#   tools/mathjax_holen.sh ZIEL     # danach: site/build.py … --api-docs DOC --mathjax ZIEL
set -euo pipefail
VERSION=3.2.2
SHA512="Bt+SSVU8eBG27zChVewOicYs7Xsdt40qm4+UpHyX7k0/O9NliPc+x77k1/FEsPsjKPZGJvtRZM1vO+geW0OhGw=="
ziel="$1"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL --retry 3 "https://registry.npmjs.org/mathjax/-/mathjax-$VERSION.tgz" -o "$tmp/mathjax.tgz"
[[ "$(openssl dgst -sha512 -binary "$tmp/mathjax.tgz" | base64 -w0)" == "$SHA512" ]] || { echo "FEHLER: Prüfsumme von mathjax-$VERSION.tgz falsch" >&2; exit 1; }
tar xzf "$tmp/mathjax.tgz" -C "$tmp"
mkdir -p "$ziel/output/chtml/fonts" "$ziel/input/tex"
cp "$tmp/package/LICENSE" "$tmp/package/es5/tex-mml-chtml.js" "$ziel/"
cp -r "$tmp/package/es5/output/chtml/fonts/woff-v2" "$ziel/output/chtml/fonts/"
cp -r "$tmp/package/es5/input/tex/extensions" "$ziel/input/tex/"
