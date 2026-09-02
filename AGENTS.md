# Project notes for agents

Deliberate decisions in this repo - do NOT silently revert them:

- This is a Linux port: the flake manages the user config with standalone home-manager (`homeConfigurations."mint"`), and macOS-only files (`configuration.nix`, Homebrew, nix-darwin) have been removed. Keep it that way; do not reintroduce nix-darwin or Homebrew.
- Never commit `.no-mistakes/` validation evidence to this public repo. `.no-mistakes/` is gitignored; if a validation pipeline stages evidence into a branch, drop it before merging.

## Maintaining this file

Keep this file for knowledge useful to almost every future agent session in this project.
Do not repeat what the codebase already shows; point to the authoritative file or command instead.
Prefer rewriting or pruning existing entries over appending new ones.
When updating this file, preserve this bar for all agents and keep entries concise.
