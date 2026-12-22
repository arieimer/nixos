{
  config,
  inputs,
  lib,
  ...
}: let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.cfg.programs.rex;
in {
  imports = [inputs.rex.nixosModules.default];

  options.cfg.programs.rex.enable = mkEnableOption "the shared Rex server";

  config = mkIf cfg.enable {
    services.rex.enable = true;
    cfg.user.extraGroups = ["rex"];
  };
}
