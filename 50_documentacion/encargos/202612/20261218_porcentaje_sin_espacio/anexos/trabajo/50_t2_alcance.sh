echo "encargo_md5=$(md5sum 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/50_encargo.md | cut -d' ' -f1)"
git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/' | LC_ALL=C sort
exit 0
