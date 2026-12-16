L=50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_log.md
ls -ln 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_log.md | sed 's/^[^ ]* *[0-9]* *[0-9]* *[0-9]* */tam=/' | cut -d' ' -f1
wc -l < "$L"
echo "primera=$(head -1 "$L" | tr -d '\r')"
if [ "$(tail -c 1 "$L" | wc -l)" -eq 1 ]; then echo "salto_final=1"; else echo "salto_final=0"; fi
echo "fases=$(grep -c '^### FASE' "$L")"
e=$(grep -c '^esperado:' "$L"); f=$(grep -c '^- faltante: esperado de' "$L"); o=$(grep -c '^obtenido:' "$L")
echo "esperados=$e faltantes_esperado=$f obtenidos=$o"
echo "j=$(grep -c '^## J' "$L") j_sin_rellenar=$(grep -c '^(lo rellena FASE L)' "$L")"
exit 0
