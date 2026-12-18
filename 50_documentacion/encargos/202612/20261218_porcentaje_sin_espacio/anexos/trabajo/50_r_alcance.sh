git diff --name-only 17919f9 HEAD | LC_ALL=C sort
echo "status_fuera=$(git status --porcelain --untracked-files=all | grep -v -e '^?? 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/50_log.md$' -e '^?? 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/' | wc -l)"
echo "encargo_md5=$(md5sum 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/50_encargo.md | cut -d' ' -f1)"
exit 0
