sed -e 's#<TRABAJO>#50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo#g' -e 's#<EXP>#50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio#g' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/50_log.md | tr -d '\r' | grep -oE '(bash|Rscript) 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/[A-Za-z0-9_./-]+[.](sh|R)' | sed -E 's/^(bash|Rscript) //' | LC_ALL=C sort -u | {
  n=0; f=0
  while read -r r; do n=$((n+1)); if [ ! -f "$r" ]; then f=$((f+1)); fi; done
  echo "citados=$n"
  echo "faltantes=$f"
}
exit 0
