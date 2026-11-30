{
  pkgs,
  lib,
  ...
}: {
  programs.virt-manager.enable = true;
  virtualisation.libvirtd = {
    enable = true;
    qemu.vhostUserPackages = with pkgs; [virtiofsd];
  };
  # virtualisation.spiceUSBRedirection.enable = true;

  environment.systemPackages = [pkgs.quickemu];

  systemd.services.libvirtd.wantedBy = lib.mkForce [];
}
