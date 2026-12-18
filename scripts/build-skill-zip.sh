#!/usr/bin/env bash
# Packs the landing-builder skill for claude.ai: dist/landing-builder.zip holds the folder
# landing-builder/ with SKILL.md inside it (the shape claude.ai's upload expects).
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist
rm -f dist/landing-builder.zip
(cd plugins/landing-builder/skills && zip -qr ../../../dist/landing-builder.zip landing-builder -x '*.DS_Store')
unzip -l dist/landing-builder.zip
