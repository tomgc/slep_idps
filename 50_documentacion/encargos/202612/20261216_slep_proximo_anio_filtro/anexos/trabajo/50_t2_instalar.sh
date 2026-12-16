cp -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/50_33_construir_catalogos.R 30_procesamiento/33_construir_catalogos.R
cp -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/50_verificar_motor.R tests/verificar_motor.R
cp -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/50_documentar.R 50_documentacion/suite/documentar.R
md5sum 30_procesamiento/33_construir_catalogos.R | cut -d' ' -f1
md5sum tests/verificar_motor.R | cut -d' ' -f1
md5sum 50_documentacion/suite/documentar.R | cut -d' ' -f1
git diff --numstat -- 30_procesamiento/33_construir_catalogos.R tests/verificar_motor.R 50_documentacion/suite/documentar.R 2>/dev/null | tr '\t' ' '
exit 0
