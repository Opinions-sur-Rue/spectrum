# Manual migration to `ssh france`

Preparation only. No deployment workflow, remote installation or DNS change is
performed by these files. CI validates and publishes images; an operator deploys
them manually after explicit approval.

> **Current state (2026-11-24).** Migration is complete and the old host no longer
> exists. Production runs v2 beta.40; current digests, rollback paths and evidence
> live in [docs/RESUME_V2_PARITY.md](../../docs/RESUME_V2_PARITY.md), and the host
> keeps its own `beta.env`. The committed `beta.env` and `v1.env` are historical
> baselines (beta.6 and the imported v1). Certbot renewal is active and a scoped
> dry run passed on 2026-11-24. Sections below are a chronological log: their
> “not yet”/“untested” statements describe the state at the time they were written.

Target: Ubuntu 24.04 at `46.202.168.34`, existing host Nginx and Docker Compose.
Keep other sites and containers untouched. Use `/opt/spectrum` as an independent
Compose project, not the old `utile-compose` deployment workflow.

## Secrets

- Commit templates only. `runtime.env`, `turnserver.conf`, `livekit.yaml` and PEM
  files are ignored here. Keep real secrets on the server, owned by root with
  mode `0600`; use `umask 077` when creating them.
- Never paste credentials into chat, command arguments, shell history, logs or
  Git. Transfer legacy configuration and TLS keys privately, without printing.
- Prefer `docker compose config --quiet`: plain `config` prints runtime secrets.
- Use a read-only GHCR credential with `docker login --password-stdin` if needed.
  Do not commit Docker auth files. Do not copy unrelated Utile application secrets.
- Existing v1 clients embed legacy TURN credentials. Preserve compatibility only
  during migration; they are public, not suitable secrets for v2. Rotate by
  updating the client and relay together in separate work. Deny private-network
  TURN destinations and verify restrictions before exposing the new relay.

## Images and routing

`v1.env` pins the image digests observed on the old production server. Verify
they match the **running containers' image IDs**, not merely the local `latest`
tag, and that the registry still serves them before deployment.

If GHCR refuses anonymous pulls, do not invent or expose credentials. For the
v1 baseline only, stream `docker image save` from the old host to `docker image
load` on the new host. Compare imported image IDs against the running source
containers before tagging them locally. Record those IDs in private
`v1-imported.env`, use explicit local import tags, and start with `--pull never`.
These import tags are not registry references and must never replace the public
release manifest. Normal future upgrades still require authorized GHCR access.

### Baseline installed on 2026-11-10

The three v1 images were streamed from the old server and their image IDs
verified on `france`. Frontend/backend/PeerJS are running under project
`spectrum`, bound only to `127.0.0.1:2001`, `:3001` and `:9000`. All three HTTP
probes returned 200; frontend HTML and startup logs were checked. This is not an
end-to-end room/audio acceptance test.

The host-local `v1-imported.env` and `compose.imported.yaml` select verified
import tags without altering registry-pinned release references. Use both files
for subsequent baseline operations:

```sh
cd /opt/spectrum
docker compose --env-file v1-imported.env -f compose.yaml -f compose.imported.yaml ps
```

Subsequent approved staging work installed a dedicated Spectrum Nginx site and
copied the existing valid certificate/key directly between servers to the
root-only `/etc/nginx/spectrum-tls/` directory. No key material passed through
Git or chat. Renewal is not yet configured on the new host; the imported
certificate expires 2026-12-14. Complete renewal setup before cutover.

TURN is now running from the verified imported image using host networking,
3478 TCP/UDP and relay range 49160–49260. Legacy credentials were transferred
privately into root-only configuration. Quotas and private-target deny rules
were added. An external UDP probe verified STUN, unauthenticated rejection,
authenticated allocation at the correct public IP/range, and rejection of
loopback, RFC1918 and metadata destinations. Probe allocation was released.
Browser forced-relay audio across two networks and TURN-over-TCP remain untested.

After the operator authenticated Docker on the destination, pulling both beta.6
digests succeeded. The frontend/backend pair was replaced manually, without
recreating PeerJS or TURN. Previous image IDs/references were recorded in a
root-only `baseline-before-beta-<timestamp>.txt` on the host; imported v1 images
remain available for rollback. Both transcription and v2 voice are disabled.

Post-promotion checks: valid TLS with explicit destination overrides, HTTP 200
and HTML for `/`, `/v2`, `/v2?room=OSR-SMOKE`, plus backend docs. A headless
Chromium check resolving both Spectrum hostnames to france created a v2 room
and joined it from a separate context as spectator via WebSocket, without
uncaught page errors. Role assertions use `data-role`, not translated labels.
These are smoke checks, not full real-device acceptance.

