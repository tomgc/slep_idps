test -f "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R"; echo "indexador=$?"
test -x "$(git config --get --type=path core.hooksPath)/pre-push"; echo "gancho=$?"
exit 0
