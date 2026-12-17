n=0; f=0
while IFS= read -r p; do
  n=$((n+1))
  git add -- "$p" 2>/dev/null || f=$((f+1))
done < <(git ls-files --others --exclude-standard -- 50_documentacion/encargos/202612/20261217_ficha_paso_adelante)
echo "agregados=$n"
echo "fallidos=$f"
exit 0
