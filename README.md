# agent-kit

One source for team role prompts, installed globally for OpenCode and Antigravity.

- `rules/team.md` — shared team conventions, installed as the global rules file for both tools.
- `roles/<role>.md` — tool-agnostic role prompt body (single source; edit here).
- `agents/opencode/<role>.md` — OpenCode frontmatter (mode, permissions).
- `agents/antigravity/<role>.md` — Antigravity frontmatter (name, description, tools, mainAgent, subagent).
- `install.sh` — writes `<frontmatter> + <role body>` into global agent dirs and symlinks the rules file.
- `LICENSE` — MIT.

## Install

```bash
./install.sh
```

Result:

- `~/.config/opencode/AGENTS.md` and `~/.gemini/AGENTS.md` → `rules/team.md` (symlink)
- `~/.config/opencode/agents/{pm,designer,dev,qa,reviewer}.md`
- `~/.gemini/config/agents/{pm,designer,dev,qa,reviewer}.md`

Re-run `./install.sh` after editing roles or frontmatter (generated files are copies, not symlinks).

## Notes

- Models are not set: agents inherit the session/default model.
- Project-level `.opencode/agents/` or `.agents/` in a repo override these globals.
- Antigravity frontmatter and tool names in `agents/antigravity/*.md` follow the published docs (`read_file`, `write_file`, `edit_file`, `run_command`); Antigravity is not installed on this machine, so they were not verified at runtime — adjust if one is rejected.
- Nothing here contains secrets or provider config; keep it that way before pushing to a repo.

## License

MIT — see [LICENSE](LICENSE).
