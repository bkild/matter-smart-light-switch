#!/usr/bin/env bash
set -e

idf_path="${IDF_PATH%/}"
esp_matter_path="${ESP_MATTER_PATH%/}"

git config --global --add safe.directory "$idf_path"
git config --global --add safe.directory "$idf_path/components/openthread/openthread"
git config --global --add safe.directory "$esp_matter_path"
git config --global --add safe.directory "$esp_matter_path/connectedhomeip/connectedhomeip"

cd "$IDF_PATH"
. ./export.sh
cd "$ESP_MATTER_PATH"
. ./export.sh

cd /project
exec "$@"
