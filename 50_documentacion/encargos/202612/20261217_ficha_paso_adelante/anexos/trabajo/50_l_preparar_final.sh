bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_privacidad.sh > 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_privacidad.txt
cat 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_privacidad.txt
git add -- 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_indexar_escribir.txt 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_privacidad.txt 2>/dev/null; echo "add_final=$?"
echo "preparados=$(git diff --cached --name-only 2>/dev/null | wc -l)"
echo "preparados_fuera=$(git diff --cached --name-only 2>/dev/null | grep -v -e '^50_documentacion/encargos/202612/20261217_ficha_paso_adelante/' -e '^50_documentacion/encargos/50_indice_encargos.md$' | wc -l)"
echo "sin_seguimiento=$(git ls-files --others --exclude-standard -- 50_documentacion/encargos/202612/20261217_ficha_paso_adelante | wc -l)"
echo "sin_preparar=$(git diff --name-only 2>/dev/null | wc -l)"
exit 0
