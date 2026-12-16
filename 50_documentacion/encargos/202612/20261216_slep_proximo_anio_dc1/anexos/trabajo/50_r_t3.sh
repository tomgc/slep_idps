h="$(git show HEAD:docs/index.html | md5sum | cut -d' ' -f1)"
m="$(md5sum 40_salidas/motor_idps.html | cut -d' ' -f1)"
if [ "$h" = "$m" ]; then echo "docs_head_igual_motor=1"; else echo "docs_head_igual_motor=0"; fi
Rscript tests/verificar_motor.R > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_verificar.txt 2> 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_verificar_err.txt
c=$?
echo "codigo=$c"
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_verificar.txt 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_verificar_err.txt
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_verificar.txt | grep -cF '[FALLA]'
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_verificar.txt | tail -1
exit 0
