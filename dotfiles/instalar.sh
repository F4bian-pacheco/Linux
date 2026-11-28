#!/usr/bin/env bash
# instalar.sh — crea o quita los symlinks de los dotfiles
# uso:  ./instalar.sh            crea los enlaces
#       ./instalar.sh quitar     devuelve copias reales (deshace)
set -eu

REPO=$(cd "$(dirname "$0")" && pwd)
ACCION=${1:-instalar}

paquetes() {
  find "$REPO" -mindepth 1 -maxdepth 1 -type d ! -name '.git' -printf '%f\n' | sort
}

rutas() {
  ( cd "$REPO/$1" && find . -mindepth 1 \( -type f -o -type l \) -printf '%P\n' | sort )
}

instalar() {
  for p in $(paquetes); do
    echo "== paquete: $p"
    rutas "$p" | while IFS= read -r rel; do
      origen="$REPO/$p/$rel"
      destino="$HOME/$rel"
      # si la carpeta destino ya es un enlace al repo, el archivo ya esta gestionado
      padre="$HOME/$(dirname "$rel")"
      if [ -L "$padre" ] && [ ! -e "$padre" ]; then rm -f "$padre"; fi   # padre roto: se descarta
      if [ -L "$padre" ]; then
        case "$(readlink "$padre")" in
          "$REPO"/*) echo "   cubierto por enlace de carpeta, se omite: $rel"; continue ;;
        esac
      fi
      mkdir -p "$(dirname "$destino")"
      if [ -L "$destino" ]; then
        ln -sfn "$origen" "$destino"
        echo "   ya era enlace, actualizado: $rel"
      elif [ -e "$destino" ]; then
        cp -a "$destino" "$destino.antes-de-dotfiles"
        rm -rf "$destino"
        ln -s "$origen" "$destino"
        echo "   respaldado ($(basename "$destino").antes-de-dotfiles) y enlazado: $rel"
      else
        ln -s "$origen" "$destino"
        echo "   enlace creado: $rel"
      fi
    done
  done
}

quitar() {
  for p in $(paquetes); do
    rutas "$p" | while IFS= read -r rel; do
      origen="$REPO/$p/$rel"
      destino="$HOME/$rel"
      if [ -L "$destino" ]; then
        rm -f "$destino"
        cp -a "$origen" "$destino"
        echo "   vuelto a copia real: $rel"
      else
        echo "   no es enlace, se deja: $rel"
      fi
    done
  done
}

case "$ACCION" in
  instalar|"") instalar ;;
  quitar)      quitar ;;
  *)           echo "uso: $0 [instalar|quitar]"; exit 1 ;;
esac

echo
echo "listo: $ACCION"
