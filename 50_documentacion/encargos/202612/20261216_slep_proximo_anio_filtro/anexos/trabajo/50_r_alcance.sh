echo "diff_tareas=$(git diff --name-only ee42044 HEAD | LC_ALL=C sort | wc -l)"
git status --porcelain --untracked-files=all | grep -v -e '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_log.md$' -e '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/' | LC_ALL=C sort
echo "encargo_md5=$(md5sum 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_encargo.md | cut -d' ' -f1)"
exit 0
