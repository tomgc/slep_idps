printf 'rut %s%s\n' '12.345.678' '-5' > 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_plantado.txt
printf 'ruta %s%s\n' 'C:' '/x' >> 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_plantado.txt
grep -rlE '[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_plantado.txt | wc -l
grep -rlE '((^|[^A-Za-z])[A-Za-z]:[/\\]|/[Uu]sers/|/h[o]me/|[Aa]pp[Dd]ata)' 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_plantado.txt | wc -l
exit 0
