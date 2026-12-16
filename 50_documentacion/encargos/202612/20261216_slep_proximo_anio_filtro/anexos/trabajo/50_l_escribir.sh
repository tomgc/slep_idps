bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo="$(git rev-parse --show-toplevel)" --escribir > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_l_indexar_escribir.txt 2>&1; echo "escribir=$?"'
s="$(git status --porcelain -- 50_documentacion/encargos/50_indice_encargos.md)"
echo "indice_status=$s"
if [ -n "$s" ]; then git add -- 50_documentacion/encargos/50_indice_encargos.md 2>/dev/null; echo "add_indice=$?"; fi
bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_privacidad.sh > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_l_privacidad.txt 2>&1
cat 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_l_privacidad.txt
git add -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_l_indexar_escribir.txt 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_l_privacidad.txt 2>/dev/null; echo "add_d=$?"
exit 0
