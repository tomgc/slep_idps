tr -d '\r' < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso35.txt | awk '/RBD <omitido>/ {n++} END {print n+0}'
tr -d '\r' < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso35.txt | awk '/\[ERROR\]|^Error/ {n++} END {print n+0}'
tr -d '\r' < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso35.txt | grep -F 'alertas Costa Central:' | sed 's/^ *//'
tr -d '\r' < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_prueba.txt | grep '^reglas:'
exit 0
