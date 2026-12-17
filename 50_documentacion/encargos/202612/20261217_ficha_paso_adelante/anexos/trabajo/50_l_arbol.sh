echo "status_resto=$(git status --porcelain --untracked-files=all | grep -v -e '^?? 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/50_log.md$' -e '^?? 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/' | wc -l)"
echo "hash_final=$(git rev-parse --short HEAD)"
exit 0
