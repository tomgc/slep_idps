git ls-files -o --exclude-standard -- 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio | LC_ALL=C sort > 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_l_sin_seguimiento.txt
git add -- $(cat 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_l_sin_seguimiento.txt) 2>/dev/null; echo "add=$?"
exit 0
