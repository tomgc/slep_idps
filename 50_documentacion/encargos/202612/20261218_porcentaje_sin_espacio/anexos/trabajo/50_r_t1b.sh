awk '/RBD <omitido>/ {n++} END {print n+0}' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_paso35.txt
awk '/\[ERROR\]|^Error/ {n++} END {print n+0}' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_paso35.txt
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_paso35.txt | grep -F 'alertas Costa Central:' | sed 's/.*alertas Costa Central: //'
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_prueba.txt | grep '^reglas:' | sed 's/^reglas: Costa Central //'
exit 0
