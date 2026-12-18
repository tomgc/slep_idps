H="$(git log -1 --format=%h --grep='^fix(alertas): porcentajes sin espacio')"
echo "alertas=$(git show "$H":10_utils/10_alertas.R | md5sum | cut -d' ' -f1)"
echo "test=$(git show "$H":tests/test_alertas.R | md5sum | cut -d' ' -f1)"
echo "template=$(git show "$H":30_procesamiento/35_motor_template.html | md5sum | cut -d' ' -f1)"
echo "decision=$(git show "$H":50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md | md5sum | cut -d' ' -f1)"
git show --numstat --format= "$H" | tr '\t' ' ' | LC_ALL=C sort -k3
echo "t1_pct_espacio_motor=$(git show "$H":40_salidas/motor_idps.html | grep -o '[0-9] %' | wc -l)"
echo "ini_pct_espacio_pub=$(git show 17919f9:docs/index.html | grep -o '[0-9] %' | wc -l)"
echo "t1_pct_pegado_motor=$(git show "$H":40_salidas/motor_idps.html | grep -o 'el 100%' | wc -l)"
echo "ini_pct_pegado_pub=$(git show 17919f9:docs/index.html | grep -o 'el 100%' | wc -l)"
exit 0
