#!/usr/bin/env bash
# Script: simulacion_crear_contenedores.sh
# Autor: José Ricardo Menocal Kong (202000886)
# Descripción: Crea entre 1 y 4 archivos .txt con nombres aleatorios en el MISMO
#              directorio donde está este script. Cada archivo contiene su propio nombre.

set -euo pipefail

# Directorio físico donde reside este script (no el CWD)
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"

# Número aleatorio entre 1 y 4
num_archivos=$(( RANDOM % 4 + 1 ))

echo "Creando ${num_archivos} contenedores (archivos .txt) en: ${script_dir}"

for ((i=1; i<=num_archivos; i++)); do
  # Nombre aleatorio robusto (tolerante a SIGPIPE en pipefail)
  nombre="$(head -c 32 /dev/urandom | tr -dc 'A-Za-z0-9' | head -c 6 || true)"
  archivo="contenedor_202000886_${nombre}.txt"
  ruta="${script_dir}/${archivo}"

  # Crear el archivo con su propio nombre como contenido
  printf "%s\n" "${archivo}" > "${ruta}"

  echo "✓ Creado: ${ruta}"
done

echo "Listado de archivos creados:"
ls -l "${script_dir}"/contenedor_202000886_*.txt 2>/dev/null || true

echo "Contenido de los archivos:"
for f in "${script_dir}"/contenedor_202000886_*.txt; do
  [ -f "$f" ] && echo "--- $f ---" && cat "$f"
done

echo "Finalizado."

