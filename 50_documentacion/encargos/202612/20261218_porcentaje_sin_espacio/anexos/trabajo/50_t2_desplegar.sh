cp -- 40_salidas/motor_idps.html docs/index.html
cmp -s 40_salidas/motor_idps.html docs/index.html; echo "iguales=$?"
echo "pct_espacio_pub=$(grep -o '[0-9] %' docs/index.html | wc -l)"
echo "pct_pegado_pub=$(grep -o 'el 100%' docs/index.html | wc -l)"
exit 0
