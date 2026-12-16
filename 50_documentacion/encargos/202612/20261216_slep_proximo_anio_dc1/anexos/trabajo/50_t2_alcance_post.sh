echo "status_fuera=$(git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/' | wc -l)"
git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/' | LC_ALL=C sort
git show --name-only --format= HEAD | LC_ALL=C sort
git show --name-status --format= HEAD | tr '\t' ' ' | LC_ALL=C sort
exit 0
