#!/usr/bin/env bash
# Подкладывает assets/res из src/ в src/apk_full, чтобы apktool мог собрать APK.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p src/apk_full
rm -rf src/apk_full/assets src/apk_full/res
cp -r src/assets src/apk_full/assets
cp -r src/res src/apk_full/res
echo "OK: src/apk_full/assets и src/apk_full/res готовы"
