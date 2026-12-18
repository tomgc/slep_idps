bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo="$(git rev-parse --show-toplevel)" --escribir > 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_indexar_escribir.txt 2>&1; echo $?'
if [ -n "$(git status --porcelain -- 50_documentacion/encargos/50_indice_encargos.md)" ]; then git add -- 50_documentacion/encargos/50_indice_encargos.md 2>/dev/null; echo "indice_cambio=1 add=$?"; else echo "indice_cambio=0"; fi
exit 0
