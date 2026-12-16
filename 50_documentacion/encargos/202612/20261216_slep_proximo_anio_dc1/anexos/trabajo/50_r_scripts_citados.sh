n=0; f=0
for s in $(grep -oE '50_[A-Za-z0-9_]+\.(sh|R)' 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_log.md | LC_ALL=C sort -u); do
  n=$((n + 1))
  if [ ! -f "50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/$s" ] && [ ! -f "50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/$s" ]; then f=$((f + 1)); echo "falta=$s"; fi
done
echo "citados=$n"
echo "faltantes=$f"
exit 0
