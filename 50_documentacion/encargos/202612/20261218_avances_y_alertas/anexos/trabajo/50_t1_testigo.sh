echo "motor_alertas=$(grep -o 'ALERTAS_B64 = "' 40_salidas/motor_idps.html | wc -l)"
echo "publicado_alertas=$(grep -o 'ALERTAS_B64 = "' docs/index.html | wc -l)"
exit 0
