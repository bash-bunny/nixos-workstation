# Reproducible by Default

Complete workstation for doing OSINT and Forensic investigations, all managed by `nix` and the configuration files.

**9 archives. 510 lines.**

- `flake.nix` + `flake.lock` - definition of the system and versioning
- `configuration.nix` - base configuration of the system
- `modules/desktop.nix` - desktop environment
- `modules/hardening.nix` - hardened kernel, sysctls, firewall, auditd
- `modules/tools.nix` - OSINT, network and forensic tools
- `modules/network.nix` - encrypted DNS, TOR, IPv6 disabled
- `modules/browsers.nix` - firefox with policies block by default, Tor Browser
- `modules/opsec.nix` - RAM workspace, screen locking, without SWAP

## Build

It's necessary to have the [nix or NixOS](https://nixos.org/) to build it.

```bash
git clone https://github.com/bash-bunny/nixos-workstation.git
cd ./nixos-workstation
nix build .
```
