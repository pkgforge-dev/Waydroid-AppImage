#!/bin/sh

set -eu

ARCH=$(uname -m)

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm waydroid python-pyclip

echo "Patching waydroid..."
echo "---------------------------------------------------------------"
# lxc needs a real directory to mount the rootfs on, the default
# /usr/lib/lxc/rootfs does not exist on every distro
patch -p1 -d / < ./patches/lxc-real-rootfs-mount.patch
# 'waydroid status' cannot tell if the container service is running
patch -p1 -d / < ./patches/status-container-service.patch

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

# Comment this out if you need an AUR package
make-aur-package zenity-rs-bin
make-aur-package 12to11-git

# If the application needs to be manually built that has to be done down here

# if you also have to make nightly releases check for DEVEL_RELEASE = 1
#
# if [ "${DEVEL_RELEASE-}" = 1 ]; then
# 	nightly build steps
# else
# 	regular build steps
# fi
