for r in 30_procesamiento/35_motor_template.html 40_salidas/motor_idps.html docs/index.html tests/verificar_motor.R 30_procesamiento/35_generar_motor_html.R; do
  echo "$r $(md5sum "$r" | cut -d' ' -f1) $(git show "HEAD:$r" | md5sum | cut -d' ' -f1)"
done
exit 0
