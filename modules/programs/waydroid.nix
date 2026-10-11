{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkEnableOption;
  cfg = config.cfg.programs.waydroid;
in
{
  options.cfg.programs.waydroid = { enable = mkEnableOption "waydroid"; };

  config = lib.mkIf cfg.enable {
      virtualisation.waydroid.enable = true;
      # Newer kernel versions may need
      virtualisation.waydroid.package = pkgs.waydroid-nftables;

      # Enable clipboard sharing
      environment.systemPackages = [ pkgs.wl-clipboard ];
  };
}