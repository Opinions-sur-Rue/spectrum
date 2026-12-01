# Changelog

All notable changes to **Spectrum** are documented in this file.

## [v2.0.0-beta.41] - 2026-12-01

- Use distinct icons for raising and lowering a hand, and a broadcast icon for live platforms.
- Move New note into the canvas toolbar. Show reactions rising from the center of the canvas.
- Deployed at 15:39 UTC after CI `46675471750` and 100 seconds with zero activity. Public checks and the four desktop/mobile scenarios in French and English passed. LiveKit, PeerJS and TURN stayed up.

## [v2.0.0-beta.40] - 2026-11-24

Deployed at 14:53 UTC after the strict 100-second zero-activity gate, with no connection exception. LiveKit, PeerJS and TURN stayed up.

### Changed
- Use “Claim” consistently in the French and English interfaces, from room creation through editing, full-text reading and the activity journal.
- Call notes awaiting moderation “notes”, not claims.

### Validation
- Check, lint, build and all 429 unit tests pass. Fifteen focused browser cases pass across Chromium, Firefox and WebKit, including the full Claim flow in French and English.
- Release CI `45416771368` passed and published the verified image pair.
- Public `/`, `/v2/` and API `/status` returned HTTP 200. The full Claim flow passed in French and English; both test rooms were closed.

## [v2.0.0-beta.39] - 2026-11-20

Deployed after complete CI 44755459589 with a digest-pinned image pair and the strict 100-second zero-activity gate, without a connection exception. LiveKit/PeerJS/TURN containers unchanged.

### Changed
- Clarify chat read/write audiences, private-note persistence and shared ephemeral data; keep audience information accessible on short mobile viewports without hiding the message input.
- Add confirmed application model-cache clearing, covering public speech assets and only Spectrum Whisper Base entries in the Transformers cache. Preserve private notes, identity, preferences and unrelated caches; block deletion during local preparation/transcription.
- Extend secondary field/focus/dialog styles and prevent tall popovers from covering their triggers. Keep native select text metrics.
- Localize technical recovery messages in French/English without displaying raw server/SDK exceptions or internal URLs.
- Offer explicit opinion selection from real SVG interior points, without optimistic voting. Reduce crowded label overlaps without moving pellets; add people search and distinguish duplicate nicknames in moderation.

### Validation
- Local check/lint/build, 429 unit tests, 234 UI cases across three engines, 12 post-cache-completion focused cases, 22 voice cases and Go spectrum tests pass. Local CPU transcription and six axe samples pass.
- Public acceptance passes: HTTP routes, 11 general UI steps/22 captures, targeted privacy/cache/opinion/people/audience checks, local and remote spectra, CPU captions and 12 clean axe samples. Screenshots reviewed.
- Real phones/WebViews, screen readers, real-group observation and prolonged representative ASR remain unverified; automated coverage is not a substitute.

## [v2.0.0-beta.38] - 2026-11-20

Deployed after complete CI 44698497466 with a digest-pinned image pair and the strict 100-second zero-activity gate, without a connection exception. LiveKit/PeerJS/TURN containers unchanged.

### Changed
- Reduce the radial spectrum from 32 to 12 visual frequency bands, preserving the complete FFT range with weighted RMS aggregation. Use each participant's pellet colour in three related translucent shades.
- Set the envelope to 85% of the original amplitude and remove inverse zoom compensation: spectrum, idle noise and fallback ring now scale with their pellet.
- Show real spectra on remote participants from audio tracks already received after joining audio. No listener capture, extra audio transmission, FFT persistence or remote unmuting. Clean up on mute, unsubscribe and disconnect without stopping voice tracks.
- Public acceptance passes: pellet colour, constant spectrum/pellet zoom ratio, local and remote frequency response, listener zero-capture, mute, reduced motion, HTTP routes, 11 UI steps, seven clean axe samples and CPU captions. Large-group/device performance and prolonged ASR remain deferred.

## [v2.0.0-beta.37] - 2026-11-20

Deployed after complete CI 44687159061 with the strict 100-second zero-activity gate, no connection exception and a digest-pinned image pair. Voice service containers unchanged.

