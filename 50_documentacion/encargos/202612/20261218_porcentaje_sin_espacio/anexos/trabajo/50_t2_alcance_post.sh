echo "status_fuera=$(git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/' | wc -l)"
git show --name-only --format= HEAD | LC_ALL=C sort
exit 0
