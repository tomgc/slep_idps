sed -e 's#<TRABAJO>#50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo#g' -e 's#<EXP>#50_documentacion/encargos/202612/20261218_avances_y_alertas#g' 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md | grep -oE '50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/[A-Za-z0-9_./]+\.(R|js|sh)' | LC_ALL=C sort -u > 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_scripts_citados.txt
n=0; while read -r f; do [ -f "$f" ] || n=$((n+1)); done < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_scripts_citados.txt
echo "citados=$(wc -l < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_scripts_citados.txt)"
echo "faltantes=$n"
exit 0
