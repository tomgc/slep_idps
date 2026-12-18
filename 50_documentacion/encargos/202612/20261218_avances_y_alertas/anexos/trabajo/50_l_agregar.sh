git ls-files -o --exclude-standard -- 50_documentacion/encargos/202612/20261218_avances_y_alertas | LC_ALL=C sort > 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_sin_seguimiento.txt
git add -- $(cat 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_sin_seguimiento.txt) 2>/dev/null; echo "add=$?"
echo "en_lista=$(wc -l < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_sin_seguimiento.txt)"
echo "lista_se_incluye=$(grep -cx '50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_sin_seguimiento.txt' 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_sin_seguimiento.txt)"
exit 0
