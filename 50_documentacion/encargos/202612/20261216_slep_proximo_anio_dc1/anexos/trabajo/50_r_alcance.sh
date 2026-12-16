git diff --name-only b9eac0a HEAD | LC_ALL=C sort
echo "status_fuera=$(git status --porcelain --untracked-files=all | grep -v -e '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_log.md$' -e '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/' | wc -l)"
echo "encargo_md5=$(md5sum 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_encargo.md | cut -d' ' -f1)"
exit 0
