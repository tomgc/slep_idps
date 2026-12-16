touch -- 40_salidas/intermedios/comunas_chile.parquet
git -c core.autocrlf=false checkout -- 40_salidas/intermedios/comunas_chile.parquet
touch -- 40_salidas/intermedios/establecimientos_chile.parquet
git -c core.autocrlf=false checkout -- 40_salidas/intermedios/establecimientos_chile.parquet
touch -- 40_salidas/intermedios/catalogo_idps.parquet
git -c core.autocrlf=false checkout -- 40_salidas/intermedios/catalogo_idps.parquet
md5sum 40_salidas/intermedios/comunas_chile.parquet | cut -d' ' -f1
md5sum 40_salidas/intermedios/establecimientos_chile.parquet | cut -d' ' -f1
md5sum 40_salidas/intermedios/catalogo_idps.parquet | cut -d' ' -f1
exit 0
