#!/usr/bin/with-contenv bash
set -euo pipefail

mkdir -p /run/nginx

if [ ! -d /services/api ]; then
  echo "[WARN] /services/api not found. Create and configure your .NET API service in addon/services/api."
fi

if [ ! -d /services/ui ]; then
  echo "[WARN] /services/ui not found. Create and configure your React UI service in addon/services/ui."
fi

exec nginx -g 'daemon off;'
