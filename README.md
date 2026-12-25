<div align="center">

<img src=".github/assets/banner.jpg" alt="Percent Shell" width="100%" />

<h1>Percent Shell</h1>

<p><strong>A Quickshell-based desktop layer for Percent Linux.</strong><br />
A responsive bar, an expandable island, desktop widgets, and a shared visual system.</p>

<p>
  <img src="https://img.shields.io/badge/Quickshell-0.3-6D5E4F?style=flat-square" alt="Quickshell" />
  <img src="https://img.shields.io/badge/Hyprland-supported-76513C?style=flat-square&logo=hyprland&logoColor=white" alt="Hyprland" />
  <img src="https://img.shields.io/badge/Status-in%20development-A47B54?style=flat-square" alt="In development" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0-30271E?style=flat-square" alt="GPL-3.0" /></a>
</p>

<p>
  <a href="#the-island">The island</a> ·
  <a href="#the-bar">The bar</a> ·
  <a href="#the-desktop">The desktop</a> ·
  <a href="#installation">Installation status</a> ·
  <a href="CONTRIBUTING.md">Contributing</a> ·
  <a href="https://github.com/irahax/percent-shell/issues">Issues</a>
</p>

</div>

<p align="center">
  <img src=".github/assets/hero.jpg" alt="Percent Shell desktop preview" width="100%">
</p>

The name is the technique the wallpapers are painted in: paint laid on thick
enough to keep the mark of the brush. It is a shell first and a dotfiles
repository second — `home/.config/quickshell` is most of the code, and the rest
of `home/` is the desk around it: the terminal, the prompt, two editors, two
file managers, a browser, a chat client, the login screen. **Change the
wallpaper and all of it follows.**

## The island

<p align="center">
  <img src=".github/assets/island.gif" alt="The island at rest, opening a glance under the pointer, becoming the control centre, then the launcher doing a sum and listing the shell's places, then a notification arriving" width="100%">
</p>

**The island is one object that changes shape.** A black capsule in the middle
of the bar rests on the time and turns into everything else: the glance under
the pointer, the control centre, the launcher, the overview, a notification, a
game — each the size of what is in it, with no title and no close button. What
is running sits either side of the time — a countdown, the track, or whatever
is using the microphone, the camera or the screen — and every module on the bar
opens into the island rather than into a popup of its own. A notification
arrives there with its buttons, and stays in the control centre's list.

<p align="center">
  <img src=".github/assets/island-details.jpg" alt="Module details in the island: the player, the battery, Claude Code's usage, the processor and memory, the volume, the Wi-Fi list, the weather, the pet, the month with task dots, the tasks, a countdown and the GitHub wall" width="100%">
</p>

## The bar

<p align="center">
  <img src=".github/assets/bar-styles.jpg" alt="The same bar in its three styles: grouped round the island, spread to the two edges, and everything inside one capsule" width="100%">
</p>

**Four styles, one layout.** Pieces are dragged out of a catalogue onto a
picture of the bar, then drawn grouped round the island, spread to the edges,
all inside one capsule, or on a bezel across the top edge that the island
drops out of. The screen's corners can be rounded to match. A module tells you something and opens its detail; a
button opens something — any panel the control centre does, the capture
surface, or Settings. Each shows its symbol or its ring, with its figure
always, never or under the pointer — two settings for the whole bar, and any
piece can have a look of its own. The sides sit in capsules or straight on the
wallpaper, the workspace strip is dots, bars, rings or numbers written out, and
a tray holds the icons applications put there.

**On more than one screen, every screen gets the whole bar**, and the island is
live on the one you are typing on. Each screen keeps widgets and notes of its
own and the dock is on all of them, a workspace number brings that workspace to
the screen you are on, and the brightness keys dim that screen — an external
monitor over DDC/CI.

## The desktop

<p align="center">
  <img src=".github/assets/repaint.gif" alt="The wallpaper changing three times, and the bar, the widgets, the terminal and the system monitor repainting with each one" width="100%">
</p>

**The palette comes out of the painting.** Pick a wallpaper and its colours
reach everything at once: the island and the widgets, the terminal, neovim,
VSCodium, the GTK and Qt windows, Nautilus down to its folders, Vesktop, Zen
and Spotify. Thirty-three paintings come with it, and a video can be the wallpaper
too.

**Any module can live on the wallpaper**, on a grid, in four shapes, drawn in
one of three themes: *Modern*, *Analogue* or *Sticker*. Right-click the
wallpaper to arrange it.

