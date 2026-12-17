grep -E '^(sesion_abierta|maquina):' 50_documentacion/activa/ESTADO.md | tr -d '\r' | LC_ALL=C sort
exit 0
