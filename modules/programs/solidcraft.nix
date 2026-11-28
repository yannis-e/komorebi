{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:

let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.cfg.programs.solidcraft;
in
{
  options.cfg.programs.solidcraft.enable =
    mkEnableOption "SolidCraft";

  config = mkIf cfg.enable {
    environment.systemPackages = [
      inputs.solidcraft.packages.${pkgs.system}.solidcraft
    ];

    hardware.graphics.enable = true;
  };
}
