FROM nginx:alpine

RUN apk add --no-cache openssl
COPY nginx.conf /etc/nginx/conf.d/default.conf
# Entrypoint nginx выполнит скрипт перед запуском сервера.
COPY --chmod=755 40-localhost-tls.sh /docker-entrypoint.d/40-localhost-tls.sh
