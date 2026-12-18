bash -c 'H="$(git config --get --type=path core.hooksPath)"; printf "refs/heads/main %s refs/heads/main %s\n" "$(git rev-parse HEAD)" "$(git rev-parse origin/main)" | "$H/pre-push" origin simulacion > 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_prepush.txt 2>&1; echo $?'
exit 0
