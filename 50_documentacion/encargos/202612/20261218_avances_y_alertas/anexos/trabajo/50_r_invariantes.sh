echo "== candado1"
git rev-parse --short origin/main
bash -c 'git reflog show --format=%h refs/remotes/origin/main | wc -l'
bash -c 'set -o pipefail; GIT_TERMINAL_PROMPT=0 git ls-remote origin refs/heads/main | cut -c1-7; echo $?'
echo "== candado2"
git diff --name-only 8c7ba23~1 HEAD | grep -vxF -e 10_utils/10_alertas.R -e tests/test_alertas.R -e 30_procesamiento/35_generar_motor_html.R -e 30_procesamiento/35_motor_template.html -e 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md -e 40_salidas/motor_idps.html -e docs/index.html -e 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_encargo.md -e '50_documentacion/encargos/50_indice_encargos.md' | grep -v '^50_documentacion/encargos/202612/20261218_avances_y_alertas/' | wc -l
git status --porcelain --untracked-files=all | grep -v '^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/' | wc -l
echo "== candado3"
tr -d '\r' < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_verificar.txt | grep -cF '(= esperado)'
git diff --name-only 8c7ba23~1 HEAD -- tests/verificar_motor.R tests/verificar_motor_helpers.R 10_utils/10_configuracion.R 40_salidas/intermedios/ 20_insumos/ | wc -l
echo "== candado4"
git ls-files | grep -ciE '\.(xlsx|xls|xlsm|csv|tsv|parquet|feather|rds|rdata|sav|dta|db|duckdb|sqlite|zip|rar)$'
echo "== candado5"
bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h2.sh
echo "== candado6"
git log --format=%B 8c7ba23~1..HEAD | grep -ciE 'co-authored|claude|anthropic|generated with'
git log --format=%b 8c7ba23~1..HEAD | grep -c .
git log --format=%s 8c7ba23~1..HEAD | grep -cE '[0-9]{4}'
git log --format='%an %ae %cn %ce' 8c7ba23~1..HEAD | grep -ciE 'claude|anthropic'
echo "== candado7"
bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_anexos.sh
echo "== candado8"
bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_privacidad.sh
exit 0
