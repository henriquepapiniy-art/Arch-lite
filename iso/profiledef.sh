#!/usr/bin/env bash
# shellcheck disable=SC2034
arch="x86_64"
iso_name="arch-lite"
iso_label="ARCHLITE_$(date +%Y%m)"
iso_publisher="Arch-lite"
iso_application="Instalador do Arch-lite"
iso_version="$(date +%Y.%m.%d)"
install_dir="arch"
buildmodes=('iso')
bootmodes=('bios.syslinux' 'uefi.systemd-boot')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-Xcompression-level' '19' '-b' '1M')
file_permissions=(
  ["/usr/local/bin/finalizar-instalacao"]="0:0:755"
)
