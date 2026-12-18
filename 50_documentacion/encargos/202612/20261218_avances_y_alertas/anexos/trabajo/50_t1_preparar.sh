git add -- 10_utils/10_alertas.R tests/test_alertas.R 30_procesamiento/35_generar_motor_html.R 30_procesamiento/35_motor_template.html 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md 2>/dev/null; echo "add=$?"
git add -u -- 40_salidas/motor_idps.html 2>/dev/null; echo "add_u=$?"
git diff --cached --name-only 2>/dev/null | LC_ALL=C sort
exit 0
