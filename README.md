<div align="center">

# Waydroid-AppImage 🐧

[![GitHub Downloads](https://img.shields.io/github/downloads/pkgforge-dev/Waydroid-AppImage/total?logo=github&label=GitHub%20Downloads)](https://github.com/pkgforge-dev/Waydroid-AppImage/releases/latest)
[![CI Build Status](https://github.com/pkgforge-dev/Waydroid-AppImage/actions/workflows/appimage.yml/badge.svg)](https://github.com/pkgforge-dev/Waydroid-AppImage/releases/latest)
[![Latest Stable Release](https://img.shields.io/github/v/release/pkgforge-dev/Waydroid-AppImage)](https://github.com/pkgforge-dev/Waydroid-AppImage/releases/latest)

<p align="center">
  <img src="https://raw.githubusercontent.com/waydroid/waydroid/refs/heads/main/data/AppIcon.png" width="128" />
</p>


| Latest Stable Release | Upstream URL |
| :---: | :---: |
| [Click here](https://github.com/pkgforge-dev/Waydroid-AppImage/releases/latest) | [Click here](https://github.com/waydroid/waydroid) |

**This AppImage is able to work on x11 automatically** Note that may not be the case if you happen to have the proprietary nvidia driver due to a bug in `12to11`

</div>

---

AppImage made using [quick-sharun](https://github.com/pkgforge-dev/Anylinux-AppImages/blob/main/useful-tools/quick-sharun.sh), which makes it extremely easy to turn any binary into a portable package reliably without using containers or similar tricks. 

**This AppImage bundles all userspace dependencies, but Waydroid still needs the host kernel and system bus:**

* A kernel with binder support (`rust_binder` or `binder_linux`, mainline has the former since 6.18). The AppImage does not check for it.
* A system dbus. The AppImage installs one policy file, `/etc/dbus-1/system.d/id.waydro.Container.conf`, after asking for permission. Nothing is written to `/usr` and polkit is not needed.
* Elevated rights to start the container: `pkexec`, `lxqt-sudo`, `run0`, or `sudo`/`doas` when launched from a terminal. Do not run the AppImage itself as root.
* If you installed waydroid with your package manager, don't use this AppImage at the same time.

FUSE is always disabled for this AppImage (the container is started as root, which cannot access the user's FUSE mount), so it extracts itself on each launch.

This AppImage doesn't require FUSE to run at all, thanks to the [uruntime](https://github.com/VHSgunzo/uruntime).

This AppImage is also supplied with a self-updater by default, so any updates to this application won't be missed, you will be prompted for permission to check for updates and if agreed you will then be notified when a new update is available.

Self-updater is disabled by default if AppImage managers like [am](https://github.com/ivan-hc/AM), [soar](https://github.com/pkgforge/soar) or [dbin](https://github.com/xplshn/dbin) exist, which manage AppImage updates.

<details>
  <summary><b><i>raison d'être</i></b></summary>
    <img src="https://github.com/user-attachments/assets/d40067a6-37d2-4784-927c-2c7f7cc6104b" alt="Inspiration Image">
  </a>
</details>

---

More at: [AnyLinux-AppImages](https://pkgforge-dev.github.io/Anylinux-AppImages/)
