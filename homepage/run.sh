#!/bin/sh
set -e

# 确保持久化配置目录存在
mkdir -p /config/homepage

# 关键环境变量：
# 1. 指定配置目录为 HA 的 /config/homepage
# 2. 允许所有 Host 访问（解决 Homepage v0.9+ 严格校验 Host 导致白屏/报错的问题）
export HOMEPAGE_CONFIG_DIR="/config/homepage"
export HOMEPAGE_ALLOWED_HOSTS="*"
export PORT=3000
export HOSTNAME="0.0.0.0"

echo "Starting Homepage on port 3000..."
node /app/server.js &

echo "Starting Nginx Ingress proxy on port 8099..."
exec nginx -g "daemon off;"
