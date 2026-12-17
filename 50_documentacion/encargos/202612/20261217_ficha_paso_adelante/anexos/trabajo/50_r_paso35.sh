tr -d '\r' < 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_paso35.txt | awk '/RBD <omitido>/{o++} /^[[:space:]]*RBD [0-9]/{r++} /\[ERROR\]|^Error/{e++} END{print "omitidos=" o+0; print "rbd_numero=" r+0; print "errores=" e+0}'
exit 0
