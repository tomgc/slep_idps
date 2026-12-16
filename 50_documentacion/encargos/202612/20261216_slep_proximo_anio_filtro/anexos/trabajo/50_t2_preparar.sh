git add -- 30_procesamiento/33_construir_catalogos.R tests/verificar_motor.R 50_documentacion/suite/documentar.R 2>/dev/null; echo "add=$?"
git add -u -- 40_salidas/intermedios/sleps_chile.parquet 40_salidas/motor_idps.html 2>/dev/null; echo "add_u=$?"
git diff --cached --name-only 2>/dev/null | LC_ALL=C sort
exit 0
