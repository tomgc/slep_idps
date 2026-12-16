echo "preparados_encargos=$(git diff --cached --name-only -- 50_documentacion/encargos/ 2>/dev/null | wc -l)"
echo "preparados_fuera=$(git diff --cached --name-only 2>/dev/null | grep -v '^50_documentacion/encargos/' | wc -l)"
echo "sin_seguimiento_expediente=$(git status --porcelain --untracked-files=all -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/ | grep -c '^?? ')"
echo "log_sin_preparar=$(git diff --name-only -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_log.md 2>/dev/null | wc -l)"
exit 0
