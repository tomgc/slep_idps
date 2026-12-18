Rscript tests/test_alertas.R 40_salidas/motor_idps.html > 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_prueba.txt 2> 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_prueba_err.txt
c=$?
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_prueba.txt 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_prueba_err.txt
echo "codigo=$c"
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_prueba.txt | grep -E '^(textos:|reglas:|motor:|=== )'
exit 0
