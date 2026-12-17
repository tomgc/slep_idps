bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo="$(git rev-parse --show-toplevel)" --validar=50_documentacion/encargos/202612/20261217_ficha_paso_adelante/50_log.md > 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_indexar_validar.txt 2>&1; echo $?'
exit 0
