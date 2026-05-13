{ config, lib, pkgs, ... }:

{
  # --- DISABLE SWAP ENTIRELY ---
  # Prevents any RAM contents from beign paged to persistent storage
  # This includes tmpfs evidence workspace, browser memory, tool working sets
  swapDevices = lib.mkForce [ ];

  # --- RAM DISK FOR TEMPORARY EVIDENCE HANDLING ---
  # Anything written here disappears on shutdown - no residual evidence on disk
  systemd.mounts = [
    {
      what = "tmpfs";
      where = "/tmp/evidence-workspace";
      type = "tmpfs";
      options = "size=2G,mode=0700,uid=1000,noexec,nosuid,nodev";
      wantedBy = [ "multi-user.target" ];
    }
  ];

  # Ensure the mount point directory exists
  systemd.tmpfiles.rules = [
    "d /tmp/evidence-workspace 0700 investigator users -"
  ];

  # --- CLEAN /tmp on boot ---
  # /tmp lives on disk during operation (Nix builds need the space)
  # but is wiped every boot so nothing perists across sessions
  boot.tmp.cleanOnBoot = true;

  # --- SCREEN LOCK ---
  programs.xss-lock.enable = true;

  environment.systemPackages = with pkgs; [
    i3lock
    xclip
    xsel
  ];

  # --- AUTOMATIC SCREEN LOCK ---
  services.xserver.xautolock = {
    enable = true;
    time = 5;
    locker = "${pkgs.i3lock}/bin/i3lock -c 000000";
    killtime = 10;
    extraOptions = [ "-detectsleep" ];
  };
}
