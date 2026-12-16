echo "status_fuera_expediente=$(git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/' | LC_ALL=C sort | wc -l)"
git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/' | LC_ALL=C sort
echo "encargo_md5=$(md5sum 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_encargo.md | cut -d' ' -f1)"
exit 0
