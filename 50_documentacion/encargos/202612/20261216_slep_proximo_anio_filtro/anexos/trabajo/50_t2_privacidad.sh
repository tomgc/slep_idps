grep -rlE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]' 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro | wc -l
grep -rlE '([A-Za-z]:[/\\][Uu]sers|/[Uu]sers/|/h[o]me/)' 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro | wc -l
e="$(git config --get user.email)"; if [ -n "$e" ]; then grep -rlF "$e" 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro | wc -l; else echo 0; fi
exit 0
