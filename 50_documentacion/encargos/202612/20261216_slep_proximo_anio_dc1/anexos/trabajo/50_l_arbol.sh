echo "status_fuera=$(git status --porcelain --untracked-files=all | grep -v -e '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_log.md$' -e '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/' | wc -l)"
echo "hash_final=$(git rev-parse --short HEAD)"
exit 0
