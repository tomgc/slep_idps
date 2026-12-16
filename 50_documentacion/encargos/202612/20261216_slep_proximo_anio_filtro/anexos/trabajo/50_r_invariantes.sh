echo "== candado1"
echo "origin_main=$(git rev-parse --short origin/main)"
echo "origin_reflog=$(git reflog show --format=%h refs/remotes/origin/main | wc -l)"
bash -c 'set -o pipefail; GIT_TERMINAL_PROMPT=0 git ls-remote origin refs/heads/main | cut -c1-7; echo $?'
echo "== candado2"
echo "commits_fuera=$(git diff --name-only ee42044~1 HEAD | grep -vxF -e 30_procesamiento/33_construir_catalogos.R -e tests/verificar_motor.R -e 50_documentacion/suite/documentar.R -e 20_insumos/auxiliares/listado_slep_2026.xlsx -e 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx -e 40_salidas/intermedios/sleps_chile.parquet -e 40_salidas/motor_idps.html -e docs/index.html -e 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_encargo.md -e '50_documentacion/encargos/50_indice_encargos.md' | grep -v '^50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/' | wc -l)"
echo "status_fuera=$(git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/' | wc -l)"
echo "== candado3"
test -f 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_t2_payload.txt; echo "payload_t2_existe=$?"
echo "== candado4"
echo "datos_versionados=$(git ls-files | grep -ciE '\.(xlsx|xls|xlsm|csv|tsv|parquet|feather|rds|rdata|sav|dta|db|duckdb|sqlite|zip|rar)$')"
tr -d '\r' < 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_f0_rut.txt | grep -E '^rut_celdas='
echo "== candado5"
echo "comunas_chile_md5=$(md5sum 40_salidas/intermedios/comunas_chile.parquet | cut -d' ' -f1)"
echo "establecimientos_chile_md5=$(md5sum 40_salidas/intermedios/establecimientos_chile.parquet | cut -d' ' -f1)"
echo "catalogo_idps_md5=$(md5sum 40_salidas/intermedios/catalogo_idps.parquet | cut -d' ' -f1)"
echo "intermedios_commit=$(git diff --name-only ee42044 HEAD -- 40_salidas/intermedios/ | wc -l)"
echo "== candado6"
bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_f0_h2.sh
echo "== candado7"
echo "atribucion=$(git log --format=%B ee42044~1..HEAD | grep -ciE 'co-authored|claude|anthropic|generated with')"
echo "cuerpo=$(git log --format=%b ee42044~1..HEAD | grep -c .)"
echo "cuatro_digitos=$(git log --format=%s ee42044~1..HEAD | grep -cE '[0-9]{4}')"
echo "identidad=$(git log --format='%an %ae %cn %ce' ee42044~1..HEAD | grep -ciE 'claude|anthropic')"
echo "== candado8"
bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_anexos.sh
echo "== candado9"
bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/anexos/trabajo/50_r_privacidad.sh
exit 0