### Changed
- Replace predefined sine lobes with a smooth radial curve through all 32 FFT band heights, split into three theme-coloured filled frequency sectors. Bass starts at twelve o'clock; frequencies increase clockwise. Individual peaks remain distinct.
- Add subtle continuous idle noise (at most 0.3 screen pixels) without replacing the real spectrum. Suspend animation in hidden tabs, stop it on unmount and disable it for reduced motion.
- Public acceptance passes: bass-sector response at 150 Hz, treble-sector response at 4000 Hz, idle movement, theme samples, single capture, mute, reduced motion, HTTP routes, 11 UI steps, seven clean axe samples and CPU captions.

## [v2.0.0-beta.36] - 2026-11-20

Deployed after complete CI 44680879694 with the strict 100-second zero-activity gate and no connection exception. Digest-pinned frontend/backend pair; LiveKit/PeerJS/TURN containers unchanged.

### Changed
- Replace radial microphone bars with three crossing filled sine waves driven by low/mid/high FFT energy. A low silent baseline remains visible while the microphone is open; existing FFT smoothing controls amplitude rather than a speaking-state visibility gate.
- Use translucent theme primary/accent/secondary radial gradients without outlines. Keep the existing single authorized capture, local-only analysis, cleanup and reduced-motion fallback.
- Public acceptance passes: HTTP routes, centering, spectral response, silent baseline and theme samples, single capture, mute, reduced motion, 11 general UI steps, seven clean axe samples and CPU captions. Real-device and prolonged ASR validation remain deferred.

## [v2.0.0-beta.35] - 2026-11-20

Deployed after complete CI 44674342368 with the strict 100-second zero-activity gate and no backend-connection exception. One accessibility fix only.

### Fixed
- Restore readable contrast for the "Microphone on" status label, which was green-on-white. The tint now derives from the readable theme text colour; the public active-microphone axe check passes. Earlier ≈21:1 figures were invalid because the calculation interpreted Oklab coordinates as RGB.

## [v2.0.0-beta.34] - 2026-11-20

Deployed after complete CI 44669965599 with the strict 100-second zero-activity gate and no backend-connection exception. Digest-pinned pair; voice service images unchanged.

### Changed
- Replace the font-based white centre dot of the own pellet with a CSS disc positioned at the true geometric centre, independent of glyph metrics and canvas zoom.

### Added
- Render a local radial Fourier spectrum (32 log-spaced 80–8000 Hz bands, FFT 1024, ≤25 fps) around the own pellet from the already-authorised microphone track. No extra `getUserMedia`, no audio routed to output, no FFT/audio sent or persisted. Reduced motion keeps a static ring; a runtime FFT failure falls back safely without touching the voice track.

## [v2.0.0-beta.33] - 2026-11-20

Deployed after complete CI 44544248996. The user explicitly approved one reconnecting backend connection after strict-zero attempts were blocked: the 100-second gate still required zero audio rooms/participants and at most one backend connection. Digest-pinned frontend/backend pair; voice services unchanged. Public UI, focused opinion/keyboard/link checks, axe and CPU/GPU/injected CPU-fallback transcription pass.

### Added
- Show the current member's server-backed opinion outside the zoomed canvas, with distinct pending/outside/offline states, settled-cell announcements and help returning keyboard focus to the pellet without casting a vote. Hide the summary for spectators and presentation mode.
- Expose note position/size commands on desktop as well as mobile. Preserve editor arrow-key behaviour, authority checks, pinning and unsaved drafts.
- List outgoing links with source context and destination title/author; navigate to the linked note with focus and mobile inspector handoff. Give deletion controls distinct contextual names and keep missing targets non-navigable.

### Fixed
- Use consecutive heading levels for note command sections, including inside the mobile inspector.

## [v2.0.0-beta.32] - 2026-11-19

Deployed after complete CI 44505388781 and the strict 100-second zero-activity gate. Digest-pinned frontend/backend pair; voice services unchanged. Public UI acceptance, French control typography across themes/viewports, note/mobile-entry checks, axe and CPU/GPU/injected CPU-fallback transcription pass on final runs. Initial network/startup/download failures and a pre-injection caption timeout remain recorded; no product changes or user-storage cleanup were needed for the successful reruns.

