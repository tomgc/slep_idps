git diff --name-only 8c7ba23 HEAD | LC_ALL=C sort
echo "status_fuera=$(git status --porcelain --untracked-files=all | grep -v -e '^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md$' -e '^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/' | wc -l)"
echo "encargo_md5=$(md5sum 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_encargo.md | cut -d' ' -f1)"
exit 0
