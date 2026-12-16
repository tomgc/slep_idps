git show HEAD:tests/verificar_motor.R > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_verificar_head.R
Rscript 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_verificar_head.R > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_verificar.txt 2> 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_verificar_err.txt
c=$?
echo "codigo=$c"
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_verificar.txt 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_verificar_err.txt
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_verificar.txt | grep -cF '[FALLA]'
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_verificar.txt | tail -1
exit 0
