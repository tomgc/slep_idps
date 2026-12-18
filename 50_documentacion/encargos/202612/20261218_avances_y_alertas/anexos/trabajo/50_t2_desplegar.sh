cp -- 40_salidas/motor_idps.html docs/index.html
cmp -s 40_salidas/motor_idps.html docs/index.html; echo "iguales=$?"
echo "publicado_alertas=$(grep -o 'ALERTAS_B64 = "' docs/index.html | wc -l)"
exit 0