### v2 audio activated on the staging host

LiveKit v1.13.11 was pulled and pinned to
`sha256:25cd902de7cacbd5f1f779f6a6ac1eae20ba8f56b0935934ce6b0ab80d1e3d20`.
Fresh API credentials were generated on the server into root-only runtime/config
files; none were printed, transferred to Git or reused from v1. The host's
`beta.env` now enables voice; the repository's default remains disabled for a
fresh installation. Backend recreation cleared staging rooms; v1 PeerJS/TURN
and other host workloads were not recreated. Transcription remains disabled.

- Public signalling: `wss://spectrum.utile.space/livekit`, via a dedicated Nginx
  RTC-only proxy; administrative Twirp endpoints are not exposed by that proxy.
- Internal backend endpoint: `http://livekit:7880` on the Compose network.
- Media: 7881/TCP and 7882/UDP. Embedded v2 TURN: 3479/UDP, 5349/TLS, relay range
  50000–50100/UDP. It uses ephemeral credentials and the existing TLS certificate.
- External Chromium smoke passed: two contexts joined audio without requesting
  capture, spectator could not publish, synthetic microphone was enabled only
  after consent, remote audio played, and mute stopped capture.
- Forced UDP-relay smoke passed with `iceTransportPolicy=relay` and selected
  candidate stats showing `relayProtocol=udp` (peer-reflexive candidate). The
  test explicitly directed TURN to the destination IP before public DNS cutover.
- TLS certificate verification from outside passed. An authenticated TURN/TLS
  allocation probe on the server, using ephemeral browser-delivered credentials
  over SSH stdin, verified the public relay endpoint, anonymous rejection and
  rejection of private/loopback/metadata destinations. Allocation was released.
- Forced browser TURN/TLS end-to-end is **not validated**: that attempt failed;
  public DNS still selects the old host, and local browser hostname overrides
  are not a guarantee of TURN resolver behaviour. Some external navigation/TLS
  probes also timed out. Do not claim all restrictive-network paths passed.
- LiveKit warns the host UDP receive buffer is below its production recommendation
  (425984 vs 5000000). No global kernel settings were changed on this shared host.

Remaining acceptance: real microphones on two networks, Safari/iOS, forced
browser TURN/TLS on the actual destination, renewal setup and buffer tuning.
Current TURN/TLS uses 5349, not 443: networks allowing only TCP/443 may still
block it. A dedicated TURN hostname/IP or reviewed L4 multiplexing is separate
work if that fallback is required.

DNS still points at the old server. No CI dispatch, credential disclosure or
Git commit/push occurred.

`beta.env` pins beta.6 images. Both publish jobs succeeded and cross-checked
registry digests. The aggregate manifest job failed because of missing checkout;
this is not a claim of a completely green beta.6 workflow.

First validate v1 unchanged. Then promote the beta pair: it contains the legacy
UI at `/` and v2 at `/v2`, sharing the backend. This is not two independent v1/v2
API stacks. Do not mix frontend/backend generations during promotion.

Nginx template preserves `/peerjs` and API WebSocket upgrades. API/frontend bind
only to loopback. The old host's coarse global rate limit is not reproduced;
review per-route limits before cutover without blocking realtime reconnects.

## Preparation and validation (no service changes)

1. Review Compose, Nginx and relay templates locally. Production relay policy,
   resource limits and voice testing remain release prerequisites.
2. After approval, install files under `/opt/spectrum`, create real runtime
   files privately, and validate with:

   ```sh
   docker compose --env-file v1.env config --quiet
   docker compose --env-file beta.env config --quiet
   ```

   Use `-f compose.yaml` if invoking outside that directory. Never run
   `docker compose down` in another project's directory.
3. Provision certificates covering both `spectrum.utile.space` and
   `api.spectrum.utile.space` before enabling the TLS site. Prefer DNS-01 for
   pre-cutover issuance, or securely transfer the existing certificate and key.
   Do not overwrite the new host's existing certificate directories. Configure
   and test renewal on the destination; copying a certificate alone is not enough.
4. Install a **new** Nginx site, run `nginx -t`, and reload only after approval.
   Do not replace the host's main config or other sites.

## Approved manual startup and tests

After separate approval, pull pinned images, start the v1 pair plus PeerJS/TURN,
and test using local hosts overrides or `curl --resolve` without changing DNS:

```sh
curl --fail --resolve spectrum.utile.space:443:46.202.168.34 https://spectrum.utile.space/
curl --fail --resolve api.spectrum.utile.space:443:46.202.168.34 https://api.spectrum.utile.space/docs/index.html
```

Do not use `--insecure`: valid TLS is part of acceptance. Test room creation,
join, WebSocket reconnect, and v1 audio across two networks including forced
TURN relay. A curl override affects only curl, not the browser/API/voice traffic.

