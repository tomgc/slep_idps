# Pendientes: sesión 37 (insumo de la §11 del traspaso v36)

## Publicación del sitio

Hecha el 2026-12-30 en `de45317`, después de medir el mismo catálogo en los tres productos (`2992 07719a36f9949145de8631d4b5ddd2dd`) y con la autorización del titular. En el sitio abierto, los cuatro SLEP aparecen con «Traspaso 2027», Chacabuco no aparece y Talagante cuenta 26 establecimientos, sin errores en la consola del navegador. `docs/index.html` es el mismo archivo que `40_salidas/motor_idps.html` (md5 `2332536fb89b86e04f00a6be2b7699b6`).

En el sitio cambian cuatro SLEP (Antofagasta, Valle Cachapoal, La Quebrada y Talagante), que quedan sin las cinco comunas que postergaron su traspaso: su composición, sus promedios en todos los años y sus textos de «Avances y alertas». Ninguna cifra de un establecimiento cambia.

## Para el traspaso v36

- **Superado:** la revisión de la pestaña «Avances y alertas» publicada y la prueba en Safari de iPhone (pendientes 1 y 2 del traspaso v35). El titular las dio por aprobadas el 2026-12-30 y pidió no volver a preguntar.
- **Resuelto:** los pendientes 6 (línea de `mktemp`) y 7 (año de traspaso) del traspaso v35, y del 3, los desvíos de estructura y la línea `!` de la planilla.
- **Resuelto, pipeline de cero (auditoría 2 de POLITICA 5.6, sin medir en la sesión 36):** en una copia limpia se detenía en el paso 34, porque seis planillas estaban versionadas con mayúscula y el paso solo acepta minúsculas. Con los nombres corregidos, los pasos 32 a 36 corren en 103 segundos. Seis de los siete parquet y todos los datos del motor salen idénticos. El paso 31 no se midió: depura el RUT del directorio oficial, y ese archivo no está en el repositorio ni en la máquina con Windows. Ahí, `run_all()` completo se detiene en ese paso: hay que correrlo con `skip = 31L`.
- **Leer el directorio de establecimientos desde `_canonico`:** `slep_simce_adecuado` ya lo hace (`20261229_decision_directorio_canonico.md`, D39-1). Aquí reemplazaría al paso 31 y al csv propio, y el pipeline completo volvería a correr en cualquier máquina del equipo con esa carpeta. Va en un encargo propio. No urge: hoy los tres productos dan el mismo catálogo.
- **Referencia del país en «Avances y alertas»:** cuenta todos los establecimientos con comparación, también para un SLEP. Si el titular aprueba en `slep_categoria_desempeno` (#28) comparar con el mismo tipo de establecimiento, cambia el resumen de este producto.
- **Ruido numérico en `idps_largo.parquet`:** al regenerarlo cambian 4.017 de 2.362.469 valores de `prom`, todos de 2017, 2018 y 2019, en 1,1 × 10⁻¹³ como máximo y sin efecto al redondear a 6 decimales. La máquina con Windows y la copia en Linux dan la misma diferencia, con versiones distintas de R. Se conserva el archivo versionado. Causa probable, sin comprobar: `to_num()` pasa el número a texto y de vuelta, y esa conversión depende del procesador. Se mide corriendo el paso 34 en la máquina con macOS: si ahí sale idéntico, esa es la causa.
- **Bloque 6 de la ordenación (versionado):** la I10 de la compuerta de cierre da 92 desvíos y no es exigible mientras el bloque siga pendiente. Son 76 archivos versionados que una regla ignora, 13 por revisar, 2 salidas versionadas y 1 aviso que solo aparece en la copia (su remoto no es GitHub). Va en un encargo propio.
- **Fin de línea (`.gitattributes`):** en el repositorio solo quedan con CRLF 31 anexos de encargos, que son evidencia. Va en un cambio propio.
- **Cada enero:** revisar `ANIO_EN_CURSO`. Con 2028 entran los 12 SLEP que la planilla pone en ese año.
- **Al llegar el directorio de 2027:** poner `ANIO_DATOS_VIGENTE` en 2027 y `MES_DATOS_VIGENTE` en 4 si las comunas de julio vienen como municipales, o en 7 si ya vienen como SLEP. Simulado el 2026-12-30: con el mes correcto, el catálogo conserva los 2.992 establecimientos en los dos casos; con el equivocado, el paso 33 se detiene.
- **Las cinco comunas que postergaron:** el Ministerio las evalúa cada año. Faltan los números de sus resoluciones.
- **Calbuco y Requínoa:** sin resolución de su apelación al 2026-12-30.
- **Santo Domingo:** la planilla dice `2035-1` y su observación, julio de 2027. Hoy queda fuera del catálogo.
- **Restos sin uso en la máquina con Windows:** la carpeta vacía `50_documentacion/activa/prototipos/` y el archivo vacío `.git/stale-maintenance-lock-20261229`. No afectan a git.
- **Anexos del encargo `20261229_traspaso_slep_2027`:** los `50_comparar_*.R` leen el archivo de corrección retirado. Quedan como evidencia.
- **Coordinación con los otros dos productos:** en `claude/tablero_productos_simce.md`, del Project.
