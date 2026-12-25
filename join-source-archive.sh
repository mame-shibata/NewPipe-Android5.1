#!/bin/sh
set -eu
out='NewPipe-Android5-source.zip'
cat source-android5.zip.part00 source-android5.zip.part01 source-android5.zip.part02 source-android5.zip.part03 source-android5.zip.part04 source-android5.zip.part05 > "$out"
sha256sum -c "$out.sha256"
mkdir -p source-android5
unzip -q "$out" -d source-android5
printf '展開完了: %s/source-android5\n' "$PWD"
