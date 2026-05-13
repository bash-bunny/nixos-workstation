{ config, lib, pkgs, ... }:

{
  # Hardened Kernel
  boot.kernelPackages = pkgs.linuxPackages_hardened;

  # Lock Kernel Modules
  security.lockKernelModules = false;

  boot.kernel.sysctl = {
    # Restrict kernel pointers in /proc -- prevents leaking kernel addresses
    "kernel.kptr_restrict" = 2;

    # Disable kernel log access for unprivileges users
    "kernel.dmesg_restrict" = 1;

    # Restrict eBPF to root only -- eBPF is a common privilege escalation vector
    "kernel.unprivileged_bpf_disabled" = 1;

    # Disable unprivileged user namespaces -- used in sandbox escapes
    "kernel.unpivileged_userns_clone" = 0;

    # Restrict ptrace to parent processes only -- prevents debugging other user's processes
    "kernel.yama.ptrace_scope" = 2;

    # Network hardening
    "net.ipv4.conf.all.rp_filter" = 1;    # Strict reverse path filtering
    "net.ipv4.conf.default.rp_filter" = 1;
    "net.ipv4.conf.all.accept_redirects" = 0;   # Ignore ICMP redirects (MiTM prevention)
    "net.ipv4.conf.default.accept_redirects" = 0;
    "net.ipv6.conf.all.accept_redirects" = 0;
    "net.ipv6.conf.default.accept_redirects" = 0;
    "net.ipv4.conf.all.send_redirects" = 0;   # Don't send ICMP redirects
    "net.ipv4.conf.default.send_redirects" = 0;
    "net.ipv4.conf.all.accept_source_route" = 0;  # Reject source-routed packets
    "net.ipv6.conf.all.accept_source_route" = 0;
    "net.ipv4.icmp_echo_ignore_broadcasts" = 1;   # Ignore broadcast pings (smurf prevention)
    "net.ipv4.tcp_syncookies" = 1;    # SYN flood protection
    "net.ipv4.tcp_timestamps" = 0;    # Disable TCP timestamps (fingerprint protection)
  };

  # Firewall configuration
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ ];    # Nothing allowed by default
    allowedUDPPorts = [ ];
    allowPing = false;
    logRefusedConnections = true;
  };

  # AppArmor mandatory access control
  security.apparmor.enable = true;

  # Disable core dumps -- forensic workstation should not dump memory to disk
  security.pam.loginLimits = [
    { domain = "*"; type = "hard"; item = "core"; value = "0"; }
  ];

  # Restrict su to wheel group
  security.pam.services.su.requireWheel = true;

  # Sudo requires password, no passwordless sudo
  security.sudo.wheelNeedsPassword = true;

  # Hardening SSH service
  services.openssh = {
    enable = false;   # Disable by default
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
      X11Forwarding = false;
      MaxAuthTries = 3;
    };
  };

  # Audit Logging
  security.auditd.enable = true;
  security.audit = {
    enable = true;
    rules = [
      # Log all executions -- critical for chain of custody
      "-a always,exit -F arch=b64 -S execve -k exec_log"
      # Log file deletions
      "-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -k file_delete"
      # Log mount operations
      "-a always,exit -F arch=b64 -S mount -S umount2 -k mount_log"
    ];
  };

}
