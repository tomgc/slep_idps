for p in babel:10_utils/babel.min.js d3:10_utils/d3.min.js pako:10_utils/pako.min.js react-dom:10_utils/react-dom.production.min.js react:10_utils/react.production.min.js; do
  n="${p%%:*}"; r="${p#*:}"
  git diff --cached --quiet -- "$r"; b=$?
  echo "$n indice=$b blob_arbol=$(git hash-object --no-filters "$r") blob_head=$(git rev-parse "HEAD:$r") cr=$(tr -cd '\r' < "$r" | wc -c)"
done
exit 0