Record both running image IDs and registry digests before every replacement.
Keep old images and configuration; do not prune. Then, after approval, switch
both services to `beta.env`, and test `/`, `/v2` and direct room URLs. Backend
replacement loses ephemeral rooms; neither image rollback nor DNS rollback can
recover them.

## v2 voice configuration for a fresh installation

Text-only is the safe template default. Before enabling `voice-v2` elsewhere:

- Resolve the reviewed LiveKit version to a verified registry digest and replace
  `LIVEKIT_IMAGE` (currently deliberately unusable).
- Generate fresh key/secret on the host; populate runtime and LiveKit files.
- The included Nginx proxy supports the `/livekit/rtc` signalling endpoints and
  sends them to backend `/spectrum/voice/rtc*` admission gateway, not directly to
  LiveKit. It denies other `/livekit/` paths and disables signalling access logs
  because SDK query strings carry bearer tokens. Set
  `LIVEKIT_PUBLIC_URL=wss://spectrum.utile.space/livekit` and
  `LIVEKIT_INTERNAL_URL=http://livekit:7880` on the private Compose network.
  Never use host loopback as the backend container's internal endpoint.
  Ship this routing change with the new backend: targeted demotion/kick relies
  on the gateway rejecting stale signed admission epochs. Keep native `7880`
  loopback/private and administrative Twirp endpoints unreachable publicly.
- Review LiveKit media bind behaviour with the chosen version: signalling must
  stay private while media advertises the public IP. Template is not yet tested.
- Embedded TURN supplies temporary authenticated relay credentials for v2;
  existing v1 coturn is separate. Test UDP, TCP and
  restrictive networks. Open only the required media/relay ports in both host
  and provider firewalls.
- Set `SPECTRUM_VOICE_ENABLED=true` only after these checks. Transcription remains
  forced off in Compose regardless of runtime.env.

## DNS cutover and rollback

### TURN/TLS on public 443 corrected on 2026-11-10

The operator added DNS-only `turn.spectrum.utile.space` pointing to france.
A dedicated webroot certificate was issued (expires 2027-02-08) and its scoped
renewal dry-run passed. `deploy-turn-tls.sh` is installed as the scoped Certbot
deployment hook; it updates root-only `/etc/nginx/spectrum-turn-tls` files and
restarts LiveKit to load the certificate. The dry-run did not run that hook.

The shared host now uses the Nginx stream module (`libnginx-mod-stream`):

- Main-context `/etc/nginx/stream-spectrum.conf` uses TLS SNI on public 443.
  `turn.spectrum.utile.space` passes encrypted TURN traffic to loopback 5349;
  every other name passes encrypted HTTPS to loopback 8443.
- Existing HTTP TLS virtual hosts were moved to `127.0.0.1:8443 ssl
  proxy_protocol`. HTTP real-IP handling trusts only loopback stream traffic.
  Port 80 and application upstreams remain unchanged. Do not add a new public
  HTTP `listen 443 ssl` site: it would conflict with the stream listener.
- LiveKit uses the new TURN domain/certificate and PROXY protocol, trusting only
  its Docker ingress gateway `172.22.0.1/32`. Revalidate if the Docker subnet
  changes. Its 5349 published port binds only to loopback; public access uses 443.
- Both upstream branches receive a PROXY header, preserving client addresses;
  LiveKit needs the true address for correct browser TURN candidate validation.

Backups: `/opt/spectrum/turn443-backup-path` names the root-only backup folder,
including original Nginx configurations, LiveKit config and Compose. The
`sni-original-files` subtree records the exact modified configuration files.
Rollback must restore the original HTTP listeners and remove the main stream
include together, validate Nginx, and restore LiveKit/Compose before recreation;
never restore only one branch of the shared 443 configuration.

Validation: `nginx -t`; all existing hostnames returned the same response status
as the pre-change baseline. Mattermost's certificate was already expired before
this change; that unrelated issue was not altered. Public v1 PeerJS WebSocket
received OPEN, and `/`, `/v2`, API docs returned 200.

Forced browser TURN/TLS on the advertised `turn.spectrum.utile.space:443` passed
without any port rewrite: two clients joined, capture required consent,
spectator remained listen-only, synthetic audio played, and mute stopped capture.
Selected ICE policy was relay with `relayProtocol=tls`. Forced UDP relay also
passed after the domain change. A subsequent direct-mode smoke timed out while
the spectator was still connecting to the application WebSocket, before audio;
intermittent external navigation/signalling timeouts remain observed and are not
evidence that the now-passing TLS relay failed. Real-device acceptance remains.

### Public cutover observed on 2026-11-10

