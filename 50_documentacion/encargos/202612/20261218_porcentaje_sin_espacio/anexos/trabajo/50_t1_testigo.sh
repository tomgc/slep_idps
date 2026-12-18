echo "pct_espacio_motor=$(grep -o '[0-9] %' 40_salidas/motor_idps.html | wc -l)"
echo "pct_espacio_pub=$(grep -o '[0-9] %' docs/index.html | wc -l)"
echo "pct_pegado_motor=$(grep -o 'el 100%' 40_salidas/motor_idps.html | wc -l)"
echo "pct_pegado_pub=$(grep -o 'el 100%' docs/index.html | wc -l)"
exit 0
