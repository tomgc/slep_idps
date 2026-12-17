bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo="$(git rev-parse --show-toplevel)" --escribir > 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_indexar_escribir.txt 2>&1; echo "escribir=$?"'
s="$(git status --porcelain -- 50_documentacion/encargos/50_indice_encargos.md)"
if [ -n "$s" ]; then git add -- 50_documentacion/encargos/50_indice_encargos.md 2>/dev/null; echo "indice_add=$?"; else echo "indice_sin_cambios=1"; fi
exit 0
