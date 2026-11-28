{
  config,
  lib,
  inputs,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.cfg.programs.artcraft;
in
{
  options.cfg.programs.artcraft.enable = mkEnableOption "ArtCraft";

  imports = [
    inputs.artcraft.nixosModules.default
  ];

  config = mkIf cfg.enable {
    programs.artcraft = {
      enable = true;
      apps = [
        "photocraft"
        "vectorcraft"
        "pdfcraft"
        "lightcraft"
        "soundcraft"
        "cadcraft"
        "designcraft"
        "wordcraft"
        "effectcraft"
      ];
    };

    hardware.graphics.enable = true;
  };
}