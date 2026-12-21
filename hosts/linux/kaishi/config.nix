{self, ...}: {
  system.stateVersion = "26.11";
  imports = [
    self.nixosModules.base
    self.nixosModules.desktop
  ];
  cfg = {
    preservation.enable = true;
    system = {
      kernel = {
        type = "latest";
        scx.enable = true;
      };
      nvidia.enable = true;
      greetd.enable = true;
      networkmanager.enable = true;
      fish.enable = true;
      tailscale.enable = true;
      fonts.enable = true;
      gamemode.enable = true;
      pipewire.enable = true;
      xdg.enable = true;
      cursor.enable = true;
      electron.enable = true;
      qt.enable = true;
      bluetooth.enable = true;
      udiskie.enable = true;
      gtk.enable = true;
    };
    programs = {
      ghostty.enable = true;
      codex.enable = true;
      kopuz.enable = true;
      helium.enable = true;
      jdownloader2.enable = true;
      cider.enable = true;
      zathura.enable = true;
      ente.enable = true;
      atuin.enable = true;
      obsidian.enable = true;
      direnv.enable = true;
      bitwarden.enable = true;
      mullvad.enable = true;
      mpv.enable = true;
      zeditor.enable = true;
      obs.enable = true;
      anki.enable = true;
      jellyfin-tui.enable = true;
      lazygit.enable = true;
      loupe.enable = true;
      decibels.enable = true;
      noctalia.enable = true;
      steam.enable = true;
      qbittorrent.enable = true;
      prismlauncher.enable = true;
      heroic.enable = true;
      nixcord.enable = true;
      nvf.enable = true;
      tmux.enable = true;
      fcitx5.enable = true;
      nautilus.enable = true;
      git.enable = true;
      yazi.enable = true;
      btop.enable = true;
      niri = {
        enable = true;
        monitors = {
          "DP-1" = {
            mode = "1920x1080@239.964";
            scale = 1;
            position = "x=0 y=0";
            focusAtStartup = true;
          };
          "HDMI-A-1" = {
            mode = "1920x1080@74.973";
            scale = 1;
            position = "x=-1080 y=-420";
            transform = "90";
            extraConfig = ''
              layout {
                default-column-width { proportion 1.0; }
                preset-window-heights { proportion 0.5; }
              }
            '';
          };
        };
      };
    };
    user = {
      username = "ari";
      email = "ari.eimer@proton.me";
      timeZone = "America/Chicago";
    };
    disko = {
      disk = "/dev/disk/by-id/nvme-ADATA_SX8200PNP_2O042924KCY";
      swapSize = "20G";
    };
  };
}
