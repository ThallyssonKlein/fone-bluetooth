#!/bin/bash
# Instala o atalho Meta+F. Uso: ./instalar.sh ENDERECO_DO_FONE ["Nome do fone"]
set -euo pipefail
if [[ ! ${1:-} =~ ^([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}$ ]]; then
  echo "Uso: $0 ENDERECO_DO_FONE [\"Nome do fone\"]"
  echo "Dispositivos pareados:"
  bluetoothctl devices Paired || true
  exit 1
fi
mac=${1^^}
nome=${2:-Fone Bluetooth}
nome=${nome//[^[:alnum:] ._()-]/}
aqui=$(cd "$(dirname "$0")" && pwd)
bin=$HOME/.local/bin
accel=${XDG_DATA_HOME:-$HOME/.local/share}/kglobalaccel
mkdir -p "$bin" "$accel"
sed -e "s|@MAC@|$mac|" -e "s|@NOME@|$nome|" "$aqui/fone-bluetooth" > "$bin/fone-bluetooth"
chmod 755 "$bin/fone-bluetooth"
sed "s|@BIN@|$bin|g" "$aqui/fone-bluetooth.desktop" > "$accel/fone-bluetooth.desktop"
chmod 755 "$accel/fone-bluetooth.desktop"
kwriteconfig6 --file kglobalshortcutsrc --group services --group fone-bluetooth.desktop --key _launch Meta+F
echo "Instalado. Saia da sessão e entre de novo para o Meta+F valer."
