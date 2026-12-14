# Security

## What the skill does and does not do

- The skill is instructions and reference files. It ships no executable scripts inside the skill, declares no extra tool permissions and needs no credentials.
- `demo/index.html` runs locally in your browser and makes no network requests.
- Claude may use tools you have already authorized (files, terminal, Figma) while following the instructions. Review permission prompts as usual.
- The installers only write under `.claude/`, download from this repository's releases, and verify a SHA-256 checksum. They never need administrator rights.

## Reporting a problem

Use **Security → Report a vulnerability** on the GitHub repository to report privately. Please do not put secrets or personal data in public issues. Only the latest release is supported.
