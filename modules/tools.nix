{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    
    # --- RECONNAISSANCE / OSINT ---
    # Domain and subdomain enumeration
    amass
    subfinder
    theharvester

    # DNS analysis
    dnsx
    dig

    # Network reconnaissance
    nmap
    masscan

    # Social media / username OSINT
    sherlock

    # --- FORENSIC ANALYSIS ---
    # Disk and filesystem forensics
    sleuthkit   # autopsy CLI backend - disk image analysis
    dc3dd       # forensic disk imaging with hashing
    ddrescue    # data recovery from damaged media

    # Memory forensics
    volatility3

    # Malware analysis
    yara    # pattern matching for malware signatures
    binwalk # firmware and binary analysis

    # --- NETWORK ANALYSIS ---
    wireshark-cli   # tshark - command-lin packet analysis
    tcpdump
    ngrep           # network grep

    # --- CRYPTO and HASHING ---
    hashcat     # password recovery
    john        # john the ripper

    # --- METADATA AND OPSEC ---
    # Metadata extraction
    exiftool
    mat2    # metadata removal

    # --- GENERAL INVESTIGATION UTILITIES ---
    whois
    curl
    wget
    jq          # JSON processing
    ripgrep     # fast recursive search through files
    fd          # fast find alternative
    file        # file type identification
    hexyl       # hex viewer
    p7zip       # archive handling
    unzip

    # --- DOCUMENTATION AND REPORTING ---
    # Investigation notes and evidence documentation
    vim         # best editor ever
    git         # version control
    tmux        # terminal multiplexer
  ];
}