The operator updated both A records; authoritative Cloudflare answers now show
`46.202.168.34` with no AAAA answers. Public HTTPS probes without explicit
destination overrides returned 200 for `/`, `/v2` and API docs, with remote IP
`46.202.168.34`. The enrollment service issued the new certificate (expires
2027-02-08), and external TURN/TLS certificate verification on 5349 passed.
The scoped `certbot renew --cert-name spectrum.utile.space --dry-run` completed
successfully for both names. The deployment hook was exercised by real initial
issuance (Nginx certificate updated, LiveKit restarted); the dry-run did not
re-run deployment hooks. Old host remains available for rollback.

A forced browser TURN/TLS audio test still failed after cutover. Do not attribute
that failure solely to pre-cutover DNS or claim restrictive-network acceptance.
Direct/UDP-relay success does not establish that TURN/TLS audio works.

Root cause subsequently confirmed: LiveKit v1.13.11 constructs embedded TURN
TLS URLs as `turns:<domain>:443?transport=tcp` in
`pkg/service/roommanager.go`, regardless of its configured listener `tls_port`.
The server listens on 5349, whereas 443 serves HTTP via the shared host Nginx.
Browser ICE diagnostics show error 701 against the advertised 443 URL.
A test-only rewrite of that advertised port to 5349 passed forced-relay audio
with `iceTransportPolicy=relay` and `relayProtocol=tls`, including explicit
microphone consent, spectator listening, playback and muting. No production
URLs/configuration were changed by this diagnostic.

Production fallback therefore remains broken on the advertised endpoint.
Recommended follow-up: dedicated TURN hostname and SNI/L4 routing on TCP/443
to the existing TLS TURN listener, with a certificate covering that hostname.
This affects the shared host's 443 routing and requires explicit review and
approval, regression checks for all existing sites, and rollback preparation.
Simply rewriting to 5349 in application code would not serve 443-only networks.

### Certificate enrollment and renewal prepared on 2026-11-10

The root-only imported certificate remains active until the new lineage is
issued. `spectrum-tls-enroll.timer` checks hourly whether **both** Spectrum
names resolve exclusively to france, including checks via public resolvers
1.1.1.1 and 8.8.8.8 rather than trusting local hosts overrides. It then verifies
HTTP challenge content on both names before requesting a certificate using
the existing production Certbot account and dedicated webroot. Before cutover,
it exits successfully with `Pending DNS cutover; no ACME request made.`

Installed files:

- `/usr/local/sbin/spectrum-enroll-tls` from `enroll-tls.sh`.
- `/etc/systemd/system/spectrum-tls-enroll.{service,timer}`.
- `/etc/letsencrypt/renewal-hooks/deploy/spectrum` from `deploy-tls.sh`.

Once enrolled, the already-enabled `snap.certbot.renew.timer` handles normal
renewals. The deployment hook ignores unrelated lineages, verifies the names
and matching key, then replaces files in `/etc/nginx/spectrum-tls`, validates
and reloads Nginx, and restarts **only LiveKit if running**. The stable directory
mount lets LiveKit read the new files. This interrupts v2 audio and can require
reconnection; it does not restart the Spectrum backend or erase text rooms.

Syntax and systemd validation passed; the pre-cutover no-op path was tested.
No certificate was requested, no TLS reload/restart performed by these scripts,
and no renewal dry-run succeeded yet. After public DNS convergence, explicitly
run enrollment and a scoped dry-run (without running deployment hooks):

```sh
systemctl start spectrum-tls-enroll.service
certbot renew --cert-name spectrum.utile.space --dry-run
```

Inspect the service journal and certificate expiry; do not assume a timer's
existence proves renewal works. Keep monitoring this until issuance and dry-run
are confirmed. The imported certificate expires 2026-12-14.

A root-only `/opt/spectrum/pre-dns-<timestamp>/` backup contains configuration,
TLS files and image IDs. It includes secrets: never export it to Git or CI.

Cloudflare currently serves both A records with 300-second TTL. Review AAAA and
proxy settings too. After acceptance and explicit approval, move **only** the
two Spectrum records from `167.99.134.56` to `46.202.168.34`; leave utile.space
and unrelated services unchanged. TURN endpoints must be DNS-only, not passed
through Cloudflare's HTTP proxy.

Keep the old Spectrum stack running through DNS convergence. Existing clients
may remain connected to the old host: allow a maintenance window and recreate
rooms rather than promising seamless session transfer. Rollback restores the
old DNS records or the previously recorded image pair on the new host.

The old `main` workflow currently auto-dispatches deployments until the local
change removing that job is merged. Do not merge/push main or dispatch the old
utile-compose workflows during migration. No new self-hosted runner is needed.
