Rscript -e 'source(here::here("00_build.R")); run_all(only = 33L)' > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_paso33.txt 2>&1; c=$?
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_paso33.txt
echo "codigo=$c"
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_paso33.txt | grep -cE '\[ERROR\]|^Error'
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_paso33.txt | grep -cE '^(Error|Warning|Aviso|Mensajes? de aviso|There w(as|ere) |Hubo [0-9])'
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_paso33.txt | grep -cF 'ANIO_EN_CURSO'
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_paso33.txt | grep -oE 'OK: [0-9]+ SLEPs, [0-9]+ establecimientos'
exit 0
