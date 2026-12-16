echo "encargo_md5=$(md5sum 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_encargo.md | cut -d' ' -f1)"
git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/' | LC_ALL=C sort
exit 0
