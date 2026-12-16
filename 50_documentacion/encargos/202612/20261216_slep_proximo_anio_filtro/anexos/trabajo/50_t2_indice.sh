git rm --cached -q -- 20_insumos/auxiliares/listado_slep_2026.xlsx; echo "rm_cached=$?"
git add -f -- 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx 2>/dev/null; echo "add_f=$?"
test -f 20_insumos/auxiliares/listado_slep_2026.xlsx; echo "listado_en_disco=$?"
git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/' | LC_ALL=C sort
exit 0
