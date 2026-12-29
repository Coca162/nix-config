{ pkgs, lib, ... }:
{
  programs.virt-manager.enable = true;
  virtualisation.libvirtd = {
    enable = true;
    qemu.vhostUserPackages = [ pkgs.virtiofsd ];
  };
  # virtualisation.spiceUSBRedirection.enable = true;

  systemd.services.libvirtd.wantedBy = lib.mkForce [];
}
