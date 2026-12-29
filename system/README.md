# System files

Files from `/etc` on my old Arch install that aren't in my
[nix-config](https://github.com/ayrudev/nix-config) yet. Nothing uses them, they're here so I don't
forget them. Stow skips this folder.

| File | What it's for |
| --- | --- |
| `snapper/configs/root` | Kept the last 20 snapshots of the system |
| `snapper/configs/home` | A snapshot of `/home` every hour, and keeps some older ones |
| `udev/rules.d/99-aula-f75.rules` | Lets normal apps talk to my AULA F75 keyboard |
| `pam.d/login` | Unlocks GNOME Keyring when logging in |
