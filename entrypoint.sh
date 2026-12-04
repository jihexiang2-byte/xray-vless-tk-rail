#!/bin/sh
# Build the Xray server config from environment at container start.
set -e
: "${UUID:?UUID env var is required}"
WS_PATH="${WS_PATH:-/tk-rail}"
PORT="${PORT:-8080}"

mkdir -p /etc/xray
cat > /etc/xray/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": ${PORT},
      "protocol": "vless",
      "settings": {
        "clients": [{ "id": "${UUID}" }],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "${WS_PATH}" }
      }
    }
  ],
  "outbounds": [{ "protocol": "freedom", "tag": "direct" }]
}
EOF

exec /usr/local/bin/xray run -c /etc/xray/config.json
