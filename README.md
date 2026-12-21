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
brew install bitefoundry/tap/workstack
brew install bitefoundry/tap/xlsx
brew install bitefoundry/tap/docx
brew install bitefoundry/tap/pptx
brew install bitefoundry/tap/preview
```

Or install all 14 apps in one command:

```bash
brew install bitefoundry/tap/teams bitefoundry/tap/outlook bitefoundry/tap/onenote bitefoundry/tap/sharepoint bitefoundry/tap/atlassian bitefoundry/tap/notion bitefoundry/tap/obsidian bitefoundry/tap/gdocs bitefoundry/tap/linear bitefoundry/tap/workstack bitefoundry/tap/xlsx bitefoundry/tap/docx bitefoundry/tap/pptx bitefoundry/tap/preview
```

## Formulae

| Formula | Binary(ies) | Latest | Homepage |
| --- | --- | :---: | --- |
| `teams` | `teams` | `0.14.2` | https://bitefoundry.dev/teams |
| `outlook` | `outlook` | `0.9.1` | https://bitefoundry.dev/outlook |
| `onenote` | `onenote` | `0.8.2` | https://bitefoundry.dev/onenote |
| `sharepoint` | `sharepoint`, `bitefoundry-onedrive` | `0.8.2` | https://bitefoundry.dev/sharepoint |
| `atlassian` | `atlassian`, `confluence`, `conf` | `0.12.2` | https://bitefoundry.dev/atlassian |
| `notion` | `notion` | `0.8.2` | https://bitefoundry.dev/notion |
| `obsidian` | `bitefoundry-obsidian` | `0.9.1` | https://bitefoundry.dev/obsidian |
| `gdocs` | `gdocs` | `0.4.2` | https://bitefoundry.dev/gdocs |
| `linear` | `linear` | `0.6.3` | https://bitefoundry.dev/linear |
| `workstack` | `bitefoundry-workstack` | `0.4.2` | https://bitefoundry.dev/workstack |
| `xlsx` | `xlsx` | `0.5.0` | https://bitefoundry.dev/xlsx |
| `docx` | `docx` | `0.18.0` | https://bitefoundry.dev/docx |
| `pptx` | `pptx` | `0.6.1` | https://bitefoundry.dev/pptx |
| `preview` | `preview` | `0.3.0` | https://bitefoundry.dev/preview |

## Other Install Methods

- **Zero-Node curl (macOS / Linux):** `curl -fsSL https://bitefoundry.dev/i | sh -s teams` (or `all`)
- **Zero-Node PowerShell (Windows):** `& ([scriptblock]::Create((irm https://bitefoundry.dev/w))) teams`
- **npm:** `npm i -g @bitefoundry/teams`
