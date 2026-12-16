Rscript 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/50_comparar_payload.R docs/index.html 40_salidas/motor_idps.html 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx 2025 2026 > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload.txt 2> 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload_err.txt
c=$?
echo "codigo=$c"
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload.txt 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload_err.txt
exit 0
