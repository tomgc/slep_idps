Rscript -e 'source(here::here("00_build.R")); run_all(only = 35L)' > 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_paso35.txt 2>&1
c=$?
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_paso35.txt
LC_ALL=C sed -i -E 's/^([[:space:]]*RBD )[0-9]+: .*/\1<omitido>/' 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_paso35.txt
echo "codigo=$c"
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_paso35.txt | grep -cE '\[ERROR\]|^Error'
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_paso35.txt | awk -f 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/50_avisos.awk
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_paso35.txt | grep -cE '^[[:space:]]*RBD [0-9]'
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_paso35.txt | grep -cF 'RBD <omitido>'
exit 0
