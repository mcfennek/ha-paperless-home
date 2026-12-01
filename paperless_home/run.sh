#!/bin/sh
# Paperless Home: liefert die Oberfläche aus und leitet /api/ an Paperless-ngx weiter.
set -e
UP=$(jq -r '.paperless_url // empty' /data/options.json 2>/dev/null || true)
[ -n "$UP" ] || UP="http://ca5234a0-paperless-ngx:80"
UP=${UP%/}
RES=$(awk '/^nameserver/{print $2; exit}' /etc/resolv.conf)
[ -n "$RES" ] || RES=127.0.0.11

site() {
cat <<CONF
    client_max_body_size 200m;
    root /usr/share/nginx/html;
    location = / { try_files /index.html =404; add_header Cache-Control "no-cache"; }
    location / { try_files \$uri =404; }
    location /api/ {
        set \$pl_up $UP;
        proxy_pass \$pl_up;
        proxy_set_header Host \$proxy_host;
        proxy_set_header Authorization \$pl_auth;
        proxy_set_header X-Paperless-Auth "";
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_request_buffering off;
        proxy_read_timeout 300s;
        proxy_send_timeout 300s;
    }
CONF
}

{
echo "resolver $RES valid=30s ipv6=off;"
echo 'map $http_authorization $pl_auth { "" $http_x_paperless_auth; default $http_authorization; }'
echo "server {"
echo "    listen 8099;"
echo "    allow 172.30.32.2;"
echo "    deny all;"
site
echo "}"
echo "server {"
echo "    listen 80;"
site
echo "}"
} > /etc/nginx/conf.d/paperless-home.conf

echo "[Paperless Home] Paperless-ngx unter $UP"
nginx -t
exec nginx -g 'daemon off;'
