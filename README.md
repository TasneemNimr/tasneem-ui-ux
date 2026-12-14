**English** · [العربية](README.ar.md)

![Tasneem UI UX](docs/cover.svg)

# Tasneem UI UX

**A personal design DNA for Claude: distinctive, accessible, bilingual UI/UX instead of the generic AI look.**

[![Latest release](https://img.shields.io/github/v/release/TasneemNimr/tasneem-ui-ux?label=release)](https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest)
[![Validate](https://github.com/TasneemNimr/tasneem-ui-ux/actions/workflows/validate.yml/badge.svg)](https://github.com/TasneemNimr/tasneem-ui-ux/actions/workflows/validate.yml)
![Claude skill](https://img.shields.io/badge/Claude-Agent%20Skill-175c58)
[![License](https://img.shields.io/badge/license-All%20rights%20reserved-b64e2c)](LICENSE)
[![Stars](https://img.shields.io/github/stars/TasneemNimr/tasneem-ui-ux?style=flat)](https://github.com/TasneemNimr/tasneem-ui-ux/stargazers)

### [⬇ Download the latest skill ZIP](https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest/download/tasneem-ui-ux.zip)

## What it does

Tasneem UI UX is an [Agent Skill](https://agentskills.io/) that gives Claude a consistent design approach without forcing a fixed palette or layout. It is built on six principles: **Rhythmic Structure, Quiet Hierarchy, Soft Precision, Tactile Pulse, Narrative Layers, Native Flow**.

- UI design and redesign for web and mobile, including Figma workflows
- UX audits with P0/P1/P2 priorities and a 100-point heuristic rubric
- Design systems, component specifications and CSS/JSON design tokens
- Purposeful motion with reduced-motion alternatives
- Native Arabic and English (RTL/LTR)
- Front-end handoff and case studies
- An offline interactive demo (`demo/index.html` inside the skill)

Version 1.0 is a working hypothesis: visual defaults are provisional, and no user research or recognition testing is claimed.

## Supported environments

| Where | How | Status |
|---|---|---|
| Claude Code (CLI and VS Code extension) | Plugin, or script | Plugin install and skill run tested with Claude Code 2.1.335 on Windows. Installer tested on Windows, Linux and macOS in CI |
| Claude on the web and desktop | Upload the ZIP | Package follows Anthropic's documented layout; upload in the web interface has not been tested by the author yet |
| Other Agent Skills tools | Copy the folder | Not tested |

Requirements: a Claude account with Skills available. No API keys, packages or network access are needed by the skill. Editing Figma or a codebase needs the matching tools and permissions.

## Install on Claude (web or desktop)

1. [Download `tasneem-ui-ux.zip`](https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest/download/tasneem-ui-ux.zip). **Do not unzip it.**
2. In Claude, open **Settings → Capabilities** and turn on **Code execution and file creation** (it may be called "Create and edit files").
3. Open **Customize → Skills**, click **+**, then **Create skill → Upload a skill**, and choose the ZIP.
4. Make sure the skill is switched on, start a new chat and ask: *"Use Tasneem UI UX to design onboarding for a learning app."*

Claude's menus change over time. If you don't see these options, follow [Anthropic's current guide](https://support.claude.com/en/articles/12512180-use-skills-in-claude). Team and Enterprise accounts may need an owner to enable Skills.

## Install in Claude Code (including VS Code)

Choose **one** of the two methods.

### Method A: plugin (recommended, easy updates)

In a Claude Code terminal session:

```text
/plugin marketplace add TasneemNimr/tasneem-ui-ux
/plugin install tasneem-ui-ux@tasneem-skills
```

Or from any terminal:

```bash
claude plugin marketplace add TasneemNimr/tasneem-ui-ux
claude plugin install tasneem-ui-ux@tasneem-skills
```

In the VS Code extension, type `/plugins`, add `TasneemNimr/tasneem-ui-ux` as a marketplace, install the plugin, then restart the session. To install for one project only, add `--scope project` to the terminal install command.

Run it with `/tasneem-ui-ux:tasneem-ui-ux`.

### Method B: standalone skill (short command `/tasneem-ui-ux`)

**Windows (PowerShell):**

```powershell
Invoke-WebRequest https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest/download/install.ps1 -OutFile install.ps1
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

`-ExecutionPolicy Bypass` applies to that one run only; it does not change your system settings. You can read the script before running it.

**macOS / Linux** (needs `curl` and `unzip`):

```bash
curl -fsSLO https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest/download/install.sh
bash install.sh
```

| Goal | Windows | macOS / Linux |
|---|---|---|
| Personal install (`~/.claude/skills/tasneem-ui-ux/`) | `.\install.ps1` | `bash install.sh` |
| Project install (`.claude/skills/tasneem-ui-ux/`) | `.\install.ps1 -Project C:\path\to\project` | `bash install.sh --project /path/to/project` |
| A specific version | `.\install.ps1 -Version 1.0.0` | `bash install.sh --version 1.0.0` |

**Manual install:** unzip the download into `~/.claude/skills/` (on Windows `%USERPROFILE%\.claude\skills\`), so that `.../skills/tasneem-ui-ux/SKILL.md` exists.

## Quick start and examples

Start a new session, then describe your task. Claude can activate the skill by itself, or you can call it by name.

```text
/tasneem-ui-ux Design a patient appointment booking flow with confirmation and error states.
/tasneem-ui-ux Redesign this login page. Keep the colors, font and identity; add considered motion.
/tasneem-ui-ux Audit my dashboard and fix what can be fixed.
/tasneem-ui-ux صمم لي onboarding لتطبيق تعليمي عربي
```

(With the plugin, use `/tasneem-ui-ux:tasneem-ui-ux`.)

### Real example output

Prompt: *"Audit this sign-in screen: placeholders instead of labels, a light gray #AAAAAA button with white text, errors shown only by a red border, no password recovery."*

Excerpt from an actual Claude Code run (outputs vary between runs):

> **Skill files read:** `workflows/audit.md`, `evaluations/design-rubric.md`, `evaluations/dna-checklist.md`, `references/accessibility.md`
>
> **P0** 2. Button contrast. White on #AAAAAA is about 2.3:1. WCAG needs at least 4.5:1 for text. **Fix:** use a dark or brand fill with at least 4.5:1 contrast, at least 44px tall, with visible hover, pressed and focus states.
>
> **Not assessed:** motion, RTL/LTR, responsive behavior and the rest of the rubric.

## Good to know

The skill was written around its author. It may address you as **Tasneem** and default to **Arabic**. Just tell Claude your name and preferred language.

## Update

| Installed with | Update |
|---|---|
| Plugin | `claude plugin marketplace update tasneem-skills` then `claude plugin update tasneem-ui-ux@tasneem-skills`, and restart the session. Auto-update is off by default for third-party marketplaces; you can enable it in `/plugin` → Marketplaces |
| Script | Download and run the installer again |
| Web | Download the new ZIP and replace the skill |

## Uninstall

| Installed with | Uninstall |
|---|---|
| Plugin | `claude plugin uninstall tasneem-ui-ux@tasneem-skills` then, if you like, `claude plugin marketplace remove tasneem-skills` |
| Script | `.\install.ps1 -Uninstall` or `bash install.sh --uninstall` (add `-Project` / `--project` for project installs) |
| Web | Remove it under **Customize → Skills** |

The installers never silently overwrite a copy you changed. With `-Force` / `--force`, your copy is first moved to `.claude/skill-backups/`.

## Troubleshooting

| Problem | Try |
|---|---|
| Command not listed | Start a new session. Check the path ends in `skills/tasneem-ui-ux/SKILL.md`, not a doubled folder |
| `/tasneem-ui-ux` not found after plugin install | Use `/tasneem-ui-ux:tasneem-ui-ux` |
| Upload rejected | Upload the original ZIP without re-compressing it |
| Skill does not activate by itself | Name it: "Use Tasneem UI UX to…" |
| "has local changes" from the installer | Your copy was edited or installed manually. Re-run with `--force` / `-Force`; a backup is kept |

Still stuck? [Open an issue](https://github.com/TasneemNimr/tasneem-ui-ux/issues).

## Security and privacy

The skill contains instructions and reference files only, with no executable scripts and no extra tool permissions. It uses your own Claude account; the author receives nothing. See [SECURITY.md](SECURITY.md). Verify downloads with `SHA256SUMS.txt` from the release.

## Author and license

Created by **Tasneem** ([@TasneemNimr](https://github.com/TasneemNimr)).

Copyright © 2026 Tasneem. **All rights reserved.** You may download and install the skill for personal, non-commercial use. Modification, redistribution and commercial use need written permission. See [LICENSE](LICENSE).

[Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md)
