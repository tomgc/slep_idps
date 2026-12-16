cp -- 40_salidas/motor_idps.html docs/index.html
md5sum 40_salidas/motor_idps.html | cut -d' ' -f1
md5sum docs/index.html | cut -d' ' -f1
exit 0
