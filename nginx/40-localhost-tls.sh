#!/bin/sh
set -eu

tls_dir=/etc/nginx/tls
certificate="$tls_dir/localhost.crt"
key="$tls_dir/localhost.key"

if [ -s "$key" ] && openssl x509 -checkend 0 -noout -in "$certificate"; then
    exit 0
fi

umask 077
mkdir -p "$tls_dir"
openssl req -x509 -newkey rsa:2048 -noenc -days 365 -sha256 \
    -subj '/CN=localhost' -addext 'subjectAltName=DNS:localhost,IP:127.0.0.1' \
    -keyout "$key" -out "$certificate"
