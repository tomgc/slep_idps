echo "motor_fichaRbd=$(grep -o fichaRbd 40_salidas/motor_idps.html | wc -l)"
echo "publicado_fichaRbd=$(grep -o fichaRbd docs/index.html | wc -l)"
exit 0
