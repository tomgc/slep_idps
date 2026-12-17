cp -- 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/50_35_motor_template.html 30_procesamiento/35_motor_template.html
md5sum 30_procesamiento/35_motor_template.html | cut -d' ' -f1
git diff --numstat -- 30_procesamiento/35_motor_template.html 2>/dev/null | tr '\t' ' '
exit 0
