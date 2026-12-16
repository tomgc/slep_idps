Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/50_0_entorno_esperado.txt > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_fm1_entorno.txt 2> 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_fm1_entorno_err.txt; c=$?
echo "codigo=$c"
grep -E '^(difiere|comparadas|var\.)' 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_fm1_entorno.txt | tr -d '\r' | tr '|' ','
exit 0
