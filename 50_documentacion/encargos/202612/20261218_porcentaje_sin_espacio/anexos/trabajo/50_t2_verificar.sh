Rscript tests/verificar_motor.R > 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_verificar.txt 2> 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_verificar_err.txt
c=$?
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_verificar.txt 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_verificar_err.txt
echo "codigo=$c"
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_verificar.txt | grep -cF '[FALLA]'
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_verificar.txt | grep -cF '(= esperado)'
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_verificar.txt | grep -cF 'el mismo archivo'
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_verificar.txt | tail -1
Rscript tests/test_alertas.R docs/index.html > 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_prueba.txt 2> 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_prueba_err.txt
c2=$?
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_prueba.txt 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_prueba_err.txt
echo "codigo=$c2"
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_prueba.txt | grep -E '^(textos:|reglas:|motor:|=== )'
exit 0
