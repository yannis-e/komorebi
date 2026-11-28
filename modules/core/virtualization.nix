{
  lib,
  config,
  pkgs,
  ...
}:

let
  inherit (lib) mkEnableOption mkIf;
in
{
  options.cfg.core.virtualization.enable =
    mkEnableOption "QEMU/KVM virtualization with virt-manager";

  config = mkIf config.cfg.core.virtualization.enable {
    virtualisation.libvirtd = {
      enable = true;

      qemu = {
        package = pkgs.qemu_kvm;
        swtpm.enable = true;
      };
    };

    programs.virt-manager.enable = true;

    users.users.${config.cfg.core.username}.extraGroups = [ "libvirtd" ];

    virtualisation.spiceUSBRedirection.enable = true;
  };
}