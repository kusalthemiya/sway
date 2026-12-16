<p align="center">
  <img src="assets/sway.svg" width="100%" alt="Sway in lavender pixel lettering above a moonlit railway">
</p>

<p align="center">
  <strong>My Sway dotfiles for Arch Linux</strong><br>
  <sub><a href="waybar/mocha.css">Catppuccin Mocha</a> &nbsp; ✦ &nbsp; <a href="fuzzel/lavender.ini">Lavender</a> &nbsp; ✦ &nbsp; <a href="wallpaper/pixel-night.gif">Pixel Night</a></sub>
</p>

I keep window borders one pixel wide and let `autotiling` choose the next split. Foot runs at 80% opacity so the wallpaper shows through.

**Desktop** &nbsp; [Sway](sway/config) · [Waybar](waybar/config.jsonc) · [Fuzzel](fuzzel/fuzzel.ini) · [Mako](mako/config) · [Swaylock](swaylock/config)<br>
**Terminal** &nbsp; [Foot](foot/foot.ini) · [Fish](fish/config.fish) · [Starship](starship.toml) · [Fastfetch](fastfetch/config.jsonc)<br>
**Tools** &nbsp; [Neovim](nvim/init.lua) · [Yazi](yazi/yazi.toml)

### Shortcuts

Hold <kbd>Super</kbd> and press <kbd>Enter</kbd> for Foot, <kbd>D</kbd> for Fuzzel or <kbd>Esc</kbd> to lock the screen.

<details>
<summary>Windows, workspaces and screenshots</summary>

| Key | Super | Super + Shift |
| :-- | :-- | :-- |
| `H J K L` | Focus ← ↓ ↑ → | Move window ← ↓ ↑ → |
| `1`–`9`, `0` | Switch workspace | Send window there |
| `Space` | Switch focus between tiled and floating windows | Toggle floating |
| `-` | Toggle scratchpad | Send window to scratchpad |

Use the arrow keys in place of `H J K L` if you prefer. `0` selects workspace 10.

- `Super + F` toggles fullscreen. `Super + Shift + Q` closes the window.
- `Super + R` enters resize mode. Use the arrow keys, then press `Esc`.
- `Print` captures the screen. `Shift + Print` lets you select a region.
- `Super + Shift + C` reloads the config and reapplies [Pixel Night](wallpaper/pixel-night.gif).

</details>

<details>
<summary>Set up the desktop on Arch Linux</summary>

**Review [sway/config](sway/config) first.** `Super + Shift + R` reboots and `Super + Shift + P` shuts down without prompting. Remove the ELAN touchscreen rule if it applies to a device you use.

```sh
sudo pacman -S --needed git sway swayidle swaylock waybar foot fuzzel mako \
  autotiling awww udiskie grim slurp wl-clipboard libpulse playerctl \
  brightnessctl ttf-jetbrains-mono-nerd
git clone https://github.com/kusalthemiya/sway.git ~/sway && cd ~/sway
```

To preview just the terminal theme in a Wayland session, run `foot -c ./foot/foot.ini`.

Back up your configs. Run this from the repository root to copy the desktop configs without overwriting existing files.

```sh
mkdir -p ~/.config ~/Pictures/Screenshots
cp -rn sway swaylock waybar foot fuzzel mako wallpaper ~/.config/
```

In the copied `~/.config/fuzzel/fuzzel.ini`, change the first line to `include=~/.config/fuzzel/lavender.ini`.

Check the config with `sway -C -c ~/.config/sway/config`. If it passes, run `sway` from a TTY to start a fresh session.

</details>
