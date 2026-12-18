K="$HERRAMIENTAS_DEV_PATH"
echo "medir.R $(md5sum "$K/encargos_autonomos/medir.R" | cut -d' ' -f1) $(git --no-optional-locks -C "$K" rev-parse HEAD:encargos_autonomos/medir.R)"
echo "sonda_entorno.R $(md5sum "$K/encargos_autonomos/sonda_entorno.R" | cut -d' ' -f1) $(git --no-optional-locks -C "$K" rev-parse HEAD:encargos_autonomos/sonda_entorno.R)"
echo "98_indexar_encargos.R $(md5sum "$K/encargos_autonomos/98_indexar_encargos.R" | cut -d' ' -f1) $(git --no-optional-locks -C "$K" rev-parse HEAD:encargos_autonomos/98_indexar_encargos.R)"
echo "10_locale.R $(md5sum "$K/plantillas/10_locale.R" | cut -d' ' -f1) $(git --no-optional-locks -C "$K" rev-parse HEAD:plantillas/10_locale.R)"
echo "pre-push $(md5sum "$(git config --get --type=path core.hooksPath)/pre-push" | cut -d' ' -f1)"
echo "kit_modificados_total=$(git --no-optional-locks -C "$K" status --porcelain --untracked-files=no | wc -l)"
echo "kit_head=$(git --no-optional-locks -C "$K" rev-parse --short HEAD)"
exit 0
