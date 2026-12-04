# Xray VLESS+WS node for Crane Cloud (Uganda, renu-01)
# Listens on 8080 (plain WS inside the container; TLS is terminated by
# Crane Cloud's ingress on 443). UUID comes from env var UUID.
FROM alpine:3.20

RUN apk add --no-cache ca-certificates curl unzip

ARG XRAY_VERSION=v26.11.9
RUN curl -fsSL -o /tmp/xray.zip \
      https://github.com/XTLS/Xray-core/releases/download/${XRAY_VERSION}/Xray-linux-64.zip \
 && unzip -o /tmp/xray.zip -d /usr/local/bin xray \
 && chmod +x /usr/local/bin/xray \
 && rm /tmp/xray.zip \
 && /usr/local/bin/xray version

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
