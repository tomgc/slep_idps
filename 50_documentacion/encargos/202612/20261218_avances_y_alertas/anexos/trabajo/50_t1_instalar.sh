cp -- 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_10_alertas.R 10_utils/10_alertas.R
cp -- 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_test_alertas.R tests/test_alertas.R
cp -- 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_35_generar_motor_html.R 30_procesamiento/35_generar_motor_html.R
cp -- 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_35_motor_template.html 30_procesamiento/35_motor_template.html
cp -- 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_decision_avances_y_alertas.md 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md
echo "10_utils/10_alertas.R $(md5sum 10_utils/10_alertas.R | cut -d' ' -f1)"
echo "tests/test_alertas.R $(md5sum tests/test_alertas.R | cut -d' ' -f1)"
echo "30_procesamiento/35_generar_motor_html.R $(md5sum 30_procesamiento/35_generar_motor_html.R | cut -d' ' -f1)"
echo "30_procesamiento/35_motor_template.html $(md5sum 30_procesamiento/35_motor_template.html | cut -d' ' -f1)"
echo "50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md $(md5sum 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md | cut -d' ' -f1)"
git diff --numstat -- 30_procesamiento/35_generar_motor_html.R 30_procesamiento/35_motor_template.html 2>/dev/null | tr '\t' ' '
exit 0
