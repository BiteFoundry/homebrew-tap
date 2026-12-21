#!/usr/bin/env node
/**
 * Syncs all 14 BiteFoundry Homebrew Formulae from the latest official GitHub Releases + SHA256SUMS.txt.
 * Uses only public GitHub Release endpoints — zero cross-repo PATs needed!
 */

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const FORMULA_DIR = path.resolve(__dirname, "..", "Formula");

const APPS = [
  {
    id: "teams",
    className: "Teams",
    binPrefix: "teams",
    desc: "Ultra-fast Microsoft Teams terminal client & AI agent toolkit (TUI, CLI, HTTP, 16 MCP tools)",
    installBlock: `    bin.install "teams"`,
    testBin: "teams",
  },
  {
    id: "outlook",
    className: "Outlook",
    binPrefix: "outlook",
    desc: "Microsoft Outlook terminal client & AI agent toolkit — Mail, Calendar, Tasks & Contacts (TUI, CLI, HTTP, 26 MCP tools)",
    installBlock: `    bin.install "outlook"`,
    testBin: "outlook",
  },
  {
    id: "onenote",
    className: "Onenote",
    binPrefix: "onenote",
    desc: "Microsoft OneNote terminal client & AI agent toolkit — WYSIWYG TUI, CLI, HTTP & 18 MCP tools",
    installBlock: `    bin.install "onenote"`,
    testBin: "onenote",
  },
  {
    id: "sharepoint",
    className: "Sharepoint",
    binPrefix: "sharepoint",
    desc: "Unified Microsoft SharePoint & OneDrive terminal client & AI agent toolkit (TUI, CLI, HTTP, 20 MCP tools)",
    installBlock: `    bin.install "sharepoint"\n    bin.install "bitefoundry-onedrive" if File.exist?("bitefoundry-onedrive")`,
    testBin: "sharepoint",
  },
  {
    id: "atlassian",
    className: "Atlassian",
    binPrefix: "atlassian",
    desc: "Unified Atlassian Jira & Confluence terminal client & AI agent toolkit (TUI, CLI, HTTP, 37 MCP tools)",
    installBlock: `    bin.install "atlassian"\n    bin.install_symlink "atlassian" => "confluence"\n    bin.install_symlink "atlassian" => "conf"`,
    testBin: "atlassian",
  },
  {
    id: "notion",
    className: "Notion",
    binPrefix: "notion",
    desc: "Notion terminal client & AI agent toolkit — Pages, Block-Live WYSIWYG, Databases & 22 MCP tools",
    installBlock: `    bin.install "notion"`,
    testBin: "notion",
  },
  {
    id: "obsidian",
    className: "Obsidian",
    binPrefix: "bitefoundry-obsidian",
    desc: "Obsidian-native terminal workspace, Braille knowledge graph & AI agent toolkit (TUI, CLI, HTTP, 21 MCP tools)",
    installBlock: `    bin.install "bitefoundry-obsidian"`,
    testBin: "bitefoundry-obsidian",
  },
  {
    id: "gdocs",
    repo: "google",
    className: "Gdocs",
    binPrefix: "gdocs",
    desc: "Fast Google Docs & Drive terminal client & AI agent toolkit (TUI, CLI, HTTP, 11 MCP tools)",
    installBlock: `    bin.install "gdocs"`,
    testBin: "gdocs",
  },
  {
    id: "linear",
    className: "Linear",
    binPrefix: "linear",
    desc: "Fast, local-first Linear terminal client & AI agent toolkit (TUI, CLI, HTTP, 61 MCP tools)",
    installBlock: `    bin.install "linear"`,
    testBin: "linear",
  },
  {
    id: "workstack",
    className: "Workstack",
    binPrefix: "bitefoundry-workstack",
    desc: "Personal work app multiplexer — Focus, Board, Unified Plugin Inbox, Review, OKRs & 21 MCP tools",
    installBlock: `    bin.install "bitefoundry-workstack"`,
    testBin: "bitefoundry-workstack",
  },
  {
    id: "xlsx",
    className: "Xlsx",
    binPrefix: "xlsx",
    desc: "Local-first OOXML (.xlsx/.xlsm) terminal spreadsheet workspace with IronCalc engine (TUI, CLI, HTTP, 43 MCP tools)",
    installBlock: `    bin.install "xlsx"`,
    testBin: "xlsx",
  },
  {
    id: "docx",
    className: "Docx",
    binPrefix: "docx",
    desc: "Local-first OOXML (.docx/.docm) WYSIWYG pixel-canvas document editor & AI toolkit (TUI, CLI, HTTP, 58 MCP tools)",
    installBlock: `    bin.install "docx"`,
    testBin: "docx",
  },
  {
    id: "pptx",
    className: "Pptx",
    binPrefix: "pptx",
    desc: "Local-first OOXML (.pptx/.pptm) terminal slide studio & AI toolkit (TUI, CLI, HTTP, 37 MCP tools)",
    installBlock: `    bin.install "pptx"`,
    testBin: "pptx",
  },
  {
    id: "preview",
    className: "Preview",
    binPrefix: "preview",
    desc: "Terminal previewer for PDF, HTML, Markdown, Office, SVG, images & code (TUI, CLI, 5 read-only stdio MCP tools)",
    installBlock: `    bin.install "preview"`,
    testBin: "preview",
  },
];

