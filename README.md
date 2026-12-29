# Wazi Code CLI

**Wazi Code** — local-first AI coding environment. This fork also provides an experimental standalone Linux ARM64 terminal distribution.

## Linux ARM64 CLI (experimental)

The CLI package bundles the OpenCode Linux ARM64 executable behind the `wazicode` launcher and adds Wazi's `wazicode warp` command manager.

### Install

Requirements: 64-bit ARM Linux (`aarch64`), `curl`, `tar`, `sha256sum`, and `readlink`.

```sh
curl -fsSL https://raw.githubusercontent.com/zukii4codeee/Wazi-Code-cli/work/debian-arm64-cli/install-cli.sh | sh
```

If needed, add `~/.local/bin` to PATH:

```sh
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
. ~/.bashrc
```

Start the coding agent:

```sh
cd /path/to/project
wazicode
```

Authenticate a model provider:

```sh
wazicode auth login
```

## Cloudflare WARP manager

Wazi's WARP commands manage the **official Cloudflare Linux client**; they do not implement a VPN protocol themselves. Install Cloudflare's `cloudflare-warp` package on a supported Linux host, then use:

```sh
wazicode warp doctor
wazicode warp register   # first-time registration only
wazicode warp connect
wazicode warp status
wazicode warp verify
wazicode warp disconnect
wazicode warp reconnect
wazicode warp watch 30   # monitor and request reconnect when disconnected
```

Cloudflare documents ARM64/AArch64 support for current supported Linux distributions, including Debian 12/13 and Ubuntu LTS releases. See [Cloudflare's Linux install guide](https://developers.cloudflare.com/warp-client/get-started/linux/) and [system requirements](https://developers.cloudflare.com/warp-client/get-started/).

**Important Android/proot limitation:** the WARP daemon creates a system-level tunnel. A Debian proot environment on Android generally does not own the host network namespace, systemd service manager, or TUN device. The Wazi manager can diagnose this, but it cannot make a VPN tunnel work from inside an unprivileged proot. Use a supported full Linux host, or the native Android WARP app for the phone's network.

**No fake IP rotation:** reconnecting the same WARP registration is not identity rotation and does not guarantee a different public exit IP. The official client exposes connect/disconnect/status operations; Wazi does not claim to force Cloudflare to assign a new exit IP. The `rotate` command deliberately reports this limitation.

### Existing egress helpers

The source tree also includes `wazi-egress` helpers for proxy pools, local proxy gateways, SOCKS5 bridging, egress health ledgers, Tor control-port NEWNYM, and WireGuard configuration validation. These are separate from the official Cloudflare WARP service manager and are not yet wired into OpenCode's own outbound HTTP client.

## Package details

- Executable: `~/.local/bin/wazicode`
- Bundled engine: `~/.local/opt/wazicode-cli/lib/opencode-cli`
- WARP manager: `~/.local/opt/wazicode-cli/bin/warp`

The ARM64 workflow packages and smoke-tests both launchers on a native ARM64 runner. The coding engine's network traffic is not automatically forced through a WARP/proxy gateway by this manager.

## Desktop builds

The full desktop application remains separate. See [Build-Wazi-Linux.sh](Build-Wazi-Linux.sh) and the upstream project documentation for desktop prerequisites and packaging.

## License

MIT. Preserve the upstream license and third-party notices when redistributing.
