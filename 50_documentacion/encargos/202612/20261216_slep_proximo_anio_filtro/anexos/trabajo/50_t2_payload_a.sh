tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_payload.txt | grep -E '^[A-Za-z0-9_./]+=' | sed -n '1,12p'
exit 0
