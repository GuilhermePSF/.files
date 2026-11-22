{ my, pkgs, ... }:
{
  # --- KVM / QEMU / libvirt ---
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true; # also enables dconf, which virt-manager needs
  virtualisation.spiceUSBRedirection.enable = true; # USB passthrough in SPICE
  virtualisation.libvirtd.qemu.swtpm.enable = true; # virtual TPM
  programs.dconf.enable = true;

  # --- Docker ---
  virtualisation.docker.enable = true;
  virtualisation.docker.package = pkgs.docker_29;

  # --- Packet Capture ---
  programs.wireshark.enable = true;
  programs.wireshark.package = pkgs.wireshark;

  users.users.${my.username}.extraGroups = [
    "libvirtd"
    "kvm"
  ];
}
