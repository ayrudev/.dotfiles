# System files

Copies of files from `/etc`. They belong to root, so stow skips this folder. Compare each one
with yours before copying it, like this:

```sh
diff /etc/tlp.conf system/etc/tlp.conf
sudo install -Dm644 system/etc/tlp.conf /etc/tlp.conf
```

| File | What it's for | Afterwards |
| --- | --- | --- |
| `tlp.conf` | The battery starts charging below 80% and stops at 90% | `sudo tlp start` |
| `tlp.d/20-touchscreen.conf` | USB power saving for my touchscreen (`04f3:24a0`, see `lsusb`) | `sudo tlp start` |
| `systemd/logind.conf.d/main.conf` | Closing the lid suspends, and hibernates later | restart |
| `systemd/sleep.conf.d/80-hibernate.conf` | Hibernates after 30 minutes, also when plugged in | nothing |
| `systemd/system/fprintd-resume.service` | Restarts the fingerprint reader after sleep, it can get stuck | `sudo systemctl enable fprintd-resume` |
| `udev/rules.d/99-aula-f75.rules` | Lets normal apps talk to my AULA F75 keyboard | `sudo udevadm control --reload`, then plug it in again |
| `pacman.conf` | Colors, the Pac-Man bar, `multilib` | `sudo pacman -Syu` |
| `locale.gen`, `locale.conf` | English, and Portuguese too | `sudo locale-gen` |
| `snapper/configs/root` | Keeps the last 20 snapshots of the system, `snap-pac` makes them when installing packages | see below |
| `snapper/configs/home` | A snapshot of `/home` every hour, and keeps some older ones | see below |
| `pam.d/login` | Unlocks GNOME Keyring when logging in | nothing |
| `mkinitcpio.conf`, `mkinitcpio.d/linux.preset` | Opens the encrypted disk at startup, and makes one boot file with everything (a UKI) | `sudo mkinitcpio -P` |

## Snapper

Snapper has to make its own folder for the snapshots, so create the configs first and copy
the files over them afterwards. In `home`, change `ALLOW_USERS` to your user.

```sh
sudo snapper -c root create-config /
sudo snapper -c home create-config /home
sudo systemctl enable --now snapper-timeline.timer snapper-cleanup.timer
```

## Careful

- A mistake in the `mkinitcpio` files can stop the computer from starting. They also need
  `/etc/kernel/cmdline`, which isn't here because it's different for every disk.
- Hibernating needs a swap file at least as big as the used memory, and `resume` in that same
  `cmdline`.
- With the NVIDIA driver, the laptop only sleeps after
  `sudo systemctl enable nvidia-suspend-then-hibernate`.
- A mistake in `pam.d/login` can lock you out. Keep a root terminal open while changing it.
