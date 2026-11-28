{ config, lib, ... }:

{
  options.cfg.services.kanata.enable =
    lib.mkEnableOption "Kanata";

  config = lib.mkIf config.cfg.services.kanata.enable {
    hardware.uinput.enable = true;

    services.udev.extraRules = ''
      KERNEL=="uinput", GROUP="uinput", MODE="0660"
    '';

    services.kanata = {
      enable = true;
      keyboards.default.configFile = ./caps-ctrl.kbd;
    };

    systemd.services.kanata-default.serviceConfig.DynamicUser =
      lib.mkForce false;
  };
}