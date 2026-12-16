for r in 10_utils/babel.min.js 10_utils/d3.min.js 10_utils/pako.min.js 10_utils/react-dom.production.min.js 10_utils/react.production.min.js; do
  git diff --ignore-cr-at-eol --quiet -- "$r"; a=$?
  git diff --cached --quiet -- "$r"; b=$?
  echo "$(basename "$r") difcont=$a indice=$b blob_arbol=$(git hash-object --no-filters "$r") blob_head=$(git rev-parse "HEAD:$r") cr=$(tr -cd '\r' < "$r" | wc -c)"
done
exit 0
