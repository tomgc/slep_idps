NODE_PATH=../slep_servicio_educativo_regional/node_modules node 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_paso_alertas.js docs/index.html > 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_fm1_paso.txt 2> 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_fm1_paso_err.txt; c=$?; echo "codigo_node=$c"
tr -d '\r' < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_fm1_paso.txt | grep -E '^navegador='
tr -d '\r' < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_fm1_paso.txt | grep -E '^(pestana_existe|excepciones|errores_pagina|peticiones_red|codigo)='
exit 0
