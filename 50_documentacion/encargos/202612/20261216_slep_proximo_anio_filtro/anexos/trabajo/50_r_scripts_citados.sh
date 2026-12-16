L=50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_log.md
{
  grep -oE '^medir: `bash [^`]+' "$L" | sed 's/^medir: `bash //'
  grep -oE '(bash|Rscript) [A-Za-z0-9_./<>-]+\.(sh|R)' "$L" | sed -E 's/^(bash|Rscript) //'
} | sed -e 's#<TRABAJO>#50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo#' -e 's#<EXP>#50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro#' | grep -E '^50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/' | LC_ALL=C sort -u > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_scripts_citados.txt
n=0
while read -r f; do [ -f "$f" ] || n=$((n + 1)); done < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_scripts_citados.txt
echo "citados=$(wc -l < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_scripts_citados.txt)"
echo "faltantes=$n"
exit 0
