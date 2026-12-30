#!/usr/bin/env bash
# Llama a log_encargo.R o a medir.R del kit con los argumentos por la entrada
# estandar, uno por linea. En Windows, Rscript.exe pasa sus argumentos por el
# interprete del sistema, que corta | & < > ^, y una fila de la auditoria del log
# lleva ocho barras. Los argumentos son los mismos que dice el marco.
# Uso, desde la raiz del repositorio:
#   bash 50_kit.sh log --log=<LOG> --anotar=dato --texto='a | b'
#   bash 50_kit.sh medir --log=<LOG> --esperado='x' --comando='bash <un .sh> <clave>'
#   bash 50_kit.sh eco 'a | b & c'      devuelve cada argumento tal como llego a R
# El codigo de salida es el del script del kit. Fecha: 2026-12-28.
set -u
aqui=$(dirname "$0")
case "${1:-}" in log|medir|eco) modo=$1; shift ;; *) echo "uso: $0 log|medir|eco <argumentos>" >&2; exit 2 ;; esac
for a in "$@"; do case "$a" in *$'\n'*) echo "cada argumento es una sola linea" >&2; exit 2 ;; esac; done
printf '%s\n' "$@" | Rscript --no-init-file "$aqui/50_kit.R" "$modo"
