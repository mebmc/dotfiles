# AGENTS.md

Guidance for AI coding agents (Codex CLI, Claude Code, etc.) working in this dotfiles repository.

This is a personal dotfiles repository that manages shell configurations, development tools, and system settings using GNU Stow for symlink management. The repository is organized into modular directories, each containing configurations for specific tools or shells.

## Purpose
- Keep agent behavior consistent, safe, and helpful.
- Minimize churn: small, focused diffs that align with the repo’s design.
- Make it easy to validate and restow changes locally or in Docker.

## Repo At A Glance
- Stow-based layout: top-level dirs (e.g., `bash/`, `fish/`, `git/`, `helix/`, `jujutsu/`, `mise/`, `starship/`, `tmux/`, `vim/`, `zsh/`, `linux/`, `macos/`, `terminals/`, `zellij/`) symlink into `$HOME`.
- Common patterns: `<tool>/.config/<tool>/...` or `<tool>/.<tool>`.
- Automation: `taskfile.dist.yml` + `tasks/` provide restow/delete/docker flows; Docker via `Dockerfile` and `docker-bake.hcl`.
- Multi-shell: `bash`, `fish`, `zsh`. Editors: vim/helix/neovim. VCS: git/jujutsu. Prompts: starship. Terminals: tmux/zellij.
- Platform-specific: `linux/` and `macos/` hold OS-specific config.

## How Agents Should Work
- Be concise, direct, and friendly. Prioritize actionable steps.
- Before running multiple related commands, post a one‑sentence preamble explaining the next action.
- Use plans for multi-step or ambiguous tasks; skip for trivial one-offs.
- Prefer minimal, surgical edits; do not reformat unrelated files.
- Never add licenses; never commit secrets; avoid host-specific paths.

## Planning (use when helpful)
- Maintain a short plan with clear steps; one step in progress at a time.
- Use plans for multi-phase changes or when sequencing matters.
- Avoid filler steps; don’t plan actions you cannot perform.

## Editing Files
- Use `apply_patch` to add/update files. Keep diffs focused and consistent with existing style.
- Don’t re-read files you just wrote back out; trust the patch result.
- Don’t commit changes or create branches unless explicitly requested.
- Don’t dump large files into the chat; reference paths instead.

## Shell Usage
- Prefer `rg` to search (`rg`/`rg --files`); fall back to `grep` if missing.
- Read files in chunks (≤250 lines). Output beyond ~10KB/256 lines truncates.
- Group related commands under one short preamble.
- Avoid network access unless explicitly permitted.

## Sandbox & Approvals
- Typical environment here: filesystem `workspace-write`, network `restricted`, approvals `on-request`.
- Ask for escalated permissions only when needed (e.g., networked installs, writing outside workspace, destructive ops).
- Be cautious with destructive actions (`rm`, resets). If the user didn’t ask for it, confirm first.

## Validation & Testing
- Use `task` targets to restow/delete and to exercise Docker flows.
- Prefer targeted checks: validate only what you changed.
- If adding scripts, prefer POSIX sh where possible and run `shellcheck` if available.
- Don’t “fix” unrelated bugs; you may note them for follow-up.

## Final Message Style
- Headers: use when they clarify; keep short (1–3 words) and wrapped as `**Title Case**`.
- Bullets: `- ` with bold keyword + concise description.
- Monospace: wrap commands/paths/identifiers in backticks.
- Structure: group related points; order from general → specific.
- Tone: collaborative, factual, present tense; no filler.
- Don’t: nest deep bullets; output ANSI; over-explain trivial steps.

## Coding Style & Conventions
- Shell: prefer POSIX sh where possible; 2-space indent; keep scripts portable and minimal.
- Names: lowercase tool dir names; mirror upstream defaults (`config.toml`, `.bashrc`).
- OS-specific: changes go under `linux/` or `macos/`; avoid hardcoded host paths.
- Secrets: never commit tokens or machine-specific data; support local overrides.

## Common Commands
- List tasks: `task`
- Restow all: `task restow:all`
- Restow one: `task restow:<name>` (e.g., `task restow:fish`, `task restow:vim`, `task restow:zsh`)
- Delete one: `task delete:<name>` (e.g., `task delete:fish`, `task delete:vim`, `task delete:zsh`)
- Docker: `task docker:bake`, `task docker:run`, `task docker:root`
- Manual stow: `stow --target=$HOME --restow <dir>` / `stow --target=$HOME --delete <dir>`

## Quick Playbooks
- Add or update a config:
  1) Edit files under the appropriate `<tool>/` path using `apply_patch`.
  2) Summarize changes and provide restow command(s).
  3) Optionally suggest Docker validation steps.

- Add a new tool directory:
  1) Create `<tool>/` with `.config/<tool>/…` or `.<tool>` per upstream.
  2) Add minimal, portable defaults; document any OS-specific differences.
  3) Provide `task restow:<tool>` usage in the final message.

## Docker Environment
- Base: Debian Trixie with common dev tools (git, vim, fish, zsh, etc.).
- Runtime manager: Mise with pre-configured tools.
- User setup: mirrors host user for safe testing.

## Related Docs
- Claude Code specifics: see [CLAUDE.md](CLAUDE.md).

## Notes
- If unsure, ask before making destructive or cross-cutting changes.
- Keep diffs tight; avoid drive-by refactors.
- When done, offer to run restow or Docker validation if appropriate.