### Changed
- Introduce a v2-only control design contract for UI font, size, weight, line-height, spacing, radii, responsive targets, focus, open and disabled states. Preserve primary/danger variants and v1.
- Align the actual Timer menu label, not only its readout, with adjacent controls. Labels inherit typography instead of overriding it with unrelated utilities.
- Use bundled Iconoir graphics for Timer, Interface, hand and reaction triggers; retain semantic emoji reactions. Scale default icons with text preferences and use theme-aware icon-button colours.

### Fixed
- Include the visible Interface label and People count in their accessible names.

## [v2.0.0-beta.31] - 2026-11-19

Deployed after complete CI 44474475801 and the strict 100-second zero-activity gate. Digest-pinned frontend/backend pair; voice services unchanged. Public UI acceptance, note/header/mobile-entry checks and axe pass. CPU and GPU captions pass; injected GPU-to-CPU recovery passes in a fresh browser context. Two persistent-profile recovery runs timed out before fault injection; cause remains unconfirmed.

### Changed
- Keep note formatting controls directly visible instead of behind a disclosure.
- Make note identity headers non-selectable and draggable on desktop, including while editing. Preserve permission, pinning and mobile-inspector restrictions.

### Added
- Offer Android/iOS instructions for opening Spectrum outside Discord or another in-app browser, with a copyable current-page link and selectable fallback. Open help automatically only for recognized app/WebView markers; keep manual help available on mobile because detection is incomplete. Never force navigation or promise transfer of browser-local identity/private notes or background microphone continuity.

## [v2.0.0-beta.30] - 2026-11-19

Deployed after complete CI 44447674132. Strict 100-second zero-activity gate, digest-pinned pair, unchanged voice services. Public HTTP, UI acceptance, the new note-command smoke, axe and CPU/GPU/CPU-fallback transcription pass.

### Changed
- Replace overlapping note-control groups with explicit Edit, Arrange, Moderation and Link zones. Keep save, pin and moderation visible; collapse formatting and link creation. Keep author editing separate from admin moderation and keep the mobile inspector's layout controls inside Arrange.
- Choose a link target by searching its title, author or body excerpt. Show title, author and excerpt in a native radio list, and keep existing outgoing relations visible with their glyph. Link creation remains admin-only, matching the server authority.

### Fixed
- Keep a tall command dock on the roomier side of its note and let it scroll there. A full link picker can no longer cover the note and swallow the next pointer gesture.

## [v2.0.0-beta.29] - 2026-11-19

Deployed after complete CI 44438724366. beta.26 and beta.27 were blocked by failed CI and never deployed; beta.28 was replaced after a public accessibility finding. Strict 100-second zero-activity gate, digest-pinned pair, unchanged voice services. Public UI acceptance and CPU/GPU/CPU-fallback transcription smokes pass.

### Added
- Open private notes in a dedicated panel outside Discussion. Keep the same per-room browser-only storage, privacy copy and confirmed clearing; focus returns to the notes trigger.
- Show relation type and direction without colour: a glyph badge on each canvas link, symbol + relation + target title in note links, and a symbol legend in the getting-started help.
- Turn getting-started help into a compact on-demand modal that includes the pseudonym step, role-aware guidance and focus restoration.

### Changed
- Align the room timer typography and minimum height with the neighbouring toolbar controls.

### Fixed
- Keep an accessible name on the icon-only getting-started trigger on narrow screens; the hidden text label had left the button unnamed.

### CI
- Run frontend quality, per-browser UI and per-browser voice validation on isolated parallel runners. Balance WebKit across two one-worker shards; preserve every test and a fail-closed aggregate before image publication.
- Extend the shared `npm run lint` script to the end-to-end specs so unused imports fail locally, not only in the separate CI step.
- Cache Playwright browser binaries per OS and package lock, and retry transient npm fetches. The cache cut engine installation to 26–41 s in three UI jobs. One WebKit job still spent 21 min inside `--with-deps` apt package installation, so system dependencies, not browser downloads, remain the variable cost.

