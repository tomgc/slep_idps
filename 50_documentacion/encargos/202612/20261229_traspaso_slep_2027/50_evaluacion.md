# Evaluación: comunas que postergaron su traspaso a un SLEP

(fuente: 50_documentacion/encargos/202612/20261229_traspaso_slep_2027/50_log.md leído completo, 270 líneas)

Meta cumplida: T1 y T2 completadas, FASE R «APROBADO», 6 de 6 invariantes en PASA. Las 29 mediciones dieron lo esperado; en H2, la herramienta marcó distinto solo porque el esperado decía «o posterior». El catálogo da `2992 07719a36f9949145de8631d4b5ddd2dd`, el valor común a los tres productos (fuente: código de comparación corrido sobre `sleps_chile.parquet` de `34e2964`, 2026-12-30). Se publicó `main` hasta `34e2964`; `docs/index.html` no cambió, así que el sitio sigue igual.

El encargo se redactó sin leer la decisión del 2026-12-29 de `slep_categoria_desempeno`, que fija un archivo común a los tres productos. Por eso creó un archivo propio, con las mismas comunas y los mismos valores, que se reemplaza el 2026-12-30.

| id | veredicto | origen | tipo | escapo_a | patron | accion | nota |
|---|---|---|---|---|---|---|---|
| DE-01 | corrige | encargo | insumo_faltante | conformidad | PAT-01 | checklist | El log no la trae: el archivo común de los tres productos ya existía y el encargo no lo cita |
