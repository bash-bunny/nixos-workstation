{ config, pkgs, ... }:

{
  imports = [
    ./modules/hardening.nix
    ./modules/tools.nix
    ./modules/network.nix
    ./modules/desktop.nix
    ./modules/browsers.nix
    ./modules/opsec.nix
  ];

  # System
  system.stateVersion = "25.05";

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Minimal user
  users.users.investigator = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    initialPassword = "changeme";
  };

  # Bare minimum to prove life
  environment.systemPackages = with pkgs; [
    vim
    git
  ];

  # Network
  networking.hostName = "forensic-workstation";
  networking.networkmanager.enable = true;
}