## [v2.0.0-beta.25] - 2026-11-18

Deployed after complete CI and a strict zero-activity gate. Public CPU, automatic hardware GPU, visible CPU recovery and first-batch UI smokes pass. Previous voice services and runtime secrets remain unchanged.

### Changed
- Prefer compatible hardware GPU before consent, preserve manual CPU selection and recover once on CPU after GPU failure with a visible backend/interruption notice. Disclose Base FP16/q8 combined budget before confirmation; never retry integrity/download/consent failures or replay old audio.
- Keep proposition display/editing single-line with ellipsis and an accessible full-text reading dialog; give participant names their own wrapping identity row and separate moderation actions.

### Fixed
- Require confirmation before shared-note deletion or browser-only private-note clearing. Fence stale contexts, preserve private text on storage failure, and keep shared deletion server-authorized.
- Preserve focus through canvas toolbars, nested modals and disappearing moderation targets; contain the confirmation's Tab cycle instead of trapping into inert underlying controls.

## [v2.0.0-beta.24] - 2026-11-18

Deployed as a digest-pinned frontend/backend pair after complete CI and a strict 100-second zero-activity gate. Public CPU and gated hardware-GPU preparation/captions smokes pass; LiveKit, PeerJS and TURN remain unchanged. Beta.23 remains a failed CI tag; its viewport test now waits for the scheduled layout update without dropping geometry assertions.

### Changed
- Enable the room transcription option by default, preserving explicit deployment overrides, availability controls and individual consent.
- Prepare local models without joining audio or opening a microphone. Keep preparation and the loaded model alive when Audio options closes or the publishing track disappears; show a ready/waiting status until microphone publication resumes.

### Added
- Gate experimental Parakeet WebGPU encoder acceleration behind `?stt-gpu=1` and explicit consent. Keep the same pinned w2a8/int8 weights, isolate mel's plain CPU runtime, and run joint/VAD on CPU. Require confirmed hardware, disclose the larger runtime budget and stop on GPU failure rather than silently retrying CPU. French fixture text differs from CPU; no accuracy or speed parity is claimed.

### Fixed
- Retire capture sessions on track loss, fence late admissions/results, cancel delayed worklet attachment and serialize inference across microphone restarts without stopping the voice track.

## [v2.0.0-beta.22] - 2026-11-18

Deployed as a digest-pinned pair after a strict zero-activity gate, with verified read-only assets. Beta.21 remains a failed CI tag; its development-only model tests were routed to a dedicated mandatory browser harness without removing assertions.

### Changed
- Merge microphone device selection, push-to-talk, level meter and browser transcription into one Audio options menu. Preparation status stays visible when that menu is closed.
- Keep only Parakeet Redux and Whisper Base in the model picker, worker and asset setup. Parakeet is the default for configured French/English, Base for automatic language detection; retain old release assets for rollback without deleting them in place.

### Added
- Show actual decoded-file download bytes and percentages, cache checks and engine initialization, with separate actionable transport/asset/engine failures. Public Parakeet/runtime/VAD files are fingerprint-verified and cached separately from all room, audio and transcript data.

### Fixed
- Do not stop a progressing cold model download after two minutes. Bound download inactivity, initialization stalls and total startup independently; preserve the separate live inference/backlog safeguards and keep voice usable on failure.
- Use the smaller stock CPU-only WASM runtime for Parakeet (~225 MB model/runtime/VAD budget). Firefox long-utterance performance remains limited rather than silently falling back or dropping speech.

## [v2.0.0-beta.20] - 2026-11-17

Deployed to france as a digest-pinned frontend/backend pair, with separately verified read-only inference assets. LiveKit, v1 PeerJS and v1 TURN remain unchanged.

