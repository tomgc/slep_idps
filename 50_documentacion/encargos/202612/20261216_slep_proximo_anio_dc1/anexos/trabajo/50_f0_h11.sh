Rscript 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/50_rut_xlsx.R 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_rut.txt 2> 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_rut_err.txt
c=$?
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_rut.txt 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_rut_err.txt
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_rut.txt | grep -E '^(control_dispara|control_gemelo_en_falso|hojas|celdas_leidas|rut_celdas|codigo)='
exit 0
