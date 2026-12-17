git diff --name-only f70d69f HEAD 2>/dev/null | LC_ALL=C sort
echo "status_resto=$(git status --porcelain --untracked-files=all | grep -v -e '^?? 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/50_log.md$' -e '^?? 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/' | wc -l)"
echo "encargo_md5=$(md5sum 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/50_encargo.md | cut -d' ' -f1)"
exit 0
