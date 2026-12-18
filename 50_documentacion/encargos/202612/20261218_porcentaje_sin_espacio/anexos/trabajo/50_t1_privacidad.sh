grep -rlE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio | wc -l
grep -rlE '((^|[^A-Za-z])[A-Za-z]:[/\\]|/[Uu]sers/|/h[o]me/|[Aa]pp[Dd]ata)' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio | wc -l
e="$(git config --get user.email)"; if [ -n "$e" ]; then grep -rlF "$e" 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio | wc -l; else echo 0; fi
exit 0
