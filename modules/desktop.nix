{ config, lib, pkgs, ... }:

{
  # Xorg display server
  services.xserver = {
    enable = true;

    # XFCE desktop environment
    desktopManager.xfce.enable = true;

    # LightDM login manager - simple, lightweight
    displayManager.lightdm = {
      enable = true;
      greeters.gtk = {
        enable = true;
      };
    };
  };

  # Audio - PipeWire for modern audio handling
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Fonts
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-emoji
    liberation_ttf
    dejavu_fonts
  ];

  # Terminal emulator
  environment.systemPackages = with pkgs; [
    xfce.xfce4-terminal
    xfce.xfce4-whiskermenu-plugin   # application launcher
    xfce.thunar-volman              # removable media management
  ];

  # Disable unnecessary XFCE services to reduce attack surface
  programs.xfconf.enable = true;

  # Thumbnail generation - security risk
  # Disabled by default
  services.tumbler.enable = lib.mkForce false;
}
