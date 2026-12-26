<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/logo-light.svg">
  <img alt="homebrew-tap" src="assets/logo-light.svg" width="460">
</picture>

Official Homebrew tap for nine zero-dependency AI-agent and security CLI tools published from [`Uhudsavasindankacanokcu2`](https://github.com/Uhudsavasindankacanokcu2). Every formula commit is checked in CI against each release's published `SHA256SUMS`.

[![CI](https://github.com/Uhudsavasindankacanokcu2/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/Uhudsavasindankacanokcu2/homebrew-tap/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](https://opensource.org/licenses/MIT)

[Sponsor](https://github.com/sponsors/Uhudsavasindankacanokcu2)

## Install

```sh
brew tap Uhudsavasindankacanokcu2/tap
brew install briefmap undrift unhack reproof unleak unphone airghost unskill unpipe
```

Or install a single formula directly:

```sh
brew install Uhudsavasindankacanokcu2/tap/briefmap
brew install Uhudsavasindankacanokcu2/tap/undrift
brew install Uhudsavasindankacanokcu2/tap/unhack
brew install Uhudsavasindankacanokcu2/tap/reproof
brew install Uhudsavasindankacanokcu2/tap/unleak
brew install Uhudsavasindankacanokcu2/tap/unphone
brew install Uhudsavasindankacanokcu2/tap/airghost
brew install Uhudsavasindankacanokcu2/tap/unskill
brew install Uhudsavasindankacanokcu2/tap/unpipe
```

## Formulas

| Formula | Version | Runtime | Summary |
| --- | --- | --- | --- |
| [`briefmap`](https://github.com/Uhudsavasindankacanokcu2/briefmap) | `1.1.0` | Go stdlib | Polyglot call-graph context slicer, stack-trace localizer, blast-radius analyzer, and stdio MCP server |
| [`undrift`](https://github.com/Uhudsavasindankacanokcu2/undrift) | `1.1.0` | Rust stdlib | Cross-artifact doc/skill/manifest truth verifier and AI agent-claim gate with SARIF 2.1.0 and stdio MCP |
| [`unhack`](https://github.com/Uhudsavasindankacanokcu2/unhack) | `1.4.0` | Go stdlib | Inter-procedural Go AST taint, 10-lockfile OSV, and local HTTP verifier with Ed25519 receipts |
| [`reproof`](https://github.com/Uhudsavasindankacanokcu2/reproof) | `1.6.0` | Rust stdlib | Binary supply-chain diff, DWARF/debuglink/PE-repro, CycloneDX 1.5 SBOM, and repro verifier |
| [`unleak`](https://github.com/Uhudsavasindankacanokcu2/unleak) | `1.5.0` | Go stdlib | Local secret, PII, and stdio/HTTP MCP firewall with scoped allowlists, history scan, and SHA-256 baseline |
| [`unphone`](https://github.com/Uhudsavasindankacanokcu2/unphone) | `1.5.0` | Go stdlib | Outbound socket monitor, CNAME-cloaking DoH/DoT DNS sinkhole, and `.lsrules`/RPZ/ruleset exporter |
| [`airghost`](https://github.com/Uhudsavasindankacanokcu2/airghost) | `1.5.0` | Go stdlib | Zero-root dual-stack IPv4/IPv6 LAN scanner, Matter/Thread/Tuya/UPnP/RTSP auditor, and SARIF/CSV/HTML exports |
| [`unskill`](https://github.com/Uhudsavasindankacanokcu2/unskill) | `1.1.0` | Go stdlib | Pre-install security scanner, Unicode prompt-injection detector, and Ed25519 lockfile verifier for AI skills & IDE hooks |
| [`unpipe`](https://github.com/Uhudsavasindankacanokcu2/unpipe) | `1.1.0` | Go stdlib | GitHub Actions exploit-chain auditor, least-privilege `permissions:` generator, and surgical commit-SHA pinner |

## Verification

GitHub Actions (`.github/workflows/ci.yml`) validates Ruby syntax across `Formula/*.rb` and confirms every pinned `sha256` matches the corresponding GitHub Release `SHA256SUMS` file on every push, pull request, and manual dispatch.
