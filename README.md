# Dash CLI

Install on a Mac with Apple silicon and [Homebrew](https://brew.sh/).

```sh
brew install super-intelligence-labs/dash/dash-cli
dash-cli skills install
dash-cli auth login
dash-cli doctor
```

Installation and upgrades are public. Data access requires a Megahit employee account and the corresponding Dash permissions. Approve the login in your browser, then start a new Claude Code or Codex session. The skills command links the bundled skills for detected agents. Skip it if you only use the terminal.

Choose read-only (default) or read/write in the browser within 10 minutes. Read/write enables feedback status updates subject to your Dash permissions. Marking feedback handled sends a Lark group notification.

## Upgrade

```sh
brew update
brew upgrade super-intelligence-labs/dash/dash-cli
dash-cli skills install
```

## Manual download

Download the macOS arm64 archive and matching checksum from [Releases](https://github.com/super-intelligence-labs/homebrew-dash/releases). Run `shasum -a 256 -c <checksum-file>` in the download directory before extracting. Keep the executable, skills directory and schema together. The executable is ad hoc signed and has no Apple notarization.

## Remove

```sh
dash-cli skills uninstall
dash-cli auth logout
brew uninstall super-intelligence-labs/dash/dash-cli
```

Disconnect unused grants in Dash under My account → AI tools.
