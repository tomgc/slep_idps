tr -d '\r' < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso.txt | grep -vE '^(navegador|a4_tinta_igual|a4_tinta_sup|a4_tinta_inf)=' | sed -n '46,63p'
exit 0