const headers = { "User-Agent": "BiteFoundry-Homebrew-Sync" };
if (process.env.GITHUB_TOKEN) {
  headers.Authorization = `Bearer ${process.env.GITHUB_TOKEN}`;
}

async function fetchLatestTag(repo) {
  const res = await fetch(`https://api.github.com/repos/BiteFoundry/${repo}/releases/latest`, { headers });
  if (!res.ok) throw new Error(`Failed latest release for ${repo}: HTTP ${res.status}`);
  const data = await res.json();
  return String(data.tag_name).replace(/^v/, "");
}

async function fetchSums(repo, ver) {
  const url = `https://github.com/BiteFoundry/${repo}/releases/download/v${ver}/SHA256SUMS.txt`;
  const res = await fetch(url, { headers });
  if (!res.ok) throw new Error(`Failed SHA256SUMS for ${repo} v${ver}: HTTP ${res.status}`);
  const text = await res.text();
  const map = new Map();
  for (const line of text.split(/\r?\n/)) {
    const m = line.trim().match(/^([0-9a-fA-F]{64})\s+(.+)$/);
    if (m) map.set(m[2].trim(), m[1].toLowerCase());
  }
  return map;
}

function renderFormula(app, ver, sums) {
  const repo = app.repo ?? app.id;
  const homepage = app.homepage ?? `https://bitefoundry.dev/${app.id}`;
  const asset = (triple) => `${app.binPrefix}-${ver}-${triple}.tar.gz`;
  const sha = (triple) => {
    const v = sums.get(asset(triple));
    if (!v) throw new Error(`Missing SHA256 for ${asset(triple)}`);
    return v;
  };
  const base = `https://github.com/BiteFoundry/${repo}/releases/download/v${ver}`;
  return `class ${app.className} < Formula
  desc "${app.desc}"
  homepage "${homepage}"
  version "${ver}"
  license "MIT"

  on_macos do
    on_arm do
      url "${base}/${asset("aarch64-apple-darwin")}"
      sha256 "${sha("aarch64-apple-darwin")}"
    end
    on_intel do
      url "${base}/${asset("x86_64-apple-darwin")}"
      sha256 "${sha("x86_64-apple-darwin")}"
    end
  end

  on_linux do
    on_arm do
      url "${base}/${asset("aarch64-unknown-linux-gnu")}"
      sha256 "${sha("aarch64-unknown-linux-gnu")}"
    end
    on_intel do
      url "${base}/${asset("x86_64-unknown-linux-gnu")}"
      sha256 "${sha("x86_64-unknown-linux-gnu")}"
    end
  end

  def install
${app.installBlock}
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/${app.testBin} --version")
  end
end
`;
}

let updated = 0;
for (const app of APPS) {
  const repo = app.repo ?? app.id;
  const ver = await fetchLatestTag(repo);
  const sums = await fetchSums(repo, ver);
  const content = renderFormula(app, ver, sums);
  const target = path.join(FORMULA_DIR, `${app.id}.rb`);
  const prev = fs.existsSync(target) ? fs.readFileSync(target, "utf8").replace(/\r\n/g, "\n") : "";
  if (prev !== content) {
    fs.writeFileSync(target, content, "utf8");
    console.log(`Updated Formula/${app.id}.rb -> v${ver}`);
    updated++;
  } else {
    console.log(`Up-to-date: Formula/${app.id}.rb (v${ver})`);
  }
}
console.log(`Sync complete (${updated} updated).`);
