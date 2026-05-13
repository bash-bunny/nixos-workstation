{ config, lib, pkgs, ... }:

{
  networking = {
    hostName = "forensic-workstation";
    networkmanager.enable = true;

    # Disable IPv6 - reduces attack surface and prevents IPv6 leaks
    # during VPN/tor operations where IPv6 might bypass the tunnel
    enableIPv6 = false;
  };

  # Use encrypted DNS - prevent DNS queries from leaking investigation targets
  networking.nameservers = [ "127.0.0.1" ];

  services.dnscrypt-proxy2 = {
    enable = true;
    settings = {
      listen_addresses = [ "127.0.0.1:53" ];
      ipv6_servers = false;
      require_dnssec = true;
      require_nofilter = true;
      require_nolog = true;

      sources.public-resolvers = {
        urls = [
          "https://raw.githubusercontent.com/DNSCrypt/dnscrypt-resolvers/master/v3/public-resolvers.md"
          "https://download.dnscrypt.info/resolvers-list/v3/public-resolvers.md"
        ];
        cache_file = "public-resolvers.md";
        minisign_key = "RWQf6LRCGA9i53mlYecO4IzT51TGPpvWucNSCh1CBM0QTaLn73Y7GFO3";
      };
    };
  };

# Wireguard VPN - disabled by default
# Uncomment when deploying with a real VPN
#  networking.wg-quick.interfaces.wg-investigation = {
#    autostart = false;    # Manual activation
#    address = [ "VPN_Wireguard_ADDRESS/24" ];
#    privateKeyFile = "/etc/wireguard/private.key";
#
#    peers = [
#      {
#        publicKey = "VPN_Wireguard_PEER_PUBLIC_KEY";
#        endpoint = "VPN_Wireguard_ENDPOINT:51820";
#        allowedIPs = [ "0.0.0.0/0" ];   # Route all traffic through VPN
#        persistentKeepalive = 25;
#      }
#    ];
#
#    # Kill-switch: if VPN goes down, all traffic is blocked
#    postUp = ''
#      ${pkgs.iptables}/bin/iptables -I OUTPUT ! -o wg-investigation -m mark ! --mark $(wg show wg-investigation fwmark) -m addrtype ! --dst-type LOCAL -j REJECT
#    '';
#    preDown = ''
#      ${pkgs.iptables}/bin/iptables -D OUTPUT ! -o wg-investigation -m mark ! --mark $(wg show wg-investigation fwmark) -m addrtype ! --dst-type LOCAL -j REJECT
#    '';
#  };

  # Tor service - for anonymous OSINT operations
  services.tor = {
    enable = true;

    # Disable GeoIP to prevent the Tor client from estimating the locations of Tor nodes it connects to
    enableGeoIP = false;

    # Enable Torsocks for transparent proxying of applications through Tor
    torsocks.enable = true;

    # Enable the Tor client
    client.enable = true;

    settings = {
      SafeLogging = true; # Scrubs sensitive strings from Tor logs
    };
  };
}
