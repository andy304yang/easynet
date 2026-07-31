#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")"

PORT=${1:-8080}
HTTPS_PORT=${2:-8081}

echo "================================"
echo "网易云音乐解锁服务器"
echo "================================"
echo "HTTP 端口: $PORT"
echo "HTTPS 端口: $HTTPS_PORT"

if ! command -v node >/dev/null 2>&1; then
	echo "❌ 未检测到 Node.js，请先安装 Node.js 18 或更高版本"
	exit 1
fi

if ! command -v corepack >/dev/null 2>&1; then
	echo "❌ 未检测到 Corepack，请先安装或启用 Corepack"
	exit 1
fi

if ! command -v openssl >/dev/null 2>&1; then
	echo "❌ 未检测到 OpenSSL，无法生成本机 HTTPS 证书"
	exit 1
fi

if [ ! -f ca.crt ] || [ ! -f server.crt ] || [ ! -f server.key ]; then
	echo "首次运行：正在生成仅供本机使用的 HTTPS 证书..."
	bash ./generate-cert.sh
fi

echo "检查依赖..."
corepack yarn install --immutable

echo "使用当前源码启动..."
exec env LOG_LEVEL="${LOG_LEVEL:-info}" \
	corepack yarn node src/app.js \
	-p "${PORT}:${HTTPS_PORT}" \
	-a "${LISTEN_ADDRESS:-127.0.0.1}"
