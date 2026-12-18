git add -- 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_indexar_escribir.txt 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_privacidad.txt 2>/dev/null; echo "add_d=$?"
diff <(git diff --cached --name-only -- 50_documentacion/encargos/ 2>/dev/null | LC_ALL=C sort) <({ cat 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_sin_seguimiento.txt; echo 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_indexar_escribir.txt; git diff --cached --name-only -- 50_documentacion/encargos/50_indice_encargos.md 2>/dev/null; } | LC_ALL=C sort -u) > /dev/null; echo "lista_igual=$?"
echo "en_staging=$(git diff --cached --name-only 2>/dev/null | wc -l)"
echo "fuera_de_encargos=$(git diff --cached --name-only 2>/dev/null | grep -vc '^50_documentacion/encargos/')"
exit 0
