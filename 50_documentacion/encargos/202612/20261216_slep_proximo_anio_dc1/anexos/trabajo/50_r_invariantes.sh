echo "== candado1"
git rev-parse --short origin/main
bash -c 'git reflog show --format=%h refs/remotes/origin/main | wc -l'
bash -c 'set -o pipefail; GIT_TERMINAL_PROMPT=0 git ls-remote origin refs/heads/main | cut -c1-7; echo $?'
echo "== candado2"
git diff --name-only b9eac0a~2 HEAD | grep -vxF -e 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_evaluacion.md -e 30_procesamiento/33_construir_catalogos.R -e tests/verificar_motor.R -e 50_documentacion/suite/documentar.R -e 20_insumos/auxiliares/listado_slep_2026.xlsx -e 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx -e 40_salidas/intermedios/sleps_chile.parquet -e 40_salidas/motor_idps.html -e docs/index.html -e 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_encargo.md -e '50_documentacion/encargos/50_indice_encargos.md' | grep -v '^50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/' | wc -l
git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/' | wc -l
echo "== candado3"
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload.txt | grep -E '^(otras_claves_distintas|meta_igual_sin_fecha|estab_columnas_sin_slep_identicas|estab_slep_previo_cambiado|sleps_previos_intactos)='
echo "== candado4"
git ls-files | grep -ciE '\.(xlsx|xls|xlsm|csv|tsv|parquet|feather|rds|rdata|sav|dta|db|duckdb|sqlite|zip|rar)$'
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_rut.txt | grep -E '^rut_celdas='
echo "== candado5"
md5sum 40_salidas/intermedios/comunas_chile.parquet | cut -d' ' -f1
md5sum 40_salidas/intermedios/establecimientos_chile.parquet | cut -d' ' -f1
md5sum 40_salidas/intermedios/catalogo_idps.parquet | cut -d' ' -f1
git diff --name-only b9eac0a HEAD -- 40_salidas/intermedios/ | wc -l
echo "== candado6"
bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h2.sh
echo "== candado7"
git log --format=%B b9eac0a~2..HEAD | grep -ciE 'co-authored|claude|anthropic|generated with'
git log --format=%b b9eac0a~2..HEAD | grep -c .
git log --format=%s b9eac0a~2..HEAD | grep -cE '[0-9]{4}'
git log --format='%an %ae %cn %ce' b9eac0a~2..HEAD | grep -ciE 'claude|anthropic'
echo "== candado8"
bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_anexos.sh
echo "== candado9"
bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_privacidad.sh
exit 0