## Liquid glass

<p align="center">
  <img src=".github/assets/liquid-glass.jpg" alt="The control centre three times over a painting of a rocket launch: solid black, tinted glass over the blur, and clear liquid glass lit from one side" width="100%">
</p>

**Every layer picks its material**: the island and the bar, the dock, the
widgets and the terminal, each classic, glass or liquid. The windows can bend
the painting at their edges too.

## Everything else, in the island

<p align="center">
  <img src=".github/assets/panels.jpg" alt="Six panels of the island: notes in handwriting on pastel paper, Tetris, the task board with three lanes, a day of screen time by app, the virtual machine catalogue, and the local servers listening with their ports" width="100%">
</p>

**Every tool is a panel of the island**, not a window: notes, tasks, eleven
games, screen time, virtual machines, the servers you have running, your
packages and effects for the webcam in any call. A pet lives on the bar, and
<kbd>SUPER</kbd> <kbd>H</kbd> lists the key for each.

## Lock and login

<p align="center">
  <img src=".github/assets/lock.gif" alt="The lock screen over the blurred cover of the track playing, the lyrics moving line by line beside the cover, then a touch: a ring turns round the padlock, closes green, and the blur lifts off the desk" width="100%">
</p>

**The lock shows what is playing**: the cover blurred behind it and the
lyrics in time. **With an infrared camera it opens for your face.** The login
screen and the boot splash are the same design, before there is a session.

## Installation status

Percent Shell is under active development as part of the Percent Linux ecosystem.

The setup section inherited from the earlier codebase still contains an Arch Linux-oriented workflow. **It is not the supported installer for Percent Linux or Debian**, and the old upstream installation command should not be used as the official Percent Shell setup path.

A verified Percent Linux installation and update procedure has not yet been published here. The instructions will be added after the Debian integration and its install, update, and removal behavior are verified.

<details>
<summary><b>Components</b></summary>
<br>

