# dotfiles

My NixOS desktop: Hyprland, with colors that come from the wallpaper. It's split in three repos:

- This one has the settings of the apps.
- [nix-config](https://github.com/ayrudev/nix-config) has the system, and installs everything used here.
- [miseShell](https://github.com/ayrudev/miseShell) is the bar, launcher, notifications and lock screen.

## What's here

Each folder is a [stow](https://www.gnu.org/software/stow/) package, so you can use only some
of them.

| Folder | What it is |
| --- | --- |
| `apps` | Default apps, the terminal apps open in, and Luciole as the file picker |
| `bat` | Makes bat use the terminal's colors |
| `git`, `gpg` | My name and signing key, change them if you aren't me |
| `gtk` | A fix for the dark theme of GTK apps |
| `hypr` | Hyprland (in Lua), hypridle, hyprlock and hyprsunset |
| `kitty`, `tmux`, `zsh`, `omp` | Terminal, shell and the Oh My Posh prompt |
| `luciole` | File manager |
| `matugen` | Makes the colors for everything else |
| `nvim` | Neovim |
| `scripts` | Small scripts, they go to `~/.local/bin` |
| `steam` | Steam settings |
| `swayimg` | Image viewer |
| `system` | Old files from `/etc` that aren't in nix-config yet. Stow skips it, see [its readme](system/README.md) |
| `wallpapers`, `pfp` | Pictures |

## Colors

Picking a wallpaper in miseShell runs matugen, which colors the shell, Hyprland, Kitty, Neovim,
Luciole, swayimg, Vesktop, the Papirus folders and Qt apps, and makes the other apps dark or
light. The templates are in `matugen/.config/matugen/templates`.

## Installing

nix-config is made for my laptop, a Dell XPS 15 9560. On another computer, use your own
`hardware-configuration.nix` and look through `modules/system` first: the disks, the graphics cards
and the fingerprint driver are different. My user name is in it too.

```sh
git clone https://github.com/ayrudev/nix-config ~/.config/nixos
sudo nixos-rebuild switch --flake "$HOME/.config/nixos#shimo"
```

Make these folders before running stow. Without them it links the whole folder, and your GPG
keys would end up inside this repo.

```sh
git clone https://github.com/ayrudev/.dotfiles ~/.dotfiles
cd ~/.dotfiles

mkdir -p ~/.config ~/.local/share/Steam ~/Pictures
mkdir -p -m 700 ~/.gnupg
stow */
```

If stow complains about a file that already exists, move that file away and try again.

Then the shell, and some settings for GTK apps:

```sh
git clone https://github.com/ayrudev/miseShell ~/.config/quickshell
app-settings
```

Log in to Hyprland and make the first colors, or some apps won't have any:

```sh
matugen image -m dark --prefer saturation ~/Pictures/wallpapers/001.png
```

In Prism Launcher, pick "System" as the theme and "Simple (Colored)" as the icons. In tmux, press
Ctrl+Space and then Shift+I to install the plugins.

## To-do

- [ ] Kitty config
