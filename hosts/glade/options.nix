{
  cfg = {
    core = {
      username = "yannis";
      kernel.type = "latest";
      isLaptop = true;
      keyLayout = "de";

      limine = {
        timeout = 0;
        bootWin = false;
      };

      networkmanager.enable = true;
      zram.enable = true;

      tmpfs = {
        enable = true;
        size = "25%";
      };
      virtualization.enable = true;
    };

    hardware = {
      amdgpu.enable = true;

      nvidia = {
        enable = true;

        prime = {
          enable = true;
          amdgpuBusId = "PCI:6:0:0";
          nvidiaBusId = "PCI:1:0:0";
        };
      };

      bluetooth.enable = true;
      scanning.enable = true;
      opentabletdriver.enable = true;
    };

    security = {
      sops.enable = true;
    };

    services = {
      pipewire = {
        enable = true;

        rnnoise = {
          enable = true;
          vadThreshold = 97;
          vadGracePeriod = 50;
          retroactiveVadGrace = 0;
        };
      };

      printing.enable = true;
      qnap.enable = true;

      cliphist.enable = true;
      dunst.enable = true;
      mate-polkit.enable = true;
      libvirt.enable = true;
      sddm.enable = true;

      mpd = {
        enable = true;
        notification.enable = true;
      };

      hyprpaper.enable = true;
      hyprsunset.enable = true;
      upower.enable = true;
      hypridle.enable = true;
      kanata.enable = true;
    };

    programs = {
      smoothScroll.enable = false;

      hyprland = {
        enable = true;
        withUWSM = true;
        cursor = "Bibata-Original-Ice";
      };
      hyprlock.enable = true;

      ncmpcpp.enable = true;
      fuzzel.enable = true;
      codium.enable = true;
      foot.enable = true;
      chromium.enable = true;
      nh.enable = true;

      git = {
        enable = true;
        name = "yannis";
        email = "yannis.estermann@outlook.com";
      };

      zsh.enable = true;
      librewolf.enable = true;
      zoxide.enable = true;

      fastfetch = {
        enable = true;
        shellIntegration = false;
      };

      bottom.enable = true;
      mpv.enable = true;
      prismlauncher.enable = true;
      thunar.enable = true;
      steam.enable = true;
      mangohud.enable = true;

      proton-ge = {
        enable = true;
        nativeWayland = true;
      };

      thunderbird = {
        enable = true;
        defaultClient = true;
      };

      localsend.enable = true;
      waybar.enable = false;
      nicotine-plus.enable = true;
      platformio.enable = true;
      emacs.enable = true;

      quickshell.enable = true;
      latex.enable = true;
      artcraft.enable = true;
      qutebrowser.enable = true;
      solidcraft.enable = true;
    };
  };
}
