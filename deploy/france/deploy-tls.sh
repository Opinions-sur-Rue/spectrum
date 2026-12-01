#!/usr/bin/env bash
# Certbot hook, deliberately scoped so unrelated certificates/sites are ignored.
set -euo pipefail
source_dir=/etc/letsencrypt/live/spectrum.utile.space
[[ "${RENEWED_LINEAGE:-}" == "$source_dir" ]] || exit 0
target=/etc/nginx/spectrum-tls
umask 077
openssl x509 -in "$source_dir/fullchain.pem" -checkend 86400 -noout >/dev/null
cert_key=$(openssl x509 -in "$source_dir/fullchain.pem" -pubkey -noout | openssl pkey -pubin -outform DER | sha256sum)
private_key=$(openssl pkey -in "$source_dir/privkey.pem" -pubout -outform DER | sha256sum)
[[ "$cert_key" == "$private_key" ]] || { echo 'Certificate/private key mismatch.' >&2; exit 1; }
openssl x509 -in "$source_dir/fullchain.pem" -checkhost spectrum.utile.space -noout >/dev/null
openssl x509 -in "$source_dir/fullchain.pem" -checkhost api.spectrum.utile.space -noout >/dev/null

work=$(mktemp -d "$target/.renew.XXXXXXXX")
trap 'rm -f "$work/fullchain.pem" "$work/privkey.pem"; rmdir "$work"' EXIT
install -m 600 "$source_dir/fullchain.pem" "$work/fullchain.pem"
install -m 600 "$source_dir/privkey.pem" "$work/privkey.pem"
# Keep directory mount stable for LiveKit. Each rename is atomic; daemons only
# reload after both files have been replaced.
mv "$work/privkey.pem" "$target/privkey.pem"
mv "$work/fullchain.pem" "$target/fullchain.pem"
nginx -t
systemctl reload nginx
if docker container inspect spectrum-livekit-1 --format '{{.State.Running}}' 2>/dev/null | grep -qx true; then
  # LiveKit reads its TURN/TLS certificate at startup. This interrupts v2 audio;
  # the UI may need an explicit reconnect. Other containers are not restarted.
  docker compose --env-file /opt/spectrum/beta.env -f /opt/spectrum/compose.yaml \
    --profile voice-v2 restart livekit
fi
echo 'Spectrum TLS installed; Nginx reloaded and active LiveKit restarted.'
