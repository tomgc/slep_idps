T="$(git log -1 --format=%h --grep='^feat(catalogos): slep que asumen')"
echo "hash_t2=$T"
for p in 33_construir_catalogos:30_procesamiento/33_construir_catalogos.R:50_33_construir_catalogos.R verificar_motor:tests/verificar_motor.R:50_verificar_motor.R documentar:50_documentacion/suite/documentar.R:50_documentar.R; do
  n="${p%%:*}"; resto="${p#*:}"; r="${resto%%:*}"; a="${resto#*:}"
  h="$(git show "HEAD:$r" | md5sum | cut -d' ' -f1)"
  x="$(md5sum "50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/$a" | cut -d' ' -f1)"
  if [ "$h" = "$x" ]; then echo "${n}_head_igual_anexo=1"; else echo "${n}_head_igual_anexo=0"; fi
done
git show --numstat --format= "$T" -- 30_procesamiento/33_construir_catalogos.R tests/verificar_motor.R 50_documentacion/suite/documentar.R | tr '\t' ' '
git show --name-status --format= "$T" | tr '\t' ' ' | LC_ALL=C sort
exit 0
