# Pendientes: sesión 37 (insumo de la §11 del traspaso v36)

## Publicación del sitio

Espera la condición común: los tres productos con el mismo catálogo (`2992 07719a36f9949145de8631d4b5ddd2dd`) y la revisión del titular. Ensayada en una copia el 2026-12-30. Va en un solo commit:

1. Copiar `40_salidas/motor_idps.html` (md5 `2332536fb89b86e04f00a6be2b7699b6`) sobre `docs/index.html`.
2. En `tests/verificar_motor.R`, `HASH_PUBLICADO <- NULL`, y retirar el comentario de la línea anterior.
3. `Rscript tests/verificar_motor.R`: «todo cuadra», con los dos archivos iguales.

En el sitio cambian cuatro SLEP (Antofagasta, Valle Cachapoal, La Quebrada y Talagante), que quedan sin las cinco comunas que postergaron su traspaso: su composición, sus promedios en todos los años y sus textos de «Avances y alertas». Ninguna cifra de un establecimiento cambia.

## Para el traspaso v36

- **Superado:** la revisión de la pestaña «Avances y alertas» publicada y la prueba en Safari de iPhone (pendientes 1 y 2 del traspaso v35). El titular las dio por aprobadas el 2026-12-30 y pidió no volver a preguntar.
- **Resuelto:** los pendientes 6 (línea de `mktemp`) y 7 (año de traspaso) del traspaso v35, y del 3, los desvíos de estructura y la línea `!` de la planilla.
- **Fin de línea (`.gitattributes`):** en el repositorio solo quedan con CRLF 31 anexos de encargos, que son evidencia. Va en un cambio propio.
- **Cada enero:** revisar `ANIO_EN_CURSO`. Con 2028 entran los 12 SLEP que la planilla pone en ese año.
- **Al llegar el directorio de 2027:** poner `ANIO_DATOS_VIGENTE` y `MES_DATOS_VIGENTE` según lo que traiga. Si no calzan con la dependencia de alguna comuna, el paso 33 se detiene y lo dice.
- **Las cinco comunas que postergaron:** el Ministerio las evalúa cada año. Faltan los números de sus resoluciones.
- **Calbuco y Requínoa:** sin resolución de su apelación al 2026-12-30.
- **Santo Domingo:** la planilla dice `2035-1` y su observación, julio de 2027. Hoy queda fuera del catálogo.
- **Anexos del encargo `20261229_traspaso_slep_2027`:** los `50_comparar_*.R` leen el archivo de corrección retirado. Quedan como evidencia.
- **Coordinación con los otros dos productos:** en `claude/tablero_productos_simce.md`, del Project.
