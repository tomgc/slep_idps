for r in 30_procesamiento/33_construir_catalogos.R tests/verificar_motor.R 50_documentacion/suite/documentar.R 20_insumos/auxiliares/listado_slep_2026.xlsx 40_salidas/intermedios/sleps_chile.parquet 40_salidas/intermedios/comunas_chile.parquet 40_salidas/intermedios/establecimientos_chile.parquet 40_salidas/intermedios/catalogo_idps.parquet 40_salidas/motor_idps.html docs/index.html; do
  echo "$r $(md5sum "$r" | cut -d' ' -f1) $(git show "HEAD:$r" | md5sum | cut -d' ' -f1)"
done
echo "xlsx_md5=$(md5sum 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx | cut -d' ' -f1)"
git ls-files --error-unmatch 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx > /dev/null 2>&1; echo "xlsx_versionado=$?"
git check-ignore -q 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx; echo "xlsx_ignorado=$?"
exit 0
