n=0; e=0
while IFS= read -r f; do
  git add -- "$f" 2>/dev/null
  if [ $? -eq 0 ]; then n=$((n + 1)); else e=$((e + 1)); fi
done < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_l_lista.txt
echo "agregados=$n errores=$e"
exit 0
