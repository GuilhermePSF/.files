{ config, pkgs, ... }:
{
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;   # also enables dconf, which virt-manager needs

  # Optional but useful
  virtualisation.spiceUSBRedirection.enable = true;   # USB passthrough in SPICE
  virtualisation.libvirtd.qemu.swtpm.enable = true;   # virtual TPM, if you need it

  users.users.gui.extraGroups = [ "libvirtd" "kvm" ];
}