| | | |
|---|---|---|
| 🪟 | Compositor | [Hyprland](https://hypr.land) |
| 🖱️ | Shake to find | [hypr-dynamic-cursors](https://github.com/VirtCode/hypr-dynamic-cursors) |
| 🫧 | Glass on the windows | [hyprglass](https://github.com/hyprnux/hyprglass) |
| 🐚 | Desktop shell | [Quickshell](https://quickshell.org) |
| 🖼️ | Wallpaper daemon | [awww](https://github.com/LGFae/swww) |
| 🖥️ | Terminal | [kitty](https://sw.kovidgoyal.net/kitty/) |
| ⌨️ | Interactive shell | [zsh](https://www.zsh.org) · [oh-my-zsh](https://ohmyz.sh) |
| ❯ | Prompt | [starship](https://starship.rs) |
| 🎨 | Greeting | [fastfetch](https://github.com/fastfetch-cli/fastfetch) |
| 📊 | System monitor | [btop](https://github.com/aristocratos/btop) |
| 🎵 | Audio visualiser | [cava](https://github.com/karlstav/cava) |
| 📁 | File manager | [yazi](https://yazi-rs.github.io) |
| 🗂️ | File manager in a window | [Nautilus](https://apps.gnome.org/Nautilus/) |
| ✏️ | Editor | [neovim](https://neovim.io) |
| 📝 | Editor in a window | [VSCodium](https://vscodium.com) |
| 🖼️ | Image viewer | [imv](https://sr.ht/~exec64/imv/) |
| 🪄 | Annotator | [satty](https://github.com/gabm/Satty) |
| 💬 | Chat | [Vesktop](https://github.com/Vencord/Vesktop) |
| 🎧 | Player | [Spotify](https://www.spotify.com) · [spicetify](https://spicetify.app) |
| 🌐 | Browser | [Zen](https://zen-browser.app) |
| 🔆 | Monitor brightness | [ddcutil](https://www.ddcutil.com) |
| 🖨️ | Printing | [CUPS](https://openprinting.github.io/cups/) · [Avahi](https://avahi.org) |
| 🔑 | Login screen | [SDDM](https://github.com/sddm/sddm) |
| 🎨 | Boot splash | [Plymouth](https://gitlab.freedesktop.org/plymouth/plymouth) |
| 👤 | Face unlock | [howdy-next](https://codeberg.org/nathawat/howdy-next) |
| 📷 | Camera effects | [MediaPipe](https://ai.google.dev/edge/mediapipe) · [v4l2loopback](https://github.com/umlaeute/v4l2loopback) |

</details>

## Keys

Every key belongs to a profile: Settings → Keys changes any of them, the
compositor's included, and switching profile switches them all. A few worth
knowing first:

- <kbd>SUPER</kbd> <kbd>Return</kbd> a terminal, <kbd>SUPER</kbd> <kbd>Space</kbd>
  the launcher, <kbd>SUPER</kbd> <kbd>Q</kbd> closes the window
- <kbd>SUPER</kbd> <kbd>1</kbd>…<kbd>0</kbd> a workspace, on the screen you are
  on, <kbd>SUPER</kbd> <kbd>TAB</kbd> all of them at once
- <kbd>SUPER</kbd> <kbd>CTRL</kbd> <kbd>←</kbd> <kbd>→</kbd> the other screen
- <kbd>SUPER</kbd> <kbd>X</kbd> the session menu, <kbd>SUPER</kbd> <kbd>L</kbd>
  locks
- <kbd>SUPER</kbd> <kbd>H</kbd> every other key, on the island

Each modifier adds one meaning, so a key you have not learnt can be guessed
from one you have:

| Modifier | Means | For example |
|---|---|---|
| <kbd>SUPER</kbd> | open, go to, or act on the focused window | <kbd>T</kbd> appearance, <kbd>F</kbd> full screen, <kbd>1</kbd> workspace 1 |
| <kbd>SHIFT</kbd> | the stronger or second form of the same key | <kbd>Q</kbd> closes, <kbd>SHIFT</kbd> <kbd>Q</kbd> kills; <kbd>SHIFT</kbd> <kbd>F</kbd> maximises; <kbd>SHIFT</kbd> <kbd>Space</kbd> floats |
| <kbd>ALT</kbd> | the window goes there instead of you | <kbd>ALT</kbd> <kbd>1</kbd> sends it to workspace 1, <kbd>ALT</kbd> <kbd>←</kbd> <kbd>→</kbd> to the next screen |
| <kbd>CTRL</kbd> | the shell and the screens rather than a window | <kbd>CTRL</kbd> <kbd>B</kbd> the bar, <kbd>CTRL</kbd> <kbd>R</kbd> restarts the shell, <kbd>CTRL</kbd> <kbd>←</kbd> <kbd>→</kbd> focuses a screen |

They combine: <kbd>SUPER</kbd> <kbd>ALT</kbd> <kbd>SHIFT</kbd> <kbd>←</kbd>
<kbd>→</kbd> takes the whole workspace to the next screen. <kbd>ALT</kbd>
<kbd>Tab</kbd> and the media keys keep the meaning they have everywhere else.

## Credits

These are worth your time whether or not you use this repository. No code was
copied from any of them; what carried over from the shells are ideas — one file
per island state, one transient signal for every ephemeral event, and input
debounced to one frame.

- [pocket-dots](https://github.com/diegoMalagrida/pocket-dots) — a notch on
  the top edge that every panel unfolds out of, coloured by the wallpaper
- [saneAspect](https://www.youtube.com/@saneAspect) — the Hyprland setups on
  YouTube that started all this
- [Tide-island](https://github.com/enhaoswen/Tide-island) — the closest thing to
  a complete dynamic island for Hyprland
- [ChillPill-Shell](https://github.com/LUCKYS1NGHH/ChillPill-Shell) — a dynamic
  pill bar built to stay light without a dedicated GPU
- [k4](https://github.com/k4ditano/k4) — a dynamic island bar with a documented
  plugin API

Built on [Quickshell](https://quickshell.org) and [Hyprland](https://hypr.land).
The pointer is [Bibata](https://github.com/ful1e5/Bibata_Cursor), repainted;
the folders are [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme),
re-pointed; the type is [Inter](https://rsms.me/inter/) and
[JetBrains Mono](https://www.jetbrains.com/lp/mono/). Six of the nine palettes
are other people's work, carried as they are:
[Catppuccin](https://catppuccin.com) Mocha and Latte,
[Tokyo Night](https://github.com/folke/tokyonight.nvim),
[Gruvbox](https://github.com/morhetz/gruvbox), [Nord](https://www.nordtheme.com)
and [Rosé Pine](https://rosepinetheme.com).

## License

Copyright © 2026 Andreu Massanet — released under the [GNU GPL-3.0](LICENSE).

You may use, study, change and share any of it. If you build on it and pass the
result on, it stays under the GPL and its source stays available. Keep the
header at the top of each file, which carries this repository's address, and a
line of credit back here is the kind thing to do.
