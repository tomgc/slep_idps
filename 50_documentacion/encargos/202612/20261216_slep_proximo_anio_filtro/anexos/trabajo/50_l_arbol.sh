git status --porcelain --untracked-files=all | grep -v -e '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_log.md$' -e '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/' | LC_ALL=C sort
echo "hash_final=$(git rev-parse --short HEAD)"
echo "commits_tras_inicial=$(git log ee42044..HEAD --oneline | wc -l)"
exit 0
