echo "status_fuera=$(git status --porcelain --untracked-files=all | grep -v -e '^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md$' -e '^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/' | wc -l)"
exit 0
