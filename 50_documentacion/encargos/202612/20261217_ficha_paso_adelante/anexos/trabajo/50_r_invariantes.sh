echo "== candado1"
git rev-parse --short origin/main
git reflog show --format=%h refs/remotes/origin/main | wc -l
bash -c 'set -o pipefail; GIT_TERMINAL_PROMPT=0 git ls-remote origin refs/heads/main | cut -c1-7; echo $?'
echo "== candado2"
git diff --name-only f70d69f~1 HEAD 2>/dev/null | grep -vxF -e 30_procesamiento/35_motor_template.html -e 40_salidas/motor_idps.html -e docs/index.html -e 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/50_encargo.md -e '50_documentacion/encargos/50_indice_encargos.md' | grep -v '^50_documentacion/encargos/202612/20261217_ficha_paso_adelante/' | wc -l
git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/' | wc -l
echo "== candado3"
tr -d '\r' < 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar.txt | grep -cF '(= esperado)'
git diff --name-only f70d69f~1 HEAD -- tests/ 40_salidas/intermedios/ 20_insumos/ 2>/dev/null | wc -l
echo "== candado4"
git ls-files | grep -ciE '\.(xlsx|xls|xlsm|csv|tsv|parquet|feather|rds|rdata|sav|dta|db|duckdb|sqlite|zip|rar)$'
echo "== candado5"
bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h2.sh
echo "== candado6"
git log --format=%B f70d69f~1..HEAD | grep -ciE 'co-authored|claude|anthropic|generated with'
git log --format=%b f70d69f~1..HEAD | grep -c .
git log --format=%s f70d69f~1..HEAD | grep -cE '[0-9]{4}'
git log --format='%an %ae %cn %ce' f70d69f~1..HEAD | grep -ciE 'claude|anthropic'
echo "== candado7"
bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_anexos.sh
echo "== candado8"
bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_privacidad.sh
exit 0
