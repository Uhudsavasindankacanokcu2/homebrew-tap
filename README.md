<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/logo-light.svg">
  <img alt="homebrew-tap" src="assets/logo-light.svg" width="460">
</picture>

Homebrew tap for twenty-four standalone Rust and Go CLI tools published from [`Uhudsavasindankacanokcu2`](https://github.com/Uhudsavasindankacanokcu2). CI checks Ruby syntax across `Formula/*.rb` and verifies every `sha256` against the matching GitHub Release `SHA256SUMS`.

[![CI](https://github.com/Uhudsavasindankacanokcu2/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/Uhudsavasindankacanokcu2/homebrew-tap/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](https://opensource.org/licenses/MIT)

[Sponsor](https://github.com/sponsors/Uhudsavasindankacanokcu2)

## Install

```sh
brew tap Uhudsavasindankacanokcu2/tap
brew install keycage klangr kirca uncheat counterex unclash zerolock unlayer faultline unburn pdfsurgeon citeproof stepback lifesql unclause briefmap undrift unhack reproof unleak unphone airghost unskill unpipe
```

Or install a single formula directly:

```sh
brew install Uhudsavasindankacanokcu2/tap/keycage
brew install Uhudsavasindankacanokcu2/tap/klangr
brew install Uhudsavasindankacanokcu2/tap/kirca
brew install Uhudsavasindankacanokcu2/tap/uncheat
brew install Uhudsavasindankacanokcu2/tap/counterex
brew install Uhudsavasindankacanokcu2/tap/unclash
brew install Uhudsavasindankacanokcu2/tap/zerolock
brew install Uhudsavasindankacanokcu2/tap/unlayer
brew install Uhudsavasindankacanokcu2/tap/faultline
brew install Uhudsavasindankacanokcu2/tap/unburn
brew install Uhudsavasindankacanokcu2/tap/pdfsurgeon
brew install Uhudsavasindankacanokcu2/tap/citeproof
brew install Uhudsavasindankacanokcu2/tap/stepback
brew install Uhudsavasindankacanokcu2/tap/lifesql
brew install Uhudsavasindankacanokcu2/tap/unclause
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
| [`keycage`](https://github.com/Uhudsavasindankacanokcu2/keycage) | `1.0.0` | Go stdlib | Zero-secret local runtime & TLS 1.3 credential firewall keeping real API keys and AWS secrets out of `process.env` with phantom tokens, AWS SigV4 re-signing, exfil kill-switch, and OS sandbox |
| [`klangr`](https://github.com/Uhudsavasindankacanokcu2/klangr) | `2.0.0` | Rust stdlib / WASM | Headless audio DSP, SMF `.mid` importer, 4x BS.1770-4 true-peak LUFS, FFT convolution reverb, bilinear STFT studio PNG, WAV/MIDI, and playable WebAssembly Studio |
| [`kirca`](https://github.com/Uhudsavasindankacanokcu2/kirca) | `2.0.0` | Rust stdlib / WASM | Headless SPICE simulator (`.op`/`.tran`/`.ac` + Zener/NPN BJT + `.subckt`), 45-deg mitered 2L/4L PCB router, IPC-2221/IPC-2141 `Z0` DRC, studio PNG, KiCad 8 (`.kicad_pcb`/`.kicad_sch`), RS-274X Gerber ZIP, and `.s2p` |
| [`uncheat`](https://github.com/Uhudsavasindankacanokcu2/uncheat) | `1.0.0` | Rust stdlib | Anti-reward-hacking diff auditor (8 `CHEAT-*` classes), atomic Red-to-Green baseline test-revert prover, diff-scoped micro-mutation tester, and `<10 ms` Stop hook |
| [`counterex`](https://github.com/Uhudsavasindankacanokcu2/counterex) | `1.2.0` | Rust stdlib / WASM | Finite-state model checker with TLA+/Alloy importer & symmetry reduction, CDCL SAT bitvector overflow prover (`u8..u64`), AB-BA lock scanner, and live WebAssembly Studio |
| [`unclash`](https://github.com/Uhudsavasindankacanokcu2/unclash) | `1.1.0` | Go stdlib | Structural 3-way Git merge driver (incl. anchor-preserving YAML & `--seed-rerere`), cross-file semantic build-poison detector, N-way matrix, and atomic worktree leases |
| [`zerolock`](https://github.com/Uhudsavasindankacanokcu2/zerolock) | `1.2.0` | Rust stdlib / WASM | Offline zero-downtime SQL migration lock simulator with Prisma/Drizzle/Alembic schema loaders, expand-contract SQL rewriter (`--preflight`), and live WebAssembly Studio |
| [`unlayer`](https://github.com/Uhudsavasindankacanokcu2/unlayer) | `1.1.0` | Go stdlib | Offline OCI/Docker layer X-Ray, remote OCI v2 manifest inspector, OverlayFS whiteout & deleted-secret hunter, Dockerfile/Compose/Kubernetes PodSpec auditor, and slimmer |
| [`faultline`](https://github.com/Uhudsavasindankacanokcu2/faultline) | `1.1.0` | Rust stdlib | Drain-tree log template miner, pass-vs-fail structural log differ, systemd journal & OTLP/HAR waterfall analyzer, and first-domino crash localizer |
| [`unburn`](https://github.com/Uhudsavasindankacanokcu2/unburn) | `1.1.0` | Go stdlib | Offline AI agent token FinOps ledger, O(N^2) turn-tax autopsy, OTLP GenAI span importer, prompt-cache bust detector, and MCP schema profiler |
| [`pdfsurgeon`](https://github.com/Uhudsavasindankacanokcu2/pdfsurgeon) | `1.2.0` | Rust stdlib | Inspect PDF revision history, verify PKCS#7/X.509 RSA signatures, strip hidden text/EXIF/JS, fill AcroForms, diff revisions, and scrub glyph streams |
| [`citeproof`](https://github.com/Uhudsavasindankacanokcu2/citeproof) | `1.2.0` | Go stdlib | Check BibTeX, LaTeX, Markdown, Typst, and DOCX citations against Crossref, arXiv, PubMed, DBLP, CourtListener, EUR-Lex, UK legislation, RFCs, and OSV |
| [`stepback`](https://github.com/Uhudsavasindankacanokcu2/stepback) | `1.1.0` | Rust stdlib | APFS `clonefile` and Linux `FICLONE` workspace + SQLite snapshots, live WAL row deltas, command rollback, and CoW forks |
| [`lifesql`](https://github.com/Uhudsavasindankacanokcu2/lifesql) | `1.2.0` | Rust stdlib | Import mbox, chats, Apple Health, bank CSV/OFX, and browser DBs into a standalone SQLite3 file with BM25, SQL, and Almanac |
| [`unclause`](https://github.com/Uhudsavasindankacanokcu2/unclause) | `1.1.0` | Rust stdlib | Offline contract, Terms-of-Service, and itemized medical/vendor CSV invoice auditor with 44 US/EU/UK rules, custom playbooks, and NCCI bill checks |
| [`briefmap`](https://github.com/Uhudsavasindankacanokcu2/briefmap) | `1.2.0` | Go stdlib | 15-language call-graph context slices, stack-trace localization, and Mermaid reverse-caller impact checks |
| [`undrift`](https://github.com/Uhudsavasindankacanokcu2/undrift) | `1.2.0` | Rust stdlib | Catch stale paths, broken line refs, removed CLI flags, env/route/SQL migration drift, with `.undrift.toml` config |
| [`unhack`](https://github.com/Uhudsavasindankacanokcu2/unhack) | `1.4.0` | Go stdlib | Security regression checks, Go AST taint analysis, OSV lockfile checks, and Ed25519 receipts |
| [`reproof`](https://github.com/Uhudsavasindankacanokcu2/reproof) | `1.6.0` | Rust stdlib | Compare ELF, Mach-O, and PE release binaries for symbol, ABI, signature, RWX, and entropy regressions |
| [`unleak`](https://github.com/Uhudsavasindankacanokcu2/unleak) | `1.5.0` | Go stdlib | Local secret, PII, and stdio/HTTP MCP egress filter with pre-commit hooks |
| [`unphone`](https://github.com/Uhudsavasindankacanokcu2/unphone) | `1.5.0` | Go stdlib | CLI egress monitor, outbound telemetry inspector, and DoH/DoT sinkhole rule generator |
| [`airghost`](https://github.com/Uhudsavasindankacanokcu2/airghost) | `1.5.0` | Go stdlib | Passive LAN, UPnP IGD, Tuya UDP beacon, and unauthenticated RTSP scanner |
| [`unskill`](https://github.com/Uhudsavasindankacanokcu2/unskill) | `1.2.0` | Go stdlib | Scan agent skills, MCP configs, DevContainers, and workspace hooks for prompt smuggling and shell execution |
| [`unpipe`](https://github.com/Uhudsavasindankacanokcu2/unpipe) | `1.2.0` | Go stdlib | Audit GitHub Actions, GitLab CI, and Azure Pipelines for script injection, over-broad permissions, and unpinned tags/SHAs |

## Verification

GitHub Actions (`.github/workflows/ci.yml`) validates Ruby syntax across `Formula/*.rb` and confirms every pinned `sha256` matches the corresponding GitHub Release `SHA256SUMS` file on every push, pull request, and manual dispatch.
