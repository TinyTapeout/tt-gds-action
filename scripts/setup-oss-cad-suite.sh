#!/bin/bash
# Install a pinned OSS CAD Suite release: a plain download from the release page,
# checked against a known hash.
# Usage: setup-oss-cad-suite.sh [--python-override]
set -euo pipefail

OSS_CAD_SUITE_DATE="2026-11-29"
OSS_CAD_SUITE_SHA256="249d7688989f86a7bf19d16da637318c1014ff085381fd32720e7e278550b999"

archive="oss-cad-suite-linux-x64-${OSS_CAD_SUITE_DATE//-/}.tgz"
url="https://github.com/YosysHQ/oss-cad-suite-build/releases/download/$OSS_CAD_SUITE_DATE/$archive"
dest="$RUNNER_TEMP/oss-cad-suite"

curl -fsSL --retry 5 --retry-all-errors -o "$RUNNER_TEMP/$archive" "$url"
echo "$OSS_CAD_SUITE_SHA256  $RUNNER_TEMP/$archive" | sha256sum -c -
mkdir -p "$dest"
tar -xzf "$RUNNER_TEMP/$archive" -C "$dest" --strip-components=1
rm "$RUNNER_TEMP/$archive"

echo "$dest/bin" >> "$GITHUB_PATH"
if [ "${1:-}" = "--python-override" ]; then
  echo "$dest/py3bin" >> "$GITHUB_PATH"
fi
