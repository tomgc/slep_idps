find 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos -maxdepth 1 -type f ! -name '50_medir_*' -exec md5sum {} + | sed 's/ [*]/  /' | LC_ALL=C sort -k2
