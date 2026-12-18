git add -- 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/50_encargo.md 2>/dev/null; echo "add=$?"
git diff --cached --name-only 2>/dev/null
exit 0
