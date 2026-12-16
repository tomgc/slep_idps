# Estado del repo para H0 y H1 del encargo slep_proximo_anio_filtro (forma de
# 50_f0_repo.sh de E8 de slep_ficha_establecimiento). Solo lectura; salida a
# la terminal, sin rutas absolutas. Argumento: el hash de partida esperado.
echo "rama=$(git rev-parse --abbrev-ref HEAD)"
echo "head=$(git rev-parse --short HEAD)"
echo "origin_main=$(git rev-parse --short origin/main)"
echo "head_es_descendiente=$(git merge-base --is-ancestor "$1" HEAD; echo $?)"
echo "origin_reflog=$(git reflog show --format=%h refs/remotes/origin/main | wc -l)"
echo "adelante=$(git rev-list --count origin/main..HEAD)"
echo "stash=$(git stash list | wc -l)"
git status --porcelain --untracked-files=all | LC_ALL=C sort | sed 's/^/status: /'
