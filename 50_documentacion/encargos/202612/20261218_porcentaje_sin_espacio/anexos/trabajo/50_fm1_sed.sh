printf 'here() starts at X\n   RBD 1: X\n' > 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_fm1_sed.txt
sed -i -e '/^here() starts at/d' -e "/^- Project '/d" 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_fm1_sed.txt
LC_ALL=C sed -i -E 's/^([[:space:]]*RBD )[0-9]+: .*/\1<omitido>/' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_fm1_sed.txt
grep -c '^here() starts at' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_fm1_sed.txt
grep -cF 'RBD <omitido>' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_fm1_sed.txt
exit 0
