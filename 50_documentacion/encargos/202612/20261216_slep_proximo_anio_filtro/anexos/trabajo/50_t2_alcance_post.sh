echo "status_fuera_expediente=$(git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/' | LC_ALL=C sort | wc -l)"
git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/' | LC_ALL=C sort
git show --name-only --format= HEAD | LC_ALL=C sort
git show --name-status --format= HEAD | LC_ALL=C sort | tr '\t' ' '
exit 0
