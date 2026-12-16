printf 'rut %s%s\n' '12.345.678' '-5' > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_plantado.txt
grep -rlE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]' 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_plantado.txt | wc -l
exit 0
