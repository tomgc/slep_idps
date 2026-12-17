tr -d '\r' < 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_paso.txt | grep -vE '^(navegador|r1_y_dejada)=' | sed -n '16,30p'
exit 0
