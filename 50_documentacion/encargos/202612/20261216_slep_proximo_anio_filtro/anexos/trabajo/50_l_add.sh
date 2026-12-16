git add -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_log.md 2>/dev/null; echo "add_log=$?"
git status --porcelain --untracked-files=all -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/ | grep '^?? ' | cut -c4- | while read -r f; do git add -- "$f" 2>/dev/null || echo "fallo_add=$f"; done
echo "sin_seguimiento_restantes=$(git status --porcelain --untracked-files=all -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/ | grep -c '^?? ')"
echo "preparados=$(git diff --cached --name-only 2>/dev/null | wc -l)"
exit 0
