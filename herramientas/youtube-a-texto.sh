#!/usr/bin/env bash
# Baja solo los subtítulos de un video de YouTube y los deja como texto limpio.
# Uso: herramientas/youtube-a-texto.sh <url> <nombre-corto>
# Requiere: yt-dlp (pip install yt-dlp). No descarga el video.
set -euo pipefail

if [ $# -ne 2 ]; then
  echo "Uso: $0 <url-youtube> <nombre-corto>" >&2
  exit 1
fi

url="$1"
nombre="$2"
dir="fuentes-crudas/$nombre"
mkdir -p "$dir"

yt-dlp --skip-download \
  --write-subs --write-auto-subs \
  --sub-langs "es.*,en.*" --sub-format vtt \
  --output "$dir/%(title)s [%(id)s].%(ext)s" \
  -- "$url"

shopt -s nullglob
vtts=("$dir"/*.vtt)
if [ ${#vtts[@]} -eq 0 ]; then
  echo "Sin subtítulos. Alternativa: transcribir el audio localmente (p. ej. con Whisper)." >&2
  exit 2
fi

for f in "${vtts[@]}"; do
  # Quita cabeceras, tiempos y etiquetas, y elimina líneas repetidas consecutivas.
  sed -E '/^WEBVTT/d; /^Kind:/d; /^Language:/d; /-->/d; /^[0-9]+$/d; s/<[^>]+>//g; /^[[:space:]]*$/d' "$f" \
    | awk '!seen[$0]++' > "${f%.vtt}.txt"
  echo "Texto: ${f%.vtt}.txt"
done
