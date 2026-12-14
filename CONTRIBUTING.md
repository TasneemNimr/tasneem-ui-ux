# Contributing

Bug reports, installation problems and suggestions are welcome as [GitHub issues](https://github.com/TasneemNimr/tasneem-ui-ux/issues). Include your operating system, Claude surface (web or Claude Code version) and the steps to reproduce.

This project is **not open source** (see [LICENSE](LICENSE)). Please open an issue before preparing any change; pull requests are accepted only by prior agreement, and by submitting one you allow the author to use it in the project.

## Releasing (maintainer)

1. Edit the skill in `plugins/tasneem-ui-ux/skills/tasneem-ui-ux/` (the only source).
2. Set the new version in `plugin.json` and in `SKILL.md` (`metadata.version`), and add a `## [x.y.z]` section to `CHANGELOG.md`.
3. Run `python scripts/validate.py` (needs PyYAML), then commit and push.
4. `git tag vX.Y.Z && git push origin vX.Y.Z`. The Release workflow validates, builds and publishes.
