#!/usr/bin/env bash
# Enroll only after public DNS and HTTP challenges reach this host. Existing
# Certbot renewal scheduling takes over once the lineage has been created.
set -euo pipefail
lineage=/etc/letsencrypt/live/spectrum.utile.space
if [[ -f /etc/letsencrypt/renewal/spectrum.utile.space.conf ]]; then
  echo 'Spectrum certificate already enrolled; existing Certbot timer handles renewal.'
  exit 0
fi

if ! python3 - <<'PY'
import socket
import subprocess
import sys
expected = {'46.202.168.34'}
for host in ('spectrum.utile.space', 'api.spectrum.utile.space'):
    try:
        addresses = {item[4][0] for item in socket.getaddrinfo(host, 80, type=socket.SOCK_STREAM)}
    except OSError:
        sys.exit(1)
    if addresses != expected:
        sys.exit(1)
    # Ignore local hosts overrides: ACME uses public DNS, not this host's file.
    for resolver in ('1.1.1.1', '8.8.8.8'):
        try:
            public = set()
            for record in ('A', 'AAAA'):
                result = subprocess.run(
                    ['dig', '@' + resolver, '+short', '+time=3', '+tries=1', host, record],
                    capture_output=True, text=True, timeout=5, check=True,
                )
                public.update(result.stdout.split())
            if public != expected:
                sys.exit(1)
        except (OSError, subprocess.SubprocessError):
            sys.exit(1)
PY
then
  echo 'Pending DNS cutover; no ACME request made.'
  exit 0
fi

webroot=/var/www/spectrum-acme
install -d -m 755 "$webroot/.well-known/acme-challenge"
challenge=$(mktemp "$webroot/.well-known/acme-challenge/spectrum-check.XXXXXXXX")
trap 'rm -f "$challenge"' EXIT
nonce=$(openssl rand -hex 24)
printf '%s' "$nonce" > "$challenge"
chmod 644 "$challenge"
for domain in spectrum.utile.space api.spectrum.utile.space; do
  reply=$(curl --noproxy '*' --fail --silent --show-error --connect-timeout 5 --max-time 10 \
    "http://$domain/.well-known/acme-challenge/$(basename "$challenge")")
  [[ "$reply" == "$nonce" ]] || { echo 'HTTP challenge does not reach this webroot.' >&2; exit 1; }
done

# Reuse the account already registered on france; do not create or export one.
mapfile -t accounts < <(find /etc/letsencrypt/accounts/acme-v02.api.letsencrypt.org/directory \
  -mindepth 1 -maxdepth 1 -type d)
[[ ${#accounts[@]} == 1 ]] || { echo 'Select an existing production ACME account manually.' >&2; exit 1; }
certbot certonly --non-interactive --webroot --webroot-path "$webroot" \
  --account "$(basename "${accounts[0]}")" --cert-name spectrum.utile.space \
  -d spectrum.utile.space -d api.spectrum.utile.space
test -s "$lineage/fullchain.pem"
echo 'Spectrum certificate enrolled. Verify a renewal dry-run after DNS convergence.'
