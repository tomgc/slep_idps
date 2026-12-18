H="$(git log -1 --format=%h --grep='^feat(alertas): pestana avances y alertas')"
git show --numstat --format= "$H" | tr '\t' ' ' | LC_ALL=C sort -k3
exit 0
