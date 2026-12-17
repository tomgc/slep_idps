tr -d '\r' < 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/50_log.md | grep -E '^medir:|bash |node |Rscript ' | sed -e 's#<TRABAJO>#50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo#g' -e 's#<EXP>#50_documentacion/encargos/202612/20261217_ficha_paso_adelante#g' | grep -oE '50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/[A-Za-z0-9_./-]+\.(R|js|sh)' | LC_ALL=C sort -u > 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_scripts_citados.txt
n=0; f=0
while IFS= read -r p; do n=$((n+1)); if [ ! -f "$p" ]; then f=$((f+1)); fi; done < 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_scripts_citados.txt
echo "citados=$n"
echo "faltantes=$f"
exit 0
