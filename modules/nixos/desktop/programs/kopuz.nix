{
  config,
  pkgs,
  lib,
  ...
}: let
  inherit (lib) mkEnableOption mkIf mkOption optional versionOlder;
  cfg = config.cfg.programs.kopuz;
  toml = pkgs.formats.toml {};
in {
  options.cfg.programs.kopuz = {
    enable = mkEnableOption "kopuz";
    settings = mkOption {
      type = toml.type;
      default = {};
      example = {
        theme = "gruvbox";
        equalizer.enabled = true;
      };
      description = "Declarative settings for Kopuz 0.15.0 and later. An empty set leaves settings management to Kopuz.";
    };
  };
  config = mkIf cfg.enable {
    warnings =
      optional (cfg.settings != {} && versionOlder pkgs.kopuz.version "0.15.0")
      "cfg.programs.kopuz.settings requires Kopuz 0.15.0 or later. Nixpkgs provides ${pkgs.kopuz.version}.";
    cfg.preservation.homeDirectories = [
      ".config/kopuz"
      ".cache/kopuz"
    ];
    hj = {
      packages = [pkgs.kopuz];
      xdg.config.files = mkIf (cfg.settings != {}) {
        "kopuz/settings.toml".source = toml.generate "kopuz-settings.toml" cfg.settings;
      };
    };
  };
}
