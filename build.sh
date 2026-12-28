#!/usr/bin/env bash
# Monta o Arch-lite sobre o perfil oficial "releng" e gera a ISO.
# Uso (como root, em um Arch com o pacote archiso): ./build.sh [pasta-de-saida]
set -euo pipefail

raiz="$(cd "$(dirname "$0")" && pwd)"
releng="${RELENG:-/usr/share/archiso/configs/releng}"
saida="${1:-out}"
temp="$(mktemp -d)"
perfil="$temp/perfil"

cp -a "$releng" "$perfil"
cp -a "$raiz/overlay/." "$perfil/airootfs/"

{ echo; grep -vE '^\s*(#|$)' "$raiz/packages.extra"; } >> "$perfil/packages.x86_64"

# Troca a rede do releng (networkd + iwd) pelo NetworkManager e desliga o SSH.
units="$perfil/airootfs/etc/systemd/system"
rm -f "$units"/multi-user.target.wants/{iwd,systemd-networkd,sshd}.service \
      "$units"/sockets.target.wants/systemd-networkd*.socket \
      "$units"/network-online.target.wants/systemd-networkd-wait-online.service \
      "$units"/dbus-org.freedesktop.network1.service

ln -s /usr/lib/systemd/system/NetworkManager.service "$units/multi-user.target.wants/"
ln -s /usr/lib/systemd/system/lightdm.service "$units/display-manager.service"
ln -s ../arch-lite-live.service "$units/multi-user.target.wants/"

ln -sfn /usr/share/zoneinfo/America/Sao_Paulo "$perfil/airootfs/etc/localtime"

cat >> "$perfil/profiledef.sh" <<'PROFILE'

# Arch-lite
iso_name="arch-lite"
iso_label="ARCHLITE_$(date +%Y%m)"
iso_application="Arch-lite Live"
file_permissions+=(
  ["/etc/sudoers.d"]="0:0:750"
  ["/etc/sudoers.d/10-arch-lite"]="0:0:440"
  ["/etc/skel/Desktop/instalar.desktop"]="0:0:755"
  ["/usr/local/bin/arch-lite-live-setup"]="0:0:755"
)
PROFILE

mkarchiso -v -r -w "$temp/work" -o "$saida" "$perfil"
