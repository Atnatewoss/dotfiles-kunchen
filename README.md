# dotfiles

My personal Linux Mint setup, managed with home-manager.
One repo, one command, and a fresh Linux box ends up configured the same way every time.

This is a port of [kunchenguid/dotfiles](https://github.com/kunchenguid/dotfiles)
from macOS (nix-darwin + Homebrew) to Linux Mint (standalone home-manager).

## What you get

Running the switch builds:

- Nix user packages (ripgrep, fd, fzf, jq, lazygit, Neovim, Hack Nerd Font, zsh, WezTerm, Claude Code, Codex, herdr)
- Shell (zsh, aliases, starship prompt)
- Editor (Neovim config with the rose-pine moon theme)
- Terminal (WezTerm config with the rose-pine moon theme and dimmed unfocused windows)
- Agent configs (Claude, Codex, opencode all share one `home/AGENTS.md`)

## Prerequisites

- Linux x86_64 (tested on Linux Mint 22.x).
- Nix installed (e.g. [Determinate Nix](https://install.determinate.systems/nix)).

## Fresh-machine setup

On a brand new Linux box, from a bare clone of this repo:

```sh
git clone https://github.com/Atnatewoss/dotfiles.git
cd dotfiles
```

Before you run it: review "Make it yours" below. Change the username or host
label if needed. `bootstrap.sh` applies the config to your machine, so do this first.

```sh
./bootstrap.sh
```

`bootstrap.sh` does five things, in order:

1. Installs `zsh` (via apt), if it isn't already installed.
2. Symlinks this repo to `~/.dotfiles`. This has to happen before the first
   build, because `home.nix` points at config files through `~/.dotfiles`.
3. Checks the `user` configured in `flake.nix` against your actual Linux
   username, and offers to fix it for you if they differ.
4. Sets `zsh` as your login shell.
5. Runs the first home-manager switch by evaluating the flake's
   `homeConfigurations.mint.activationPackage`.

### Validate without applying

Once Nix is installed, you can check that the config builds without touching
your system - handy when you have edited something:

```sh
nix flake check --no-build
nix build .#homeConfigurations.mint.activationPackage --dry-run
```

## Daily use

Edit the config files in place, then apply:

```sh
./rebuild.sh
```

That's it. No separate build-and-copy step.

## Make it yours

- **Username**: change the single `user = "atnatewos"` line in `flake.nix`
  (or let `bootstrap.sh` rewrite it for you). Everything else is threaded from
  that one variable.
- **Host label** `"mint"`, in two places: `flake.nix` (the
  `homeConfigurations."mint"` name) and `rebuild.sh`/`bootstrap.sh` (the
  `#mint` at the end of the flake reference). Both have to match.

**Git identity:** this config deliberately does not set your git name or email.
Git will stop your first commit and tell you to set them (`git config --global user.name "Your Name"` and `git config --global user.email you@example.com`).
If you'd rather manage that declaratively, add this back to `home.nix` with your own identity:

```nix
programs.git = {
  enable = true;
  settings.user = {
    name = "Your Name";
    email = "you@example.com";
  };
};
```

**Heads-up:**

- `home/AGENTS.md` is currently a placeholder. It gets symlinked into Claude,
  Codex, and opencode - put your own agent policies there.
- The `cc` and `co` shell aliases in `home.nix` are high-agency shortcuts:
  `claude --dangerously-skip-permissions` and `codex --full-auto`.
  They're convenient, but know what they do before you use them.

## Repo tour

- `flake.nix` - the entry point. Wires up nixpkgs and home-manager, declares
  the `mint` machine, and pulls in herdr from its own flake.
- `home.nix` - user-level config: shell, packages, prompt, and the symlinks
  described below.
- `bootstrap.sh` - first-time setup (zsh, `~/.dotfiles` symlink, username
  check, login shell, first switch).
- `rebuild.sh` - re-applies the config after the first switch. Run this every
  time you make a change.
- `home/` - the actual config files that get symlinked into place (Neovim,
  WezTerm, herdr, Claude settings, the shared `AGENTS.md`).

## How the symlinks work

The files under `home/` are the real files - editing them here is editing your
live config, no rebuild needed to see the change in your editor. `home.nix`
uses `mkOutOfStoreSymlink` to point paths like `~/.config/nvim` straight at
`home/.config/nvim` in this repo, so the two never drift out of sync. You only
run `./rebuild.sh` when you change something that isn't just a symlinked file,
like a package list or a shell setting.

## Notes

- The first time you launch `nvim`, it bootstraps [lazy.nvim](https://github.com/folke/lazy.nvim)
  by cloning plugins from GitHub. That needs network access once; after that
  it's offline. Neovim and WezTerm both use the rose-pine moon theme.
- `herdr` is built from source on the first switch (it isn't in nixpkgs), so
  the first `bootstrap.sh` can take a few minutes.
- `claude-code` comes from nixpkgs; if it misbehaves, swap it for the
  community `sadjow/claude-code-nix` flake or Anthropic's official installer.

## License

This repo is licensed under MIT No Attribution. See `LICENSE`.
