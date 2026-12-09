# Termix — Personal SSH Manager (2026-12-09)

**Decision (rev. 2, 2026-12-09):** Podman server hub on this Mac mini (pinned `26.12.0`) + Termix clients on phone/MacBook. Replaces the apps-only plan. Termix managed hosts are personal only. Termix managed hosts are ours, **not Gdata server** (`inventum-host` = Gdata server stays outside Termix). Second MacBook: `dylan-smg-mbp` (100.124.249.120).

## What is done on this Mac mini (verified 2026-12-09)

- Termix server **running** (Podman, not Docker): container `termix` Up, image `ghcr.io/termix-ssh/termix:26.12.0` pinned, volume `termix-data:/app/data`, `PORT=8080`, hardened (`cap_drop ALL` + `CHOWN DAC_OVERRIDE FOWNER SETUID SETGID KILL`, `no-new-privileges`).
- **Bound to Tailscale IP + localhost (Serve backend):** `100.123.228.87:8081->8080/tcp` (direct, phone can use `http://100.123.228.87:8081` in browser but Termix Mobile forces HTTPS — use Serve below) and `127.0.0.1:8082->8080/tcp` (localhost-only, Serve proxy target). Port 8081/8082 chosen because 8080 in the Podman VM is already held by SearXNG. Podman VM `podman-machine-default` (libkrun, 4 CPU/7GiB) was already running with firecrawl containers.
- **HTTPS via Tailscale Serve (owner-enabled 2026-12-09):** `https://dylan-home-macmini.tailbee569.ts.net/` (tailnet-only) → proxy `http://127.0.0.1:8082`. Verified `https://dylan-home-macmini.tailbee569.ts.net/health` → `{"status":"ok"}`, root `200`. Plain-HTTP backend at `100.123.228.87:8081` kept for MacBook desktop linking diagnostics; use Serve HTTPS in Termix Mobile.
- `mosh-server 1.4.0` installed (`brew install mosh`) — required on the target for mosh from phone/MacBook.
- Dedicated key `~/.ssh/id_ed25519` ("dylan@macmini-termix") generated, pubkey in `~/.ssh/authorized_keys` (600). Private key never committed.
- `~/.ssh/config`: `Host macmini` → `100.123.228.87`, user `dylan`, `IdentityFile ~/.ssh/id_ed25519`, `IdentitiesOnly yes`. `Host inventum-host` annotated `(Gdata server)`.
- Zsh aliases: `macmini`, `macmini-mosh`, `mmtest` (`~/.config/zsh/rc/aliases.zsh`).
- Power: `womp = 1` (Wake on LAN), `sleep = 0` (never system sleep) already set. `displaysleep = 10` is fine.
- Target IPs: Mac mini `100.123.228.87` (`dylan-home-macmini`), Gdata `100.127.113.83` (`inventum-host`).

## Owner-only steps — still to run once

These need sudo / physical devices (harness stops here per AGENTS.md):

```bash
# 1. Enable Remote Login (sshd), key-only
sudo systemsetup -setremotelogin on
sudo sh -c 'echo -e "\nPasswordAuthentication no\nPubkeyAuthentication yes\n" >> /etc/ssh/sshd_config'
sudo launchctl kickstart -k system/com.openssh.sshd 2>/dev/null || true

# 2. Verify (run from the MacBook / phone once Tailscale is up)
mmtest        # expects: OK
macmini       # plain SSH; proves key auth on the Tailscale IP
macmini-mosh  # proves mosh-server on the target
```

## Second MacBook (`dylan-smg-mbp`) — run when it is online (was offline 2026-12-09)

```bash
brew tap Termix-SSH/Termix https://github.com/Termix-SSH/Termix.git
brew install --cask termix
```

Then in the Termix desktop app (connection origin: **This device**):
Host 1: name `macmini`, hostname `100.123.228.87`, user `dylan`, key = import `~/.ssh/id_ed25519` (copy pub, private stays on device; or generate a new key in-app and append *its* pubkey to `~/.ssh/authorized_keys` on the mini).
Host 2 (optional, Gdata — keep separate): `100.127.113.83`, user `root`, existing `gdata_inventum` key. Not Termix-managed per the decision, but importable if wanted later.

## Phone (iPhone 14 Pro Max node was offline 13d on 2026-12-09)

1. Tailscale app → sign in again (fresh node key if prompted).
2. App Store → Termix Mobile. First start: **Use without a server**.
3. Add Host `macmini` `100.123.228.87`, user `dylan`, key generated in-app (copy public key → append to `authorized_keys` on the mini) or import the existing `id_ed25519`.
4. Settings → App Lock on (Face ID); Settings → Backup → export passphrase-encrypted backup.
5. Terminal survival: `tmux attach` (iOS kills background networking; tmux keeps the session).

## Verify end-to-end

- `mmtest` → `OK` from any tailnet device.
- Phone Termix: connect `macmini`, run `tmux new -s work`, disconnect, reconnect, `tmux attach` — session persists.
- SFTP one file, then kill Tailscale on phone, re-enable, confirm `tssh`/`tails` on the Mac mini list `dylan-smg-mbp` online.

## Explicitly out of scope

Gdata/inventum-host management, any Termix server (Docker/VPS), public exposure, Cloudflare Tunnel for Termix, shared user accounts.
