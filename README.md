# AI Usage Bar Pro

**Every AI tool you use, one menubar icon.** Track Claude, Gemini, Copilot, Cursor, Windsurf, JetBrains AI, Warp, Continue, Roo, Zoo, Cline, xAI, and more — plus status for OpenAI, GitHub, xAI, and Google Cloud — in real time.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![macOS](https://img.shields.io/badge/macOS-12.0%2B-blue.svg)](https://www.apple.com/macos/)
[![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org)

**New in v1.4.0:** rebranded from ClaudeUsageBar to AI Usage Bar Pro. 16 AI usage providers + 5 service-status endpoints under one menubar icon. Every provider defaults **off** — you enable only what you use.

---

## Why AI Usage Bar Pro?

You're paying for AI tools across a dozen dashboards and never see the total. This app puts every one of them in one glance:

- **Real usage** across every AI provider you use, updated every few minutes.
- **Cost estimates** computed locally against each provider's published rate card. No telemetry.
- **Feature-flagged opt-in** per provider — the app fetches nothing you haven't enabled.
- **Status monitoring** for OpenAI, GitHub, xAI, Google Cloud, and Anthropic — colour-coded when incidents hit.

---

## Download

**[Download the latest DMG](https://github.com/oxygn-cloud-ai/AI-Usage-Bar-Pro/releases/latest)**

Requires macOS 12.0 or later. Universal binary (Apple Silicon + Intel), signed by Oxygn, notarized by Apple.

---

## Set up (2 minutes)

For each provider you want to track:

1. Open **Settings** in AI Usage Bar Pro
2. Toggle the provider on
3. Follow the per-provider setup pane (some read local files, some ask for a cookie or API key)

Every provider defaults **off**. You see only what you enable.

![Setup Guide](setup-guide.png)

---

## Migrating from ClaudeUsageBar

If you installed the original **ClaudeUsageBar** by Artzainnn (v1.3.1 or earlier), your existing installation will continue to work but will **not** auto-notify you of AI Usage Bar Pro releases — the two are separate apps with different bundle IDs.

To migrate:

1. Download the AI Usage Bar Pro DMG from the [Releases](https://github.com/oxygn-cloud-ai/AI-Usage-Bar-Pro/releases) tab
2. Install it (drag to Applications)
3. Quit and uninstall the old ClaudeUsageBar
4. Reconfigure providers (cookies and API keys don't carry over)

Future releases of AI Usage Bar Pro auto-update in place.

---

## Supported providers

| Provider | Type | Setup |
|---|---|---|
| Claude (Anthropic) | Cookie (session + weekly) | Paste cookie |
| Claude Code CLI | Local file | Automatic |
| Codex CLI | Local file | Automatic |
| Cursor | Local file | Automatic |
| Cline (VS Code) | Local file | Automatic |
| Continue | Local file | Automatic |
| Windsurf | Local file | Automatic |
| Warp | Local file | Automatic |
| JetBrains AI | Local file | Automatic |
| Roo / Zoo | Local file | Automatic |
| GitHub Copilot | API key | Paste key |
| Gemini (Google) | Local file | Automatic |
| DeepSeek | API key | Paste key |
| Perplexity | API key | Paste key |
| xAI | API key | Paste key |
| Zed | Local file | Automatic |

**Status endpoints** (uptime only, no auth): OpenAI, GitHub, xAI, Google Cloud, Anthropic.

---

## How it works

Each provider has a **fetcher** (reads data — a local file, an API, or a cookie'd endpoint) and a **store** (parses the response, computes usage + cost estimate). The main app polls every enabled provider on a cadence (~5 min), aggregates the results, and renders them as tiles in the menubar dropdown.

- **Feature-flag pattern**: every provider is gated on a `features.<provider>.enabled` `UserDefaults` key that defaults `false`. `UserDefaults.standard.bool(forKey:)` returns `false` for unset keys, so a fresh install shows only the providers you explicitly turn on.
- **Cost estimation**: each store carries the provider's published per-model rate card. Cost is `input_tokens x input_rate + output_tokens x output_rate + cached_tokens x cached_rate`. The formula matches the provider's official pricing page. Gemini's cached-token double-count was fixed in v1.3.1 after audit.
- **Privacy**: local-file providers read files under your home directory only, never transmitted. Cookie/API-key providers store secrets in the macOS Keychain, transmit only to the provider's official endpoint. No third-party analytics or telemetry.
- **Auto-updater**: fetches a manifest from this repo, verifies SHA-256 + Developer ID signature of the downloaded DMG against compile-time trust anchors before offering to install.

---

## Build from source

```bash
git clone https://github.com/oxygn-cloud-ai/AI-Usage-Bar-Pro.git
cd AI-Usage-Bar-Pro/app && ./build.sh
open build/AIUsageBarPro.app
```

Test suite (2141+ tests):

```bash
cd AI-Usage-Bar-Pro
swift run TestRunner
```

---

## Privacy

- **Local-file providers** read files under your own home directory only. Never transmitted.
- **Cookie/API-key providers** store secrets in macOS Keychain, transmitted only to the provider's own official endpoint.
- **Cost estimates** are computed locally. No telemetry, no analytics, no third-party servers.

---

## Security

- All secrets in macOS Keychain (never plaintext on disk).
- Auto-updater fetches over HTTPS from GitHub raw content only.
- Downloaded DMGs are checksum-verified and signature-verified against Oxygn's Developer ID before install.
- Every provider's cost formula matches the provider's public rate card. Gemini cached-token double-count corrected via audit-cycle-2.
- Signed by Oxygn, notarized by Apple.

---

## FAQ

**Do I need API keys for every provider?** Only for API-key providers (Copilot, DeepSeek, Perplexity, xAI, plus the Claude session cookie). Local-file providers work with zero setup.

**Does anything leave my Mac?** Only outbound HTTPS to providers whose usage endpoints you enable. Nothing else.

**How much does it cost?** Free. MIT-licensed.

**Does it work with older versions of macOS?** Requires macOS 12.0 (Monterey) or later.

**What if a provider's pricing page changes?** The app shows a "Pricing update available" diagnostic tile when it detects rate-card drift. New rates ship in the next release.

---

## License

[MIT](https://opensource.org/licenses/MIT).

---

## Support

AI Usage Bar Pro is built by one person. If it saves you the trouble of juggling 16 tabs and dashboards, a coffee keeps the ring lit.

<a href="https://donate.stripe.com/aFa14n9dq6cy78lcq30ZW00" target="_blank" rel="noopener">Buy me a coffee</a>

<a href="https://github.com/oxygn-cloud-ai/AI-Usage-Bar-Pro/issues/new?labels=enhancement" target="_blank" rel="noopener">Request a feature</a> · <a href="https://github.com/oxygn-cloud-ai/AI-Usage-Bar-Pro/issues/new?labels=bug" target="_blank" rel="noopener">Report a bug</a> · <a href="https://github.com/oxygn-cloud-ai/AI-Usage-Bar-Pro/issues/new?labels=question" target="_blank" rel="noopener">Ask for help</a>

---

## Credits

Forked from [Artzainnn/ClaudeUsageBar](https://github.com/Artzainnn/ClaudeUsageBar) at commit `0576281` (published as v1.3.1). All expansion work (16+ providers, multi-status endpoints, Swift 6 migration, audit-passed pricing) by Oxygn.
