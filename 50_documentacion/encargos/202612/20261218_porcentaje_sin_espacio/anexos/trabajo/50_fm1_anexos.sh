find 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos -maxdepth 1 -type f ! -name '50_medir_*' -exec md5sum {} + | sed 's/ [*]/  /' | LC_ALL=C sort -k2
