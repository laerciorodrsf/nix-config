# NixOS & Home Manager Configuration

## Overview
This repository manages a NixOS system (`nixos`) and standalone Home Manager configuration (`laercio@nixos`) using Nix Flakes on `x86_64-linux` (`nixos-26.11` / `release-26.11`).

## Directory Structure
- `flake.nix` / `flake.lock` — Flake entry point defining `nixosConfigurations.nixos` and `homeConfigurations."laercio@nixos"`.
- `configuration.nix` — System-level NixOS configuration (GNOME/GDM, PipeWire, networking, locale/timezone, user `laercio`, system packages).
- `hardware-configuration.nix` — Auto-generated hardware configuration imported by `configuration.nix`.
- `system/` — Modular system-level NixOS configs imported by `configuration.nix` (`nvidia.nix`, `privacy.nix`).
- `home-manager/home.nix` — Main Home Manager entry point for user `laercio`.
- `home-manager/gui/` — GUI application modules (`core.nix`, `vscode.nix`).
- `home-manager/tui/` — Terminal/CLI tool modules (`core.nix`, `dev-tools.nix`, `git.nix`, `ssh.nix`).

## Common Commands
- **Validate flake syntax & outputs:**
  ```bash
  nix flake check
  ```
- **Build NixOS configuration (dry-run / without switching):**
  ```bash
  nixos-rebuild build --flake .#nixos
  ```
- **Apply NixOS configuration:**
  ```bash
  sudo nixos-rebuild switch --flake .#nixos
  ```
- **Build Home Manager configuration (without switching):**
  ```bash
  home-manager build --flake .#laercio@nixos
  ```
- **Apply Home Manager configuration:**
  ```bash
  home-manager switch --flake .#laercio@nixos
  ```

## Conventions & Guidelines
- **Modularity:** Place system-level NixOS modules under `system/` (imported in `configuration.nix`), user-level GUI configs under `home-manager/gui/`, and CLI/TUI configs under `home-manager/tui/` (imported in `home-manager/home.nix`).
- **System vs. User scope:** Keep system services, drivers, networking, and hardware settings in `configuration.nix` / `system/`; prefer `home-manager/` for user packages and dotfiles.
- **Formatting:** Follow 2-space indentation and keep Nix expressions clean and concise (consistent with `alejandra` / `nixfmt` style).
- **Flakes & Git:** Remember that Nix Flakes only see files tracked by Git. Remind the user to `git add` any newly created `.nix` files before building.
- **Commit Messages:** Follow [Conventional Commits](https://www.conventionalcommits.org/) in English using `<type>(<scope>): <short description>` (e.g., `feat(gui): add terminal config`, `fix(tui): fix git alias`, `chore(flake): update inputs`, `docs: update AGENTS.md`). Common types: `feat`, `fix`, `refactor`, `chore`, `docs`. Common scopes: `system`, `home`, `gui`, `tui`, `flake`.

## What to Avoid
- **Do not edit `hardware-configuration.nix`** unless explicitly asked.
- **Do not change `system.stateVersion` or `home.stateVersion`** (`"26.11"`).
- **Do not update `flake.lock`** (`nix flake update`) unless explicitly requested.
- **Do not run `switch` commands** (`nixos-rebuild switch`, `home-manager switch`) without explicit user confirmation; prefer `build` or `nix flake check` for verification.
