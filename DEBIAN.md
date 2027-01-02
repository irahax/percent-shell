# PercentShell on Debian

This port keeps the upstream Quickshell/QML desktop and adds a native Debian
package backend. It does not emulate pacman and does not install Arch packages
on Debian.

## Requirements

- Debian 13 or a compatible Debian/Ubuntu derivative.
- Hyprland 0.56 or newer.
- Quickshell installed by the host distribution or a trusted repository.
- A working user session with D-Bus, PipeWire and a terminal.

Hyprland and Quickshell are deliberately not installed from the generic
manifest. Their versions vary by Debian release and backports; the installer
checks the running compositor before changing any files.

## Install

    ./setup install

The Debian entry point installs packages from packages/debian.txt, optionally
installs packages/debian-optional.txt, safely syncs user configuration using
the upstream file manifest and backup mechanism, and copies only Debian-safe
SDDM, Plymouth, logind, udev and polkit assets. It does not overwrite an
existing display-manager choice or copy mkinitcpio and Arch-specific PAM files.

Use ./setup --shell-only install for shell and Hyprland user files only.
Use ./setup --skip-packages install to skip APT operations.

## Package panel and updates

On Debian, the package panel uses dpkg-query and apt-mark for installed/manual
package information, apt-cache search for repository search, and apt-get
simulation for a read-only update count. Install/remove/upgrade operations
are opened visibly in kitty.

The AUR view is not used on Debian. The third installed-package filter displays
automatically installed dependencies instead. The Debian package panel uses APT only; there is no AUR integration.

## Known port boundaries

- Wallpaper: swaybg provides a static Debian fallback. Animated transitions still
  require the upstream awww daemon; animated video overlays additionally need mpvpaper.
- hyprglass and hypr-dynamic-cursors: plugin build support depends on matching
  Hyprland headers and hyprpm.
- Face unlock: the upstream PAM module is not installed or enabled by this port.
- Camera effects: v4l2loopback DKMS and MediaPipe need kernel/Python ABI validation.
- Plymouth: run ./setup splash after installing the system assets. It selects
  the Percent theme, rebuilds initramfs, and adds the splash argument to GRUB
  when a GRUB configuration is present. Non-GRUB bootloaders need a manual
  splash kernel argument.
- Virtual machines: Quickemu and OVMF are available from Debian repositories
  and are included as optional dependencies.
- Optional applications absent from configured Debian repositories are skipped.

This is an active compatibility port, not a claim that every optional upstream
integration is already available on every Debian machine.
