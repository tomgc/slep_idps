cp -- 40_salidas/motor_idps.html docs/index.html
md5sum 40_salidas/motor_idps.html docs/index.html | sed 's/ [*]/  /'
cmp -s 40_salidas/motor_idps.html docs/index.html; echo "iguales=$?"
echo "publicado_fichaRbd=$(grep -o fichaRbd docs/index.html | wc -l)"
exit 0
