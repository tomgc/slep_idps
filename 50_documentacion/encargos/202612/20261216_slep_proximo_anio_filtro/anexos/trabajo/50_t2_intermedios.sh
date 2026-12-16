Rscript 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/50_comparar_intermedios.R > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_intermedios.txt 2> 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_intermedios_err.txt
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_intermedios.txt 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_intermedios_err.txt
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_intermedios.txt | grep -E '^[A-Za-z0-9_./]+='
exit 0
