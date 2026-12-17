Rscript tests/verificar_motor.R > 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar.txt 2> 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar_err.txt; c=$?
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar.txt 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar_err.txt
echo "codigo=$c"
tr -d '\r' < 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar.txt | grep -cF '[FALLA]'
tr -d '\r' < 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar.txt | grep -cF '(= esperado)'
tr -d '\r' < 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar.txt | grep -cF 'el mismo archivo'
tr -d '\r' < 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar.txt | tail -1
exit 0
