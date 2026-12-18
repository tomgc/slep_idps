Rscript tests/verificar_motor.R 40_salidas/motor_idps.html > 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_verificar.txt 2> 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_verificar_err.txt
c=$?
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_verificar.txt 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_verificar_err.txt
echo "codigo=$c"
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_verificar.txt | grep -cF '[FALLA]'
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_verificar.txt | grep -cF '(= esperado)'
tr -d '\r' < 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_verificar.txt | tail -1
exit 0
