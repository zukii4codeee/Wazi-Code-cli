<p align="center">
  <img src=".github/assets/banner.svg" alt="Wazi Code 3" width="100%">
</p>

**Wazi Code** — local-first AI coding environment. This fork also provides an experimental standalone Linux ARM64 terminal distribution.

## Linux ARM64 CLI (experimental)

The CLI package contains the upstream OpenCode Linux ARM64 executable used by the desktop app, exposed as the `wazicode` command. It is a terminal coding agent; it does **not** include the desktop GUI or the desktop-only WARP/automatic-egress interface.

### Install

Requirements: 64-bit ARM Linux (`aarch64`), `curl`, `tar`, `sha256sum`, and `readlink`.

```sh
curl -fsSL https://raw.githubusercontent.com/zukii4codeee/Wazi-Code-cli/work/debian-arm64-cli/install-cli.sh | sh
```

If `~/.local/bin` is not already on your PATH:

```sh
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
. ~/.bashrc
```

Start the interactive coding agent in the current project:

```sh
cd /path/to/your/project
wazicode
```

Check the installed version:

```sh
wazicode --version
```

Use the CLI's built-in authentication flow to connect a supported model provider:

```sh
wazicode auth login
```

### Install location

- Executable: `~/.local/bin/wazicode`
- Bundled engine: `~/.local/opt/wazicode-cli/lib/opencode-cli`

Set `WAZI_INSTALL_DIR` before running the installer to use a different prefix.

### Build and releases

GitHub Actions builds on a native ARM64 Ubuntu runner, smoke-tests the packaged command, and uploads `wazicode-linux-arm64.tar.gz` plus `SHA256SUMS` as workflow artifacts. Pushing a tag matching `cli-v*` publishes those files as a GitHub Release.

This first CLI package reuses the OpenCode CLI binary fetched by the repository's existing `scripts/fetch-cli.mjs` (which validates the npm tarball's SHA-512 integrity). It does not compile the Rust desktop workspace into a CLI, and it does not claim parity with desktop-only Wazi features.

## Desktop builds

The full desktop application and its WARP/egress features remain separate. See [Build-Wazi-Linux.sh](Build-Wazi-Linux.sh) and the upstream project documentation for desktop prerequisites and packaging.

## License

MIT. Preserve the upstream license and third-party notices when redistributing.
