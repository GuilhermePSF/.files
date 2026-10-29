{ pkgs, config, ... }:

{
  networking.hostName = "nixos-btw";
  networking.networkmanager.enable = true;
  networking.resolvconf.enable = false;

  services.gvfs.enable = true;
  services.tailscale.enable = true;

  networking.firewall.trustedInterfaces = [ "tailscale0" ];
  networking.firewall.allowedUDPPorts = [ config.services.tailscale.port ];

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "allow-downgrade";
      Domains = [ "~." ];
    };
  };

  services.printing = {
    enable = true;
    drivers = [ pkgs.epson-escpr2 pkgs.epson-escpr ];  # Epson drivers; add pkgs.gutenprint if needed
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

}
