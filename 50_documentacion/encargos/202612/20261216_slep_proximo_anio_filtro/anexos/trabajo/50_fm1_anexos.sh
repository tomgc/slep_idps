find 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos -maxdepth 1 -type f ! -name '50_medir_*' -exec md5sum {} + | sed 's/ [*]/  /' | LC_ALL=C sort -k2
