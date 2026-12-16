cmp -s 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/50_33_construir_catalogos.R 30_procesamiento/33_construir_catalogos.R; echo "catalogos_cmp=$?"
cmp -s 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/50_verificar_motor.R tests/verificar_motor.R; echo "verificar_cmp=$?"
cmp -s 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/50_documentar.R 50_documentacion/suite/documentar.R; echo "documentar_cmp=$?"
echo "ok_47_3140=$(tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_paso33.txt | grep -cF 'OK: 47 SLEPs, 3140 establecimientos')"
echo "aviso_fs=$(tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_paso33.txt | grep -cF 'was built under R version')"
exit 0
