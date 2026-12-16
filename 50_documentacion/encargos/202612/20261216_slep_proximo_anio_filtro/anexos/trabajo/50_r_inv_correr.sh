bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_invariantes.sh > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_invariantes.txt 2>&1; c=$?
echo "codigo=$c"
echo "lineas=$(wc -l < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_invariantes.txt)"
exit 0