### Added
- Add an opt-in Parakeet Redux w2a8 CPU transcription choice, independently implemented greedy TDT decoding, same-origin revision-pinned weights, CC-BY-4.0 attribution, SHA-256 verification and gzip asset preparation. French or English must be configured explicitly; no automatic-language or GPU fallback is claimed for this export. Tiny remains the default pending phone validation.
- Add a read-only host-assets Compose overlay and offline verification command for separately provisioned transcription weights, VAD and pinned ORT runtimes.

### Fixed
- Separate transcription engine availability from the new-room default. Browser transcription can be available for admin opt-in while rooms still start with transcription off; legacy deployment flag behavior remains the fallback.
- Serve browser transcription assets without lying: `/stt/...` now returns 404 for a missing weight instead of falling through to the SPA `index.html`. Previously every `/stt/` request — including a nonexistent model — answered with the app shell (`Content-Type: text/html`), so a browser model download would fail with an opaque inference error rather than a clear missing-file one.
- Serve runtime modules with explicit JavaScript/WASM MIME and preserve gzip negotiation through the host's scoped HTTP/1.1 `/stt/` proxy.

## [v2.0.0-beta.19] - 2026-11-17

Deployed to the france host as a digest-pinned frontend/backend pair; LiveKit, v1 PeerJS and v1 TURN were left untouched.

### Added
- Add targeted admin microphone muting without demotion or disruption to other voice participants. Only the muted member can explicitly restore publishing; cached publishing tokens stay revoked. Muting is limited to participants, never co-admins.
- Add shared per-member speaking time for a Spectrum, accumulated by the server from self-reported turn boundaries and shown in the Participants panel. Turns stop on mute, stage change, or disconnect.
- Add a private Notes tab in Discussion, stored only in this browser per room and never sent to the server, so it stays unreadable by admins; pending text is flushed when switching rooms.
- Add Room / Stage / Admin chat channels with separate histories, a shared per-member send cooldown, and server-side audience filtering (spectators never receive stage or admin content, and neither reaches the v1 chat bridge). Admins can mask a message with `chat.remove`, which keeps its place while dropping the text for everyone.
- Add opt-in push-to-talk with a held pointer or Space outside text/interactive controls. Release, cancellation, backgrounding or lost authorization stops capture; reconnects require a new press in hold mode.
- Cancel pending microphone permission/publication and delayed device restarts when a hold is released. Keep the default continuous microphone mode unchanged.

### Changed
- Administration is now additive: "Transfer administration" becomes "Make {name} admin", which adds a co-admin without taking anything from the caller, plus a voluntary "Give up my admin rights" action that is refused for the last admin. `room.transfer` is gone, so frontend and backend ship together.
- Transcription is now opt-in per room: `transcriptionEnabled` defaults to false, so the Discussion Transcript tab stays hidden until an admin turns it on. `SPECTRUM_TRANSCRIPTION_ENABLED` still overrides the deployment default.

### Fixed
- Keep the board visible on very small screens: below 359 px the header's session menus no longer wrap into three rows but form one scrollable row, restoring ~50 px of canvas height (121 → 171 px measured at 320×568) and satisfying the > 80 px tiny-screen invariant that CI re-broke under different font metrics.
- Name repeated chat/voice JSON payload keys in the backend test suite so it passes the CI-pinned golangci-lint v2.15.0 (`goconst`) without relaxing the linter.

### Fixed in v2.0.0-beta.17
- Recover suspended mobile WebSockets without changing tab identity, the 60-second grace period, or server-authoritative stage roles; ignore late events from replaced connections.
- Keep replacement server connections registered when old sockets close late.
- Show truncated pseudonyms above v2 pellets and visible author attribution on notes.
- Restrict note content editing to its on-stage author while preserving separate admin layout and moderation controls. Changed approved content returns to pending review and hidden visibility until approved and revealed again.
- Create empty notes with visual title/body placeholders rather than saved example text; center the claim and preserve multiline editing and display.

### Fixed in v2.0.0-beta.16
- Keep mobile Participants and Discussion panels inside the visible viewport, including keyboard and safe-area changes, with internal scrolling and accessible close controls.
- Make pseudonym editing visible and keep its form above the participant list.
- Replace the floating onboarding card with collapsed, reusable help in document flow; improve touch targets and restore focus after closing mobile panels.
- Keep v2 page-scroll handling scoped so the v1 route retains its existing layout.

