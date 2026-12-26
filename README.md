<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/logo-light.svg">
  <img alt="homebrew-tap" src="assets/logo-light.svg" width="460">
</picture>

Official Homebrew tap for five zero-dependency security CLI tools published from [`Uhudsavasindankacanokcu2`](https://github.com/Uhudsavasindankacanokcu2). Every formula commit is checked in CI against each release's published `SHA256SUMS`.

[![CI](https://github.com/Uhudsavasindankacanokcu2/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/Uhudsavasindankacanokcu2/homebrew-tap/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](https://opensource.org/licenses/MIT)

## Install

```sh
brew tap Uhudsavasindankacanokcu2/tap
brew install unhack reproof unleak unphone airghost
```

Or install a single formula directly:

```sh
brew install Uhudsavasindankacanokcu2/tap/unhack
brew install Uhudsavasindankacanokcu2/tap/reproof
brew install Uhudsavasindankacanokcu2/tap/unleak
brew install Uhudsavasindankacanokcu2/tap/unphone
brew install Uhudsavasindankacanokcu2/tap/airghost
```

## Formulas

| Formula | Version | Runtime | Summary |
| --- | --- | --- | --- |
| [`unhack`](https://github.com/Uhudsavasindankacanokcu2/unhack) | `1.3.0` | Go stdlib | Inter-procedural Go AST taint, OSV lockfiles, and local HTTP verifier with Ed25519 receipts |
| [`reproof`](https://github.com/Uhudsavasindankacanokcu2/reproof) | `1.5.0` | Rust stdlib | Binary supply-chain diff, DWARF producer, CycloneDX 1.5 SBOM, and repro verifier |
| [`unleak`](https://github.com/Uhudsavasindankacanokcu2/unleak) | `1.4.0` | Go stdlib | Local secret, PII, and stdio/HTTP MCP firewall with scoped allowlists and git-history scan |
| [`unphone`](https://github.com/Uhudsavasindankacanokcu2/unphone) | `1.4.0` | Go stdlib | Outbound socket monitor, CNAME-cloaking DNS sinkhole (DoH/DoT), and `.lsrules`/ruleset exporter |
| [`airghost`](https://github.com/Uhudsavasindankacanokcu2/airghost) | `1.4.0` | Go stdlib | Zero-root LAN discovery, Matter/Thread/Tuya/UPnP/RTSP auditor, and SARIF/CSV/HTML exports |

## Verification

GitHub Actions (`.github/workflows/ci.yml`) validates Ruby syntax across `Formula/*.rb` and confirms every pinned `sha256` matches the corresponding GitHub Release `SHA256SUMS` file on every push, pull request, and manual dispatch.
