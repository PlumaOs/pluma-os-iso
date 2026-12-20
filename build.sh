#!/bin/bash
# Gera a ISO do Pluma OS.  Rode como root:  sudo bash build.sh
set -euo pipefail
cd "$(dirname "$0")"

if [ "$(id -u)" -ne 0 ]; then
  echo "Rode assim: sudo bash build.sh"
  exit 1
fi

echo ">> 1/4 Instalando as ferramentas de build..."
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y live-build debootstrap xorriso squashfs-tools mtools dosfstools \
  grub-pc-bin grub-efi-amd64-bin grub-common isolinux syslinux syslinux-common \
  debian-archive-keyring ca-certificates

# Em Ubuntu antigo o debootstrap ainda não conhece o "trixie"
if [ ! -e /usr/share/debootstrap/scripts/trixie ]; then
  ln -s sid /usr/share/debootstrap/scripts/trixie
fi

chmod +x auto/* config/hooks/live/*.chroot config/includes.chroot/usr/local/bin/* 2>/dev/null || true

echo ">> 2/4 Limpando builds anteriores..."
lb clean --purge >/dev/null 2>&1 || true

echo ">> 3/4 Configurando..."
lb config

echo ">> 4/4 Gerando a ISO (30 a 90 minutos; precisa de internet e ~15 GB livres)..."
lb build 2>&1 | tee build.log

ISO="$(ls -1 *.iso | head -n1)"
mv "$ISO" pluma-os-1.0-amd64.iso
sha256sum pluma-os-1.0-amd64.iso > pluma-os-1.0-amd64.iso.sha256
echo
echo "Pronto! Arquivo gerado: $(pwd)/pluma-os-1.0-amd64.iso"
