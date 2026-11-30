# BiteFoundry Homebrew Tap

Official Homebrew tap for the [BiteFoundry](https://bitefoundry.dev) Rust Terminal & MCP Suite (macOS & Linux, x64 & ARM64).

## Quick Install

```bash
brew tap bitefoundry/tap
brew install bitefoundry/tap/teams
brew install bitefoundry/tap/outlook
brew install bitefoundry/tap/onenote
brew install bitefoundry/tap/sharepoint
brew install bitefoundry/tap/atlassian
brew install bitefoundry/tap/notion
brew install bitefoundry/tap/obsidian
brew install bitefoundry/tap/gdocs
brew install bitefoundry/tap/linear
```

Or install all 9 apps in one command:

```bash
brew install bitefoundry/tap/teams bitefoundry/tap/outlook bitefoundry/tap/onenote bitefoundry/tap/sharepoint bitefoundry/tap/atlassian bitefoundry/tap/notion bitefoundry/tap/obsidian bitefoundry/tap/gdocs bitefoundry/tap/linear
```

## Formulae

| Formula | Binary(ies) | Latest | Homepage |
| --- | --- | :---: | --- |
| `teams` | `teams` | `0.11.2` | https://bitefoundry.dev/teams |
| `outlook` | `outlook` | `0.5.2` | https://bitefoundry.dev/outlook |
| `onenote` | `onenote` | `0.6.2` | https://bitefoundry.dev/onenote |
| `sharepoint` | `sharepoint`, `bitefoundry-onedrive` | `0.6.2` | https://bitefoundry.dev/sharepoint |
| `atlassian` | `atlassian`, `confluence`, `conf` | `0.10.2` | https://bitefoundry.dev/atlassian |
| `notion` | `notion` | `0.6.2` | https://bitefoundry.dev/notion |
| `obsidian` | `bitefoundry-obsidian` | `0.6.2` | https://bitefoundry.dev/obsidian |
| `gdocs` | `gdocs` | `0.2.2` | https://bitefoundry.dev/gdocs |
| `linear` | `linear` | `0.1.0` | https://bitefoundry.dev/linear |

## Other Install Methods

- **Zero-Node curl (macOS / Linux):** `curl -fsSL https://bitefoundry.dev/i | sh -s teams` (or `all`)
- **Zero-Node PowerShell (Windows):** `& ([scriptblock]::Create((irm https://bitefoundry.dev/w))) teams`
- **npm:** `npm i -g @bitefoundry/teams`
