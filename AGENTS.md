# Repository Guidelines

## Project Structure & Module Organization

This flake-parts repository manages NixOS and nix-darwin against nixpkgs unstable. Host definitions live in `hosts/linux/<hostname>/` and `hosts/darwin/<hostname>/`. Keep machine-specific settings in the host definition and hardware settings in `hardware.nix`.

Put NixOS modules under `modules/nixos/{base,desktop,server}/`, grouped into `programs/` or `system/`. Put Darwin modules in `modules/darwin/base/` and cross-platform definitions in `modules/common/`. The platform module groups recursively discover `.nix` files and skip filenames beginning with `_`. Add local package expressions under `pkgs/packages/`. README artwork lives in `.github/assets/`.

## Build, Test & Development

- `nix fmt` runs the treefmt configuration in `fmt.nix`, which enables Alejandra, deadnix, and statix.
- `nix flake check --no-build` evaluates the flake and its checks. Use `nix flake check` to build the checks for the current system.
- `nix eval --raw .#nixosConfigurations.aomori.config.system.build.toplevel.drvPath` evaluates Aomori without building or activating it.
- `nix build .#nixosConfigurations.aomori.config.system.build.toplevel` builds the Linux configuration. On Darwin, use `nix build .#darwinConfigurations.saitama.system`. Use a compatible builder for the target platform.

There is no standalone test suite or coverage target. Evaluate each affected host and build when a change affects a package or a generated configuration. Add new source files to Git before evaluating the Git-backed flake so Nix can see them.

## Coding Style & Naming

Use two-space indentation and follow Alejandra's output. Name modules after their service or program, such as `tailscale.nix`. Follow neighboring modules when defining `cfg.programs.<name>` or `cfg.system.<name>` options and use `lib.mkIf` to gate optional configuration.

## Commits & Pull Requests

Use short, scoped subjects such as `flake: bump inputs` or `heroic: preserve umu`. Describe the affected hosts, configuration changes, and verification in the pull request. Link a related issue when one exists and include screenshots for visible desktop changes when they help review.

## Secrets

Keep secrets encrypted with SOPS. Follow `.sops.yaml` and keep plaintext credentials and age private keys out of Git.
