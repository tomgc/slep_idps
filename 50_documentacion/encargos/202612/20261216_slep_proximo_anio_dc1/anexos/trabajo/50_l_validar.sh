bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo="$(git rev-parse --show-toplevel)" --validar=50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_log.md > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_l_indexar_validar.txt 2>&1; echo $?'
exit 0
