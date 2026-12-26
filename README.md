# dotfiles

My Arch Linux desktop: Hyprland, with colors that come from the wallpaper. The bar, launcher,
notifications and lock screen are in their own repo, [miseShell](https://github.com/ayrudev/miseShell).

## What's here

Each folder is a [stow](https://www.gnu.org/software/stow/) package, so you can use only some
of them.

| Folder | What it is |
| --- | --- |
| `apps` | Default apps, the terminal apps open in, and Luciole as the file picker |
| `bat` | Makes bat, and what paru shows, use the terminal's colors |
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
| `system` | Copies of files from `/etc`. Stow skips it, see [its readme](system/README.md) |
| `wallpapers`, `pfp` | Pictures |

## Colors

Picking a wallpaper in miseShell runs matugen, which colors the shell, Hyprland, Kitty, Neovim,
Luciole, swayimg, Vesktop, the Papirus folders and Qt apps, and makes the other apps dark or
light. The templates are in `matugen/.config/matugen/templates`.

## Installing

Some packages are only for my laptop, like `nvidia-580xx-dkms` and `libfprint-vfs7552`. Look at
the lists before installing them. Steam and the `lib32` one need `multilib` turned on in
`/etc/pacman.conf`.

```sh
git clone https://github.com/ayrudev/.dotfiles ~/.dotfiles
cd ~/.dotfiles

sudo pacman -S --needed - < packages.txt
paru -S --needed - < packages-aur.txt # install paru first
```

Make these folders before running stow. Without them it links the whole folder, and your GPG
keys would end up inside this repo.

```sh
mkdir -p ~/.config ~/.local/share/Steam ~/Pictures
mkdir -p -m 700 ~/.gnupg
stow */
```

If stow complains about a file that already exists, move that file away and try again.

Then the shell, and the rest:

```sh
git clone https://github.com/ayrudev/miseShell ~/.config/quickshell
chsh -s /usr/bin/zsh
app-settings
```

Log in to Hyprland and make the first colors, or some apps won't have any:

```sh
matugen image -m dark --prefer saturation ~/Pictures/wallpapers/01.png
```

In Prism Launcher, pick "System" as the theme and "Simple (Colored)" as the icons.

## Updating the package lists

```sh
pacman -Qqen > packages.txt
pacman -Qqem > packages-aur.txt
```

## To-do

- [ ] Kitty config
