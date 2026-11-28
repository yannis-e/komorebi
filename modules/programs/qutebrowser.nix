{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.cfg.programs.qutebrowser;
in
{
  options.cfg.programs.qutebrowser.enable = mkEnableOption "Qutebrowser";

  config = mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.qutebrowser
    ];
  };
}