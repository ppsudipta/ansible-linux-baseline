#!/usr/bin/env bash
set -euo pipefail

echo "=== Hostname & Uptime ==="
hostname
uptime

echo "=== CPU & Memory ==="
free -h

echo "=== Disk Usage ==="
df -h -x tmpfs -x devtmpfs

echo "=== Listening Sockets ==="
ss -tulnp 2>/dev/null || netstat -tulnp 2>/dev/null || true
