{self, ...}: {
  system.stateVersion = "26.11";
  imports = [
    self.nixosModules.base
    self.nixosModules.server
  ];
  cfg = {
    system = {
      fish.enable = true;
      tailscale.enable = true;
      caddy.enable = true;
    };
    programs = {
      syncthing.enable = true;
    };
    user = {
      username = "ari";
      timeZone = "America/Chicago";
    };
    disko = {
      disk = "/dev/disk/by-id/ata-256GB_SSD_CM53CBH2606858";
      swapSize = "10G";
    };
  };
}
