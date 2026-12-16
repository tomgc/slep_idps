i=0; cr=0
for r in 10_utils/babel.min.js 10_utils/d3.min.js 10_utils/pako.min.js 10_utils/react-dom.production.min.js 10_utils/react.production.min.js; do
  if [ "$(git hash-object --no-filters "$r")" = "$(git rev-parse "HEAD:$r")" ]; then i=$((i + 1)); fi
  cr=$((cr + $(tr -cd '\r' < "$r" | wc -c)))
done
echo "iguales=$i"
echo "cr_total=$cr"
echo "status_js=$(git status --porcelain -- 10_utils | wc -l)"
exit 0