### Fixed in v2.0.0-beta.14
- Keep v2 audio alive across application WebSocket reconnects and restore an active microphone after involuntary voice rejoin when publication is still authorized.
- Update only the promoted/demoted participant's voice permissions; leave, expiration and kick no longer retire other participants' audio sessions.
- Reject cached/refreshed voice tokens after targeted revocation through the backend signaling gateway and signed membership epochs. Deploy public signaling routing through that gateway with this backend.
- Increase empty-room departure grace to 25 seconds and fence delayed transcription work independently from ordinary audio sessions.

### Added
- **v2 foundation** — stage role model (`admin`, `participant`, `spectator`), per-room settings, and a versioned `{v:2, op, payload}` protocol envelope dispatched alongside the legacy RPC format. v1 clients are unaffected.
- Room settings: participant slots, spectator limit, spectator chat, pellet/note visibility for spectators, transcription toggle. Defaults overridable with `SPECTRUM_PARTICIPANT_SLOTS`, `SPECTRUM_SPECTATOR_LIMIT`, `SPECTRUM_SPECTATOR_CHAT`, `SPECTRUM_TRANSCRIPTION_ENABLED`.
- Spectators are real room members: they receive room messages and are evicted by the same grace period as participants.
- `docs/ARCHITECTURE_V2.md` — canvas, roles, protocol, voice, transcription and AI facilitator design.

### Changed
- WebSocket read limit raised from 512 bytes to 64 KiB to carry v2 canvas payloads.
- `Room.AddUser` now assigns the pellet color on the user and enforces the participant slot limit.

## [1.1.0] - 2026-05-10

