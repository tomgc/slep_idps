for r in 10_utils/babel.min.js 10_utils/d3.min.js 10_utils/pako.min.js 10_utils/react-dom.production.min.js 10_utils/react.production.min.js; do
  git diff --ignore-cr-at-eol --quiet -- "$r"; a=$?
  git diff --cached --quiet -- "$r"; b=$?
  echo "$(basename "$r") difcont=$a indice=$b blob_arbol=$(git hash-object --no-filters "$r") blob_head=$(git rev-parse "HEAD:$r") cr=$(tr -cd '\r' < "$r" | wc -c)"
done > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t1_antes.txt
ok="$(grep -c ' difcont=0 indice=0 ' 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t1_antes.txt)"
if [ "$ok" = 5 ]; then
  touch -- 10_utils/babel.min.js 10_utils/d3.min.js 10_utils/pako.min.js 10_utils/react-dom.production.min.js 10_utils/react.production.min.js
  git -c core.autocrlf=false checkout -- 10_utils/babel.min.js 10_utils/d3.min.js 10_utils/pako.min.js 10_utils/react-dom.production.min.js 10_utils/react.production.min.js
  echo "checkout=$?"
else
  echo checkout=no_ejercido
fi
iguales=0
cr_total=0
for r in 10_utils/babel.min.js 10_utils/d3.min.js 10_utils/pako.min.js 10_utils/react-dom.production.min.js 10_utils/react.production.min.js; do
  if [ "$(git hash-object --no-filters "$r")" = "$(git rev-parse "HEAD:$r")" ]; then iguales=$((iguales + 1)); fi
  cr_total=$((cr_total + $(tr -cd '\r' < "$r" | wc -c)))
done
echo "iguales=$iguales"
echo "cr_total=$cr_total"
echo "status_js=$(git status --porcelain -- 10_utils | wc -l)"
exit 0
