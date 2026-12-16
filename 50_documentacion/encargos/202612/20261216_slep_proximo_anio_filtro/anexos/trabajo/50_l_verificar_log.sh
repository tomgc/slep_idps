L=50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_log.md
ls -ln 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_log.md && wc -l 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_log.md
echo "primera=$(head -1 "$L" | tr -d '\r')"
if [ "$(tail -c 1 "$L" | wc -l)" -eq 1 ]; then echo "termina_salto=1"; else echo "termina_salto=0"; fi
echo "fases=$(grep -c '^### FASE' "$L")"
echo "esperados=$(grep -c '^esperado:' "$L")"
echo "faltante_esperado=$(grep -c '^- faltante: esperado de' "$L")"
echo "obtenidos=$(grep -c '^obtenido:' "$L")"
echo "bloque_j=$(grep -c '^## J' "$L")"
echo "j_sin_rellenar=$(grep -c '(lo rellena FASE L)' "$L")"
Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/medir.R" --revisar=50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_log.md 2>&1 | tr -d '\r' | tail -3
exit 0