### Added
- **Welcome screen** — onboarding modal for first-time users with Start / Join CTAs and inline language selector (#406, #495)
- **Configurable spectrum size** — admins can choose 3 / 5 / 7 / 9 slices when creating a room, with matching SVG backgrounds in EN and FR (#461, #487)
- **Stop Spectrum** — any admin can now stop and delete a running spectrum room; all participants are ejected (#410, #442)
- **Admin auto-reassign** — admin role reassigned automatically when the current admin disconnects or the last admin leaves (#300, #374)
- Admin can globally hide/show all participants on the canvas (#398, #405)
- Configurable central neutral circle (#399, #402)
- **Capacitor / Android APK** — native Android build with foreground audio service (#327, #386)
- Nightly APK published to GitHub Releases on each push to `main` (#450)
- Confirmation dialog before kicking a participant (#411, #440)
- Confirmation dialog before making a participant admin — action is irreversible (#412, #441)
- Loading state on JoinSpectrumModal while awaiting server confirmation (#408, #443)
- Subtle drag hint after 4s of inactivity when pellet has not been moved; hidden after first drag and persisted in localStorage per spectrum (#414, #444, #446)

### Fixed
- Pellet collision detection (#494)
- Canvas now waits for `bind:clientWidth` to measure actual container width before drawing (#449)
- Header `resolve()` no longer rewrites external URLs (#481)
- Compact header and icon-only Start/Join buttons on mobile (#454)
- Drag-hint overlapping the footer — only the canvas is wrapped in the relative container (#446)
- Missing Android permissions for audio/microphone (#390)
- Hardcoded `'fr-FR'` locale in timestamp formatting replaced with `getLocale()` (#422, #431)
- Hardcoded French nack error message replaced with i18n key `error_nack` (#421, #430)
- Hardcoded French label 'Plate-forme' in ConnectLiveModal replaced with `m.platform()` (#425, #429)
- Inline validation errors on empty required fields in Join/Create modals (#407, #433)
- Theme preference now persisted in localStorage across page loads (#423, #434)
- `dialog.show()` replaced with `showModal()` in all modals for correct a11y focus trap and backdrop (#416, #436)
- `aria-label` moved from `<li>` to `<button>` for emoji buttons; hand-raise button now has dynamic `aria-label` (#418, #435)
- Participant color dots now have `role="img"` and `aria-label` with nickname for screen readers (#419, #437)
- Volume control dropdown changed from `dropdown-hover` to `dropdown-click` — works on touch/mobile (#424, #445)
- Issues #427 and #428 (participantsHidden sync and myposition self-send) were already fixed in #405

### Changed
- Start/Join button colors corrected: Start → `btn-success`, Join → `btn-neutral` for semantic clarity (#409, #439)
- Admin toolbar buttons now have DaisyUI tooltips visible at all breakpoints including tablet (#413, #438)
- Header made more compact (`text-2xl`, reduced padding/margin) — improves mobile layout (#447)
- Claim field placeholder updated for better discoverability (#447)
- vitest: renamed deprecated `test.workspace` to `test.projects`
- CI: name APK artifact by branch/PR and keep main builds 90 days (#401)
- CI: backend Go toolchain bumped to 1.24
- Repeated strings extracted to constants in `utils_test.go` (#480)

### Build / Dependencies
- ~130 Dependabot updates across frontend (Svelte 5.55.x, SvelteKit 2.59.x, Tailwind 4.1.x, Vite 7.3.x, fabric 7.3.x, Capacitor 8.3.x, paraglide-js, eslint, prettier, typescript-eslint, jsdom, vitest 3.2.x) and backend (`google.golang.org/api`, Go modules)

---

## [1.0.0] - 2025-07-18

First stable release of Spectrum.

### Added
- **Live streaming integration** — YouTube, TikTok, and Twitch chat listeners that add live viewers as participants (#71, #115, #145)
- **Audio communication** — PeerJS-based voice chat with voice detection, mute/unmute, and microphone gain control (#36, #57)
- **Raise hand** — animated raise/lower hand with persistent state visible to admin (#331, #383)
- **Chat** — in-app chat for participants (#99)
- **Localization** — English translation and language selector (#99)
- **Theme selector** — light/dark mode support (#130)
- **Streamer mode** — dedicated UI mode for live streaming setups
- **WebSocket reconnection** — graceful reconnect on foreground return with user feedback (#329, #353, #389)
- **Graceful server shutdown** — clean SIGTERM/SIGINT handling (#343)
- **Configurable logging** — LOG_LEVEL env var and VITE_DEBUG for frontend (#338, #341)

### Changed
- Migrated UI framework from W3.CSS to Tailwind CSS + DaisyUI (#29)
- Migrated frontend to SvelteKit with Svelte 5 runes mode
- Switched to adapter-static with SPA fallback (#385)
- Upgraded Fabric.js from v5 to v7 with pellet layout rework (#357, #366, #371, #372)
- Inverted spectrum axis — disagree on the left (#153)
- Removed TikTok-specific frontend (main platform supports all features)
- Removed ENABLE_AUDIO feature flag — audio always enabled (#378)

### Refactored
- Extracted canvas manager for pellet lifecycle (#301 step 4, #377)
- Extracted RPC dispatch from parseCommand (#301 step 3, #376)
- Extracted room state into `$lib/spectrum/room` store (#375)
- Extracted voice/PeerJS logic into `$lib/voice` module (#373)
- Added Participant interface and typed `others` map, removed @ts-nocheck (#368)
- Removed dead code — oldPellet() and commented-out blocks (#364)

### Fixed
- Footer buttons misaligned on Chrome (#380)
- Position cleared when SetAdmin promotes a participant (#379)
- Pellet layout corrections for Fabric 7 coordinate system (#366, #371, #372)
- FontAwesome dependency alignment and svelte-check errors (#367, #382)
- Concurrent map access data race in Hub (RWMutex) (#337)
- Race condition on Hub initialization (sync.Once) (#336)
- Replaced panic()/log.Fatal() with proper error returns (#335)
- Admin creating pellet incorrectly (#88)
- Negative coordinate handling
- Mobile responsiveness improvements

---

## [0.1.0] - 2025-02-01

### Added
- Initial commit — Go backend with WebSocket hub, SvelteKit frontend with Fabric.js canvas
- Real-time participant positioning on an opinion spectrum
- Admin room management
- Docker image CI pipeline
