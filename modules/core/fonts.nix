{
  pkgs,
  lib,
  ...
}:
let
  inherit (lib) mkDefault;
in
{
  config = {
    fonts = {
      enableDefaultPackages = false;

      fontconfig = {
        subpixel = {
          rgba = mkDefault "rgb";
          lcdfilter = "light";
        };

        hinting.style = "slight";
        antialias = true;
        includeUserConf = false;
        useEmbeddedBitmaps = true;

        enable = true;

        defaultFonts = {
          serif = [
            "Playfair Display"
          ];

          sansSerif = [
            "Outfit"
          ];

          monospace = [
            "BlexMono Nerd Font"
          ];

          emoji = [
            "Noto Color Emoji"
          ];
        };
      };

      packages = with pkgs; [
        nerd-fonts.blex-mono

        (google-fonts.override {
          fonts = [
            "Playfair Display"
            "Outfit"
            "Oswald"
            "Space Grotesk"
            "Inter"
          ];
        })

        noto-fonts
        noto-fonts-color-emoji
        noto-fonts-cjk-sans

        corefonts
        vista-fonts
      ];
    };
  };
}