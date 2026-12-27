# LUKS2 NVMe Unlock with YubiKey + PIN

Lightweight scripts and configuration templates for unlocking, mounting, unmounting, and locking LUKS2-encrypted NVMe drives on Linux (`systemd-cryptsetup` + FIDO2 with client PIN), including optional `NOPASSWD` rules for `sudoers`.

> **Note:** This repository is part of my migration from Codeberg to GitHub (`github.com/triplumX`) and uses Git's SHA-256 object format.

## Repository Structure

```text
luks2-yubikey-unlock/
├── README.md
├── examples/
│   ├── crypttab.example
│   ├── prepare.txt
│   └── sudo_yubi.example
└── scripts/
    ├── nvme_lock.sh
    └── nvme_unlock.sh

 Requirements

- Linux kernel with LUKS2 and `dm-crypt` support
- `systemd` providing `systemd-cryptenroll` and `systemd-cryptsetup`
- `libfido2` / FIDO2-capable hardware token (e.g., YubiKey) with client PIN enabled
- `sudo` (and `visudo` for editing `sudoers` rules)
- Optional terminal emulator (`alacritty`, `kitty`, `xfce4-terminal`, `konsole`, `gnome-terminal`) for non-interactive launches
