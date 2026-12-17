h="$(git log -1 --format=%h --grep='^feat(motor): cambiar de establecimiento')"
echo "t1=$h"
echo "tpl_md5=$(git show "$h:30_procesamiento/35_motor_template.html" | md5sum | cut -d' ' -f1)"
git show --numstat --format= "$h" | tr '\t' ' ' | LC_ALL=C sort -k3
echo "motor_t1_fichaRbd=$(git show "$h:40_salidas/motor_idps.html" | grep -o fichaRbd | wc -l)"
echo "inicial_publicado_fichaRbd=$(git show f70d69f:docs/index.html | grep -o fichaRbd | wc -l)"
exit 0
