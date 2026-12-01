#!/usr/bin/env bash
# Scoped Certbot hook: no key material may be printed or copied into Git.
set -euo pipefail
source_dir=/etc/letsencrypt/live/turn.spectrum.utile.space
[[ "${RENEWED_LINEAGE:-}" == "$source_dir" ]] || exit 0
target=/etc/nginx/spectrum-turn-tls
umask 077
install -d -m 700 "$target"
openssl x509 -in "$source_dir/fullchain.pem" -checkend 86400 -noout >/dev/null
openssl x509 -in "$source_dir/fullchain.pem" -checkhost turn.spectrum.utile.space -noout >/dev/null
cert_key=$(openssl x509 -in "$source_dir/fullchain.pem" -pubkey -noout | openssl pkey -pubin -outform DER | sha256sum)
private_key=$(openssl pkey -in "$source_dir/privkey.pem" -pubout -outform DER | sha256sum)
[[ "$cert_key" == "$private_key" ]] || { echo 'TURN certificate/private key mismatch.' >&2; exit 1; }
work=$(mktemp -d "$target/.renew.XXXXXXXX")
trap 'rm -f "$work/fullchain.pem" "$work/privkey.pem"; rmdir "$work"' EXIT
install -m 600 "$source_dir/fullchain.pem" "$work/fullchain.pem"
install -m 600 "$source_dir/privkey.pem" "$work/privkey.pem"
mv "$work/privkey.pem" "$target/privkey.pem"
mv "$work/fullchain.pem" "$target/fullchain.pem"
if docker container inspect spectrum-livekit-1 --format '{{.State.Running}}' 2>/dev/null | grep -qx true; then
  docker compose --env-file /opt/spectrum/beta.env -f /opt/spectrum/compose.yaml \
    --profile voice-v2 restart livekit
fi
echo 'TURN TLS installed; active LiveKit restarted to load certificate.'
