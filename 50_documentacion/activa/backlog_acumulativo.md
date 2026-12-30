# backlog_historico.md — `slep_idps`

> **Backlog acumulativo consolidado del proyecto.** Memoria de largo plazo
> (numeración global y permanente). Este documento cierra la deuda **A22**: la
> reconciliación del conteo correlativo global contra el detalle cronológico, que
> venía difiriéndose desde v10 (los deltas de v10–v13 se describieron pero nunca
> se numeraron ni se sumaron al total). Reconstruido en la sesión 14 a partir del
> volcado verbatim de las secciones de backlog de los 14 traspasos
> (`backlog_volcado_crudo.md`), verificando la numeración contra el detalle
> cronológico de los consolidados íntegros v07/v08/v09 (A22: no heredar tablas,
> verificar contra el detalle).
>
> **Regla de mantención:** en cada cierre se copia íntegro y se agregan las
> entradas nuevas al final. Jamás se reescriben, resumen ni renumeran entradas
> anteriores; un error se corrige con una entrada nueva. La numeración global es
> permanente y no se reinicia.
>
> **Versión:** consolidado a v36 (2026-12-30). **Total reconciliado: 219 cambios.**

---

## Objetivo del proyecto (permanente)

`slep_idps` es un motor de visualización interactivo de los Indicadores de
Desarrollo Personal y Social (IDPS) de la Agencia de Calidad de la Educación.
Produce un HTML autocontenido (React 18 + D3 v7 inline) publicado en GitHub Pages
que muestra el dato **por establecimiento educacional**, sin agregación
territorial, segmentado por grupo socioeconómico (GSE), con serie histórica
2014→2025. Para el equipo de Monitoreo y Seguimiento del SLEP Costa Central y, desde
v05, para cualquier SLEP/comuna del país. Hermano de `slep_simce_adecuado` y
`slep_categoria_desempeno`, de los que reutiliza catálogos, patrones de generación
HTML, escáner y estética. Activo desde 2026-06-11; desplegado nacionalmente desde
2026-06-19.

## Nota metodológica (permanente)

Un "cambio" es una solicitud distinguible del titular, no las acciones técnicas
que la implementan. No cuentan los errores del asistente corregidos en el acto; sí
cuentan los bugfixes reportados por el titular. Clasificación por intención
primaria. Fuente del conteo: registro detallado de cada traspaso. Cuando una
solicitud se implementa en varias piezas técnicas (p. ej. una FASE de rediseño o
un encargo de varias fases a Claude Code), se cuenta como el conjunto de cambios
distinguibles que el titular pidió, no como cada commit técnico.

---

## Resumen estadístico por sesión

| Sesión | Traspaso | N° cambios | Rango global | Modelo | Foco |
|---|---|---|---|---|---|
| 1 | v01 | 6 | 1–6 | Opus 4.8 | Paso 0 + prototipo radar |
| 2 | v02 | 9 | 7–15 | Opus 4.8 | Limpieza + gobernanza + censo P5 + prompt diseño |
| 3 | v03 | 8 | 16–23 | Opus 4.8 | Documentación conceptual IDPS (P10) + corpus dual |
| 4 | v04 | 5 | 24–28 | Opus 4.8 | Consolidación Git + utils madre + diagnóstico P4 + feedback prototipo |
| 5 | v05 | 13 | 29–41 | Opus 4.8 | Decisión P4/alcance + pipeline 31→35 + motor nacional + deploy Pages |
| 6 | v06/v07 | 20 | 42–61 | Opus 4.8 | Alcance 4b/2m + P-meta + evolución + auditoría datos + saneamiento H1-H8 + rediseño chrome |
| 7 | v07 | 8 | 62–69 | Opus 4.8 | Rediseño 3 pantallas (Fases 1-3) + saneamiento de nombres + consolidación backlog |
| 8 | v08 | 8 | 70–77 | Opus 4.8 | Fase 4 comparación + deploy + auditoría de fidelidad + lote de corrección |
| 9 | v09 | 6 | 78–83 | Opus 4.8 | Barras vista histórica + pestaña SLEP + exposición anio_traspaso + cierre P0-s9 |
| 10 | v10 | 4 | 84–87 | Opus 4.8 | Carga histórica: censo + reorganización universo + integración + deploy |
| 11 | v11 | 3 | 88–90 | Opus 4.8 | Verificación integración + censo de valores + higiene documental |
| 12 | v12 | 6 | 91–96 | Opus 4.8 | Serie histórica en motor (P-MOTOR) + 3 bugfixes + verificación de fidelidad |
| 13 | v13 | 4 | 97–100 | Opus 4.8 | Decisión H-FID-2 + higiene de repo (inventarios, glosas, escáner) |
| 14 | v14 | 4 | 101–104 | Opus 4.8 | Paleta folleto + auditoría decimales + suite suitedoc + ajustes de motor |
| 15 | v15 | 2 | 105–106 | Opus 4.8 | P-PALETA-v2 rampa+separador + P-DOC-RENDER suite |
| 16 | v16 | 1 | 107 | Opus 4.8 | P-ORG: reorganización del directorio (encargos + scripts) |
| 17 | v17 | 3 | 108–110 | Opus 4.8 | Consolidación backlog + suitedoc inline/saneamiento + suite standalone offline |
| 18 | v18 | 0 | — | Opus 4.8 | Cierre documental: backlog v17, traspasos s16/s17, escáner |
| 19 | v19 | 9 | 111–119 | Opus 4.8 | 9 ítems UI/UX del motor + cierre P-BACKLOG-INTEGRIDAD |
| 20 | v20 | 11 | 120–130 | Opus 4.8 | Tipografía (7 tokens) + lote UI directo (10 ítems) |
| 21 | v21 | 3 | 131–133 | Opus 4.8 | Polígono GSE en el radar + textos bloque azul/leyenda |
| 22 | v22 | 8 | 134–141 | Opus 4.8 | Refresco doc GSE + Batch A (lote directo) + Batch B (señalética/textos motor) |
| 23 | v23 | 3 | 142–144 | Opus 4.8 | Publicación lote s22 + higiene template + Batch C (#5/#8) + eliminación de rótulo |
| 24 | v24 | 0 | — | Opus 4.8 | Administrativa: consolida backlog (v23/144), P-CSS-MUERTO, deploy (DEC-s24-1) |
| 25 | v25 | 3 | 145–147 | Opus 4.8 | Datos + UI: cobertura histórica, valor media móvil, vs GSE en tooltip, señalética `·` |
| 30 | v29 | 9 | 148–156 | Opus 5 | Comparador de entidades (nacional y establecimiento), contraste accesible en toda la interfaz y exportación de datos e imagen, todo desplegado |
| 31 | v30 | 4 | 157–160 | Opus 5 | Compuerta de repositorio ejecutada, vista histórica del panorama territorial y corrección del estado sin comparación publicada, todo desplegado |
| 32 | v31 | 9 | 161–169 | Opus 5.5 | Cuatro pendientes menores de s31, IDPS 2025 definitivos y la ruta de interfaz (tabla del comparador, foco del modal, rótulo del estado, contraste §5.6), todo desplegado |
| 33 | v32 | 24 | 170–193 | Opus 5.5 | pendientes de v31 cerrados, matriz de usabilidad entre motores y sus adopciones (sin red, exportación SVG y PNG, verificador, direcciones), todo desplegado |
| 34 | v33 | 8 | 194–201 | Opus 5.5 | Atrás y posición por vista, cabecera con el logo del servicio, fuentes de marca que cargan, gobCL Bold y verificador de fuentes, todo desplegado |
| 35 | v34 | 6 | 202–207 | Opus 5.5 | Filtro SLEP D-C1 publicado, ficha con paso hacia adelante y criterios, orientación y lienzo de «Avances y alertas» |
| 36 | v35 | 6 | 208–213 | Opus 5.5 | Salto de 4° básico medido, pestaña «Avances y alertas» publicada con reglas en R y porcentajes sin espacio |
| 37 | v36 | 6 | 214–219 | Opus 5.6 | Cinco comunas que postergaron su traspaso fuera de sus SLEP, con la misma regla en los tres productos, sitio publicado y pipeline desde una copia limpia |
| **Total** | | **219** | **1–219** | | |

> **Nota de reconciliación A22 (sesión 14):** las sesiones 1–9 mantuvieron
> numeración global verificable y taxonomía recalculada en cada cierre (total 83
> a v09, trazado en los consolidados íntegros v07/v08/v09). Desde v10 el conteo
> dejó de actualizarse: los traspasos v10–v13 registraron el delta de cada sesión
> con la nota "el conteo acumulado se actualiza en la próxima apertura si procede",
> que nunca se ejecutó. Esta consolidación numera esos deltas (84–100) contra el
> detalle de cada traspaso y agrega s14 (101–104). El conteo de cada delta sigue
> la nota metodológica (intención primaria): donde un traspaso listó varios `Cn`
> técnicos que implementan una sola solicitud, se contó la solicitud, no los `Cn`.

---

## Clasificación temática (actualizada a v36, sobre 219 cambios)

> Taxonomía orgánica heredada de v09 (10 categorías), con dos categorías nuevas
> que emergen al consolidar v10–v14. Categorías mutuamente excluyentes por
> intención primaria. Porcentajes redondeados; la suma de redondeos puede no dar
> 100 exacto.

| Categoría | N° | % | Descripción |
|---|---|---|---|
| Infraestructura y scaffold | 5 | 2% | Estructura canónica, stubs, git, repo remoto, orquestador run_all |
| Gobernanza de datos | 6 | 3% | Verificación sensibilidad, decisión Rama A, depuración directorio, ignore, gitignore inventarios scratch |
| Visualización / diseño — motor base/datos | 14 | 6% | Prototipo, motor base, nacional, GSE eje, drill-down, estética, radares, evolución, EntityModal |
| Visualización / diseño — rediseño UI | 74 | 34% | Rediseño 3 pantallas, auditoría de fidelidad, lote de corrección, barras vista histórica, pestaña SLEP, rampa de niveles + separador de dimensión (P-PALETA-v2), tanda s19 de 9 ítems UI/UX del motor (#111–119: ancla GSE primaria, signo %, definición abierta, techo 100, realce año vigente, media móvil, grados por EE, modal multiselección, botón comparador), lote UI directo s20 (#121–130: leyenda redundante, comunas por SLEP, nivel seleccionado, nombre completo rcard, definición estática, leyenda subdim, preliminar/significancia, comparador nombre/Territorio), s21 (#131–133: polígono GSE en el radar, texto del bloque azul, leyenda duplicada), s22 (#135–140: alto de barras, leyenda media móvil, tope comparador 4→10, color sin-diferencia, señalética sigdif temporal, etiqueta externa segmentos finos) y s23 (#142–144: anclas del indicador en una fila, etiquetas del radar sin colisión, eliminación del rótulo "Mirada integral") y s25 (#145–147: valor de la media móvil en la vista histórica, distancia vs GSE en el tooltip de indicador, señalética «·» para años históricos sin comparación publicada) |
| Perfilado / exploración de datos | 4 | 2% | Censo, mapa de cobertura, lectura utils madre, diagnóstico P4 |
| Limpieza / deuda técnica | 25 | 11% | P1-P2, commits atómicos, consolidación 20_insumos, gobernanza s5, fix encoding, higiene andamios, renombrado de glosas, snapshot escáner, reorganización del directorio (P-ORG), consolidación del backlog a v16/107 (#108), tokenización tipográfica a 7 tokens --fs-* (P-TIPOGRAFIA, #120, s20), jerarquía `.axis-lab.b` por peso (#134, s22, cierra REVISAR s20) |
| Documentación conceptual / contenido | 11 | 5% | Corpus dual IDPS, niveles por ciclo, reconciliación, serialización de textos de nivel, P-meta, texto "qué refleja un puntaje alto" por indicador (#141, s22, nivel indicador desde el corpus) |
| Pipeline / motor (código productivo) | 15 | 7% | Catálogos (33), lectura/normalización (34), exposición anio_traspaso (35), carga histórica 2014–2019, serie histórica server-side |
| Saneamiento / calidad de datos de presentación | 26 | 12% | Auditoría FASE I, correcciones H1-H8, tildes, dependencia vigente, saneamiento de nombres, bugfix dedup de establecimientos por RBD (#93, s12) |
| Deploy / publicación | 9 | 4% | Deploy Pages inicial, republicaciones, verificación byte a byte docs/, deploys s9–s14 |
| Verificación / auditoría (independiente) | 11 | 5% | Auditoría de integración histórica, censo de valores, fidelidad censal del build, auditoría de decimales nativos |
| Decisión / gobernanza de producto | 8 | 4% | Decisión de ponderación, decisión H-FID-2 (dependencia vigente), decisión de paleta del folleto |
| Documentación de proyecto (suite/política) | 4 | 2% | Suite `suitedoc` (4 HTML, v14) + P-DOC-RENDER (HTML autocontenidos + tema versionado, v15) + saneamiento del paquete `suitedoc` con inlining offline integrado (#109, v17) + regeneración de la suite como 4 standalone offline y retiro de `inline_suite.R` (#110, v17) |
| Exportación de datos | 7 | 3% | sacar del motor, como archivo, lo que la pantalla ya dibuja, para que el equipo lo abra fuera de la herramienta. Ejemplo del proyecto: #154, CSV del comparador con los filtros vigentes, en formato Excel español. Se crea porque las tres entradas no son presentación (no cambian lo que se ve) ni pipeline (no tocan el dato), y meterlas en "Visualización / diseño — rediseño UI" habría engordado la categoría que ya está en observación por umbral con entradas que no son suyas. |

> **Vista analítica de 'Rediseño UI' (no-correlativa).** La categoría supera el 25%
> desde v21 (observación de umbral, deltas v21/v23). Esta sub-tabla desglosa sus 50
> entradas por sub-tema para lectura; NO reclasifica, NO renumera y NO altera el
> correlativo global ni la tabla temática (append-only / A37). Es un lente, no una
> taxonomía nueva.

| Sub-tema (zona del motor) | N° | Entradas |
|---|---|---|
| Ficha / radar (panorama del establecimiento, polígono GSE, anclas, etiquetas) | 12 | #111, #112, #117, #124, #131, #142, #143, #144 + 4 del rediseño temprano (s6–s9) |
| Vista histórica (barras, media móvil, señalética temporal, vs GSE en tooltip) | 12 | #114, #115, #116, #135, #136, #139, #145, #146, #147 + 3 del rediseño temprano (s6–s9) |
| Comparador (modal multiselección, tope 4→10, nombre/territorio) | 10 | #118, #119, #129, #130, #137, #140 + 4 del rediseño temprano (Fase 4, lote de corrección) |
| Tipografía / escala / paleta de presentación | 3 | #105 (rampa de niveles + separador), #138 (color sin-diferencia) + 1 del rediseño temprano (chrome/estética) |
| Texto / leyenda / definiciones visibles | 13 | #113, #121, #122, #123, #125, #126, #127, #128, #132, #133 + 3 del rediseño temprano (s6–s9) |
| **Total** | **50** | |

> **Reparto (lente, no taxonomía):** las 35 entradas desde #105 (s15→s25) se asignan
> individualmente por zona del motor según el detalle cronológico (exacto). Las 15
> entradas de rediseño tempranas (s6–s9, anteriores a #105: rediseño de 3 pantallas,
> Fase 4 del comparador, lote de corrección de fidelidad, barras de la vista histórica,
> pestaña SLEP, chrome) se reparten por su intención documentada, pues preceden al
> seguimiento por-# de la taxonomía (aproximado para ese bloque; ninguna entrada inventada,
> las 50 salen del correlativo real). La suma interna 50 cuadra con la categoría temática;
> la sub-tabla NO entra al cuadre correlativo global (es lectura, no conteo).

> **Cierre P-BACKLOG-INTEGRIDAD (s19):** el faltante de 1 (tabla 109 vs correlativo 110) heredado de la reconciliación v14/v15 era el #93 (bugfix dedup de establecimientos por RBD, sesión 12), que quedó sin categoría al recalcular la distribución. Asignado a Saneamiento / calidad de datos de presentación (14→15). La tabla suma ahora 110 = correlativo global. Sin renumerar ni reasignar entradas históricas.

**Refinamientos de taxonomía aplicados en la consolidación v14:**
- **Categoría nueva "Verificación / auditoría (independiente)"** (6%): las
  sesiones 11 y 12 produjeron auditorías de solo lectura (integración histórica,
  censo de valores, fidelidad censal) y s14 sumó la auditoría de decimales. Antes
  dispersas entre "Saneamiento" y "Pipeline"; se separan al volverse recurrentes y
  metodológicamente distintas (no modifican el producto, lo verifican).
- **Categoría nueva "Decisión / gobernanza de producto"** (3%): decisiones
  documentadas que resuelven un pendiente sin tocar código (ponderación, H-FID-2,
  paleta). Antes absorbidas en "Gobernanza de datos"; se separan porque son
  decisiones de presentación/producto, no de protección de datos.
- **Categoría nueva "Documentación de proyecto (suite/política)"** (1%): la suite
  `suitedoc` de s14. Bajo el umbral del 2%; se mantiene en observación para
  absorberla si no acumula (regla de absorción <2%).

---

## Detalle cronológico

> Numeración global permanente. Las entradas 1–83 conservan su trazabilidad a los
> traspasos de origen tal como quedó en los consolidados v07/v08/v09; las entradas
> 84–107 se reconcilian aquí por primera vez.

- **Sesión 1** (2026-06-11): cambios **1–6** (ver traspaso v01). Paso 0 + prototipo radar.
- **Sesión 2** (2026-06-11): cambios **7–15** (ver traspaso v02). Limpieza + gobernanza + censo P5 + prompt diseño.
- **Sesión 3** (2026-06-12): cambios **16–23** (ver traspaso v03). Documentación conceptual IDPS; cierra P10.
- **Sesión 4** (2026-06-12): cambios **24–28** (ver traspaso v04). Diagnóstico P4, feedback prototipo.
- **Sesión 5** (2026-06-12 / 2026-06-19): cambios **29–41** (ver v05 §4). Decisión P4/alcance + pipeline 31→35 + motor nacional + deploy.
- **Sesión 6** (2026-06-19/20): cambios **42–61** (detalle en v07 §5). Rediseño y auditoría de datos (alcance 4b/2m, P-meta, histórico agnóstico, evolución 4 paneles, filtro Dependencia, significancia a11y, EntityModal, saneamiento H1-H8, rediseño chrome).
- **Sesión 7** (2026-06-20): cambios **62–69** (detalle en v07 §5). Rediseño 3 pantallas Fases 1-3 + saneamiento de nombres + consolidación backlog.
- **Sesión 8** (2026-06-20): cambios **70–77** (detalle en v08 §5). Cierre del rediseño: Fase 4 Comparación entre territorios (matriz GSE × indicador), deploy inicial republicando docs/, auditoría de fidelidad read-only (36 divergencias + 3 conflictos de invariante), lote de corrección de 35 divergencias, C1/C2 mantenidos por invariante, republicación + traspaso v08.
- **Sesión 9** (2026-06-20): cambios **78–83** (detalle en v09 §4). Barras vista histórica + pestaña SLEP + exposición `anio_traspaso` en el generador + deploys + cierre P0-s9.
- **Sesión 10** (2026-06-21): cambios **84–87** (detalle en v10 §4). Carga histórica 2014–2019: **84** censo del histórico; **85** reorganización del universo IDPS; **86** integración histórica al pipeline; **87** push/deploy de la carga.
- **Sesión 11** (2026-06-21): cambios **88–90** (detalle en v11 §4). Verificación (sin cambio de producto): **88** auditoría de integración histórica; **89** censo de valores históricos; **90** higiene documental.
- **Sesión 12** (2026-06-21): cambios **91–96** (detalle en v12 §4). Serie histórica en el motor y bugfixes: **91** P-MOTOR (serie histórica server-side: eje contiguo, render de años desactivados, header dinámico, pulido geo-NA, deploy — una solicitud, varias piezas C2/C3/C6); **92** bugfix H6 dependencia-NA; **93** bugfix dedup de establecimientos; **94** bugfix fantasma rbd=NA (H-FID-1); **95** diagnóstico del build (C1); **96** auditoría de fidelidad censal parquet→sitio (C7, P-DISPLAY-FIDELITY).
- **Sesión 13** (2026-06-22): cambios **97–100** (detalle en v13 §4). Decisiones e higiene: **97** decisión H-FID-2 (etiqueta Dependencia, opción A); **98** gitignore de inventarios scratch (P-INVENTARIOS); **99** renombrado de 4 glosas sin tildes (P-HIGIENE-TILDES); **100** snapshot del escáner post-higiene.
- **Sesión 14** (2026-06-22): cambios **101–104** (detalle en v14 §4). Paleta, auditoría, documentación y motor: **101** P-PALETA — adopción de la identidad cromática del folleto de la Agencia en los 4 indicadores (desplegada, `1d41c17`); **102** auditoría de decimales en `prom` (solo lectura: veredicto nativos de la Agencia, leídos verbatim por `34`); **103** suite de documentación `suitedoc` (4 HTML generados; P-DOC, entrega sustantiva con verificación de render pendiente); **104** ajustes de presentación del motor (una solicitud, 4 fases: decimales→entero, recorte de eje por familia, borde por dimensión, espaciado — fases 1/2/4 aprobadas, fase 3 rechazada en revisión visual → reabre en P-PALETA-v2; build local sin push por decisión del titular, camino A).
- **Sesión 15** (2026-06-22): cambios **105–106** (detalle en v15 §4). P-PALETA-v2 y documentación de la suite: **105** P-PALETA-v2 — rampa de niveles monocromática por indicador (reemplaza el semáforo en `DistBar`, derivada del color del indicador padre; Bajo claro→Alto oscuro) + separador de dimensión como contenedor a escala (rehace la fase 3 rechazada de s14); presentación pura (fidelidad censal mismatch 0, panel adversarial 3/3), desplegado `ed240a6`; **106** P-DOC-RENDER — render autocontenido de la suite (4 HTML `*_standalone` con CSS/fuentes/logos en base64) + 2 bugfixes de `inline_suite.R` (href con `regexec`; saltos del base64) + versionado del tema (css/fonts/assets) para reproducir la suite desde el repo.
- **Sesión 16** (2026-06-22): cambio **107** (detalle en v16 §4). P-ORG — reorganización del directorio del proyecto bajo protocolo 4.2 (migración de estructura, DRY_RUN) vía encargo autónomo a Claude Code: **107** los 16 `encargo_*.md` movidos de la raíz de `50_documentacion/activa/` a `activa/encargos/` (renames git, historial preservado), 8 scripts de andamio (`verificar_*.R` ×7 + `reorganizar_universo_idps.R`) archivados de la raíz del repo a `_archivo/20260622/`, 12 referencias full-path reescritas en `.md` vivos (DRY_RUN==real, 0 refs rotas, 6 invariantes 🔒 PASA); desplegado tras gate pre-push (`681783d..50c3dd4`, local==origin `50c3dd4`); motor, parquet, `20_insumos/`, `40_salidas/` y `docs/` NO tocados.
- **Sesión 17** (2026-06-22): cambios **108–110** (detalle en v17 §4). Consolidación del backlog, saneamiento del paquete `suitedoc` y regeneración de la suite: **108** consolidación del backlog a v16/107 (integración de la entrada 107/P-ORG que v16 declaró sin escribir; encabezado a v16/107, fila s16 en el resumen, clasificación "Limpieza/deuda técnica" 11→12, entrada cronológica s16, delta v16; entradas 1–106 verificadas idénticas por diff; commit `faefc93`); **109** P-SUITEDOC-INLINE + P-SUITEDOC-SANEAMIENTO (una solicitud —documentación compartible offline— ejecutada en dos encargos autónomos a Claude Code sobre el repo del paquete `herramientas_dev`/`suitedoc`): función `inlinar_suite()` exportada como post-proceso de responsabilidad única + flag `standalone` en `generar_suite()`, embebido de CSS/fuentes/logos como data: URIs e iconos lucide como `<svg>` desde `lucide-static` (sin `<script>` de red, 100% offline verificado por grep), más saneamiento (fix del warning de install por `%` sin escapar en `@title` de roxygen → A17-1; `.gitignore` del paquete; versionado completo; `limpiar_enlazados=TRUE` en standalone; validación temprana de iconos; `.SD_LUCIDE_VERSION="1.21.0"` fijada); 9 commits pusheados (`8ef4b2a..c8b3bd7`), paquete instalable desde cero; **110** regeneración de la suite de `slep_idps` con el paquete saneado (`documentar.R`: `standalone=TRUE`, barrido "colegio→establecimiento educacional" 11 usos, icono `sitemap`→`network` por inexistencia en lucide → A17-2) y retiro de `inline_suite.R` (obsoleto; el inlining lo hace ahora el paquete); 4 `*_standalone.html` regenerados offline (gitignorados, reproducibles con `documentar.R`); commit `055cbac`. (No-cambio de producto registrado por trazabilidad en v17 §4: barreras anti-error operativas `DISCIPLINA_OPERATIVA.md`/R1-R9 — gobernanza del asistente, no del producto; no entra al backlog de producto.)
- **Sesión 18** (2026-06-22): **sin avance del correlativo** (cierre documental; detalle en v18 §4–§5). Se escribieron en este archivo las entradas **108–110** (solicitudes de s17, ya contadas), se versionaron los traspasos s16/s17 (deuda A38, estaban untracked), se rotó el escáner (retención 2) y se eliminó un stray cruzado del proyecto hermano. Por la nota metodológica (consolidar el backlog es recursivo; el saneamiento documental no es producto nuevo), s18 **no agrega cambios al correlativo**: el total se mantiene en **110**. (El foco mayor propuesto por v17, P-DOC-SIMCE, se derivó a una sesión propia de `slep_simce_adecuado`; no es trabajo de idps.)
- **Sesión 19** (2026-06-23): cambios **111–119** (detalle en v19 §4 y en los logs `20260622_uiux_s19_fase123_log.md`, `20260623_mmovil_s19_log.md`, `20260623_comparador_s19_log.md`). Tanda de **9 ítems UI/UX del motor** desplegada en 3 encargos autónomos a Claude Code (fidelidad censal mismatch 0 verificada por panel adversarial independiente en cada encargo; parquet intacto `4c764d8c…`): **111** Ítem 1 — ancla "vs su GSE" primaria, sin slot muerto (no se renderiza cuando `difgru` es NA, antes degradaba a "sin dato"); **112** Ítem 2 — signo `%` en el número visible de las barras de niveles (`DistBar`); **113** Ítem 3 — definición "¿Qué mide…?" abierta por defecto, ancho completo y fuente 11.5→13px (`Definicion`); **114** Ítem 5 — envolvente 0–100 (`.ybar-track`) en la vista histórica para ver el faltante a 100; **115** Ítem 6 — preliminar sin atenuar (solo el sufijo `*`) + realce del último año con dato (`.is-latest`, outline del color del indicador); **116** Ítem 7 — media móvil centrada de 3 puntos como overlay (cómputo en cliente, función pura; ≥4 puntos, omite extremos, salta huecos estructurales; `MMOVIL_VENTANA=3`, `MMOVIL_MIN_PUNTOS=4`; D-s19-MMOVIL); **117** Ítem 8 — índice server-side `meta.grados_ee` (rbd→grados con dato, unión ind/dim/niv) + grados sin dato del EE desactivados en la ficha + cruce territorio→EE que cae al primer grado con dato (bugfix 8b reportado por el titular; D-s19-GRADOS-EE); **118** Ítem 9 — modo multiselección opt-in de `EntityModal` (clic togglea sin cerrar, tope 4 deshabilita el resto, "Listo"/Escape cierran; modo simple de navegación de ficha intacto; D-s19-MODAL-MULTI); **119** Ítem 10 — botón "+ agregar territorio" azul sólido (`--azul`) + botón reset (↺) que vacía territorios, visible solo con ≥1 (D-s19-BOTON-B). **Actos no correlativos de s19** (registrados por trazabilidad, no suman al global, como en s18): cierre **P-BACKLOG-INTEGRIDAD** (entrada huérfana #93 reasignada a Saneamiento 14→15; reconciliación de la vista derivada con el correlativo, ya reflejada en la tabla — no es entrada nueva) y versionado de la **deuda A38 de s18** (traspaso v18 + escáner que s18 dejó sin pushear; operativo). Ítems 4 (auditoría tipográfica) y 11 (lista de EE por segmento) diferidos a s20.
- **Sesión 20** (2026-06-23/24): cambios **120–130** (delta razonado en v20 §5; logs `20260623_tipografia_escala_log.md`, `20260623_fix_ancla_s7_1_log.md`, `20260624_s21_lote_directo_log.md` —pese a su nombre, su contenido es de s20, v20 §1). Tipografía + lote UI directo, desplegado: **120** P-TIPOGRAFIA (Ítem 4) — reemplazo de la escala de facto (19 valores de font-size) por **7 tokens `--fs-*`** (piso 11px, cuerpo 14px), ~88 declaraciones tokenizadas; el fix del **Bug s7-1 en `.ancla`** (comentario CSS con `*/` prematuro que descartaba la regla del CSSOM desde `00e567d`) fue bugfix hallado por Claude Code, NO reportado por el titular → no suma aparte (nota metodológica; va dentro de #120). **Lote UI directo, 10 ítems de presentación:** **121** elimina la leyenda redundante de indicadores (Panorama territorial); **122** comunas por SLEP en tercera línea (alfabético "A, B, C y D", solo SLEP); **123** "establecimientos en el nivel seleccionado" en la meta; **124** nombre completo del indicador en tarjetas rcard; **125** definición estática (negrita, color del indicador, sin toggle); **126** recorte de la leyenda de subdimensiones a "el tono lo da cada indicador"; **127** texto del `*` preliminar unificado; **128** texto de significancia unificado; **129** nombre completo del indicador en los th del comparador (wrap); **130** columna "Territorio" alineada a la derecha en el comparador. (No suman: el ítem #19 del lote fue solo diagnóstico —umbral de ancho del `StackedBar`, no de datos—, el fix .ancla es bugfix no-titular, y la consolidación del cronológico s18/s19 ejecutada también en s20 es trabajo recursivo.)
- **Sesión 21** (2026-06-24): cambios **131–133** (detalle en v21 y logs `20260624_poligono_gse_texto_leyenda_log.md`, `20260624_afinacion_textos_gse_log.md`, `20260624_diagnostico_gse_reconstruccion_log.md`, `20260624_deploy_push_s21_log.md`). Polígono GSE de referencia en el radar y textos asociados (fidelidad censal mismatch 0, panel adversarial independiente 0 mismatch en 366.384 filas; parquet intacto `4c764d8c…`; reabre la decisión de ponderación, `20260624_decision_poligono_gse_radar.md`): **131** polígono GSE de referencia en el radar (resuelve "captura 2") — campo server-side `prom_gse = round(prom_crudo − difgru, 0)` (reconstrucción EXACTA, signo fijado por `sign(difgru)==sign(sigdifgru)`, sd intra-grupo 0; solo 2024-2025, solo nivel indicador, solo donde hay difgru/cod_grupo); trazo punteado gris distinto del overlay temporal, leyenda "Promedio del mismo GSE"; se dibuja solo si los 4 indicadores tienen `prom_gse` (NA = supresión, nunca 0); **132** reescritura del texto del bloque azul de la ficha (describe el polígono GSE y la significancia; resuelve el pendiente "texto 3b" de v20); **133** eliminación de la leyenda de significancia duplicada de la ficha (conserva la del bloque azul; resuelve "3a"). **Actos no correlativos de s21** (registrados por trazabilidad, no suman): la **afinación de textos** (condicionar la frase de la línea punteada a la existencia de GSE + corregir 2 textos que negaban la representación del GSE) es refinamiento/coherencia del propio #132; los **diagnósticos read-only** (radar vs GSE; reconstrucción `prom_gse`) son análisis, no producto; la **decisión versionada** (reapertura ponderación) es la justificación del #131, no un cambio aparte; el **deploy + push** del día es operativo.
- **Sesión 22** (2026-06-24): cambios **134–141** (detalle en v22 §4 y en los logs `20260624_batch_a_s22_log.md`, `20260624_batch_b1_s22_log.md`, `20260624_batch_b2_s22_log.md`). Mejoras de presentación del motor en 3 encargos autónomos a Claude Code, **todas sin tocar datos** (parquet intacto `4c764d8c…`; Batch A y B1 con payload byte-idéntico; B2 con delta de payload acotado a solo `nivel_alto`, verificado estructuralmente, ninguna cifra cambió): **134** `.axis-lab.b` por peso (cierra REVISAR s20); **135** alto de barras `--yh` (152→168 / 118→130); **136** leyenda media móvil; **137** tope comparador 4→10 vía `CMP_MAX_TERR`; **138** color "sin diferencia" gris-azulado (`--st-neutro` `#8C8A86`→`#7E8A99`); **139** señalética sigdif temporal en `BarrasAnio` (lee `sigdif`, no `sigdifgru`); **140** etiqueta externa segmentos finos del comparador (`.s100-ext`, `<9%`); **141** texto "qué refleja un puntaje alto" por indicador (campo `nivel_alto`, nivel indicador, desde el corpus). **Actos no correlativos de s22** (no suman): #9 cerrado como no-implementado (decisión DS22-1, sin código); refresco de `documentar.R` (mantención de doc; expuso el contenido cruzado de SIMCE → P-DOC-CFG-CRUZADA); diagnósticos de zona previos a cada encargo. **Estado especial: nada commiteado al cierre de s22** (Batch A en 4 commits locales; B1/B2 en working tree); el commit y el deploy quedaron como pendiente del titular, ejecutado en s23.
- **Sesión 23** (2026-06-24): cambios **142–144** (detalle en v23 §4 y en los logs `20260624_commit_deploy_s22_log.md`, `20260624_higiene_batchc_s23_log.md`). Publicación del lote s22, higiene del template y Batch C (parquet intacto `4c764d8c…`; payload byte-idéntico en cada regeneración salvo el `nivel_alto` ya contado en s22; 0 errores de consola): **142** #5 — anclas del indicador (`.rcard-anc`) en una sola fila vía ensanche de la tarjeta (`.rcard max-width` 280→330, columnas laterales `minmax(320px,1fr)`, `.rquad` `gap:10px 50px` `max-width:1100`, breakpoint de colapso 760→1180; DEC-s23-2); **143** #8 — etiquetas de eje del radar sin colisión con las tarjetas laterales (sube `.rquad` column-gap 16→50px; SVG 300×300 intacto); **144** eliminación del rótulo "Mirada integral · 4 indicadores" (`<div className="fr-head">`, a pedido del titular; deja `.fr-head` huérfana → P-CSS-MUERTO). **Actos no correlativos de s23** (registrados por trazabilidad, no suman): **publicación del lote s22 #138–141** (ordenamiento por hunks con `git add -p` + build + deploy; `origin/main 41a3406→d35027a`; son ítems ya numerados en s22, no entradas nuevas); eliminación de **`PanelEvolucion`** (componente muerto desde P3-s9, higiene hallada por Claude Code, no solicitud del titular → no suma, como el fix `.ancla` en s20); corrección del **comentario obsoleto de `ScoreBar`** (coherencia con D7, solo comentarios, no producto); **P-DOC-REGEN** (regeneración de la suite, mantención de doc); el **deploy + push** de s23 (`d35027a→33ea07a`, operativo).
- **Sesión 24** (2026-06-24): **administrativa, 0 entradas al correlativo** (DEC-s24-1). Consolidación del backlog a v23/144 (el delta v23 de este archivo, ya escrito), eliminación de CSS muerto `.evol-*`/`.fr-head` (P-CSS-MUERTO) y deploy del lote; trabajo recursivo/higiene, sin solicitudes de producto nuevas. Total a v24 = **144**.
- **Sesión 25** (2026-06-25): cambios **145–147** (detalle en v25 §3/§5 y en los logs `20260625_cobertura_historica_s25_log.md`, `20260625_media_movil_valor_s25_log.md`; parquet intacto `4c764d8c…`; payload byte-idéntico en cada regeneración —todo es render). Cobertura histórica documentada y mejoras de la vista histórica: **145** valor de la media móvil en la vista histórica — la línea tenue tenía trazo pero no valor; ahora la media móvil vigente (penúltimo año con dato, etiquetada con su año) aparece en la cabecera de indicador y dimensión, y la media móvil del año en el tooltip por barra; **146** distancia vs GSE en el tooltip de indicador — `difgru`/`sigdifgru` con simbología ▲/▼/= y significancia, solo donde el dato existe (2024–2025) y solo a nivel indicador (a nivel dimensión no hay dato vs GSE, la Agencia no lo publica); **147** señalética de significancia por barra completada con `·` — los años históricos con dato pero sin comparación publicada muestran `·` gris (sin afirmar significancia; el histórico no trae `dif` y no se recalcula), con nota de la vista histórica ampliada a la convención glifo=dirección / color=significancia. **Actos no correlativos de s25** (registrados por trazabilidad, no suman, criterio DEC-s24-1): la verificación y cierre del pendiente histórico obsoleto; la documentación de cobertura histórica (decisión `20260625_decision_cobertura_historico_idps.md` + comentarios de constancia en `34`/`35` + nota visible del 2019/estallido + COVID); las correcciones de texto de la vista histórica; la reubicación de la leyenda de media móvil al `.ficha-explain` (P-LEYENDA-MMOVIL-UBICACION, mejora de higiene visual) y la eliminación de la regla CSS muerta `.hist-leg` (P-CSS-HIST-LEG); el deploy/push del cierre (operativo).
- **Sesión 30** (2026-09-17): cambios **148–156** (detalle en v29 §4 y en el log `20260909_comparador_entidades_s29_log.md`; cubre las sesiones 29 y 30, s29–s29i y s30a–s30b, sin traspaso intermedio). Comparador de entidades (nacional y establecimiento), contraste accesible en toda la interfaz y exportación de datos e imagen, todo desplegado:
- **#148** — Entidad **nacional** ("Chile") como entidad comparable en el comparador,
  con tab propio en el modal y fila fija de referencia en cada sección de GSE.
- **#149** — **Establecimientos** como filas de caso individual en el comparador: glifo
  de estado y puntaje, solo en la sección de su propio GSE.
- **#150** — Etiquetado de la barra apilada por **espacio real en píxeles**: nunca una
  cifra truncada ni un porcentaje duplicado; lo que no cabe baja entero a la tira.
- **#151** — Aviso **único** de establecimientos que no se dibujan en ninguna sección
  (sin GSE en el nivel y año, o GSE oculto), bajo los chips en vez de repetido por GSE.
- **#152** — Entidad nacional disponible también en el **selector de territorio del
  panorama**, con aviso en lugar de la grilla de 6.717 establecimientos.
- **#153** — **Dependencia por entidad**: selector dentro del modal en Comuna, Región y
  Nacional; la dependencia viaja con la entidad y la clave de unicidad pasa a
  `kind|cod|dep`, lo que permite comparar la misma comuna con dos dependencias.
- **#154** — **Exportación CSV del comparador** (territorios y establecimientos, con los
  filtros vigentes), formato Excel español: BOM, separador `;`, decimal coma.
- **#155** — **Exportación CSV del panorama territorial y de la ficha**.
- **#156** — **Exportación del radar** de la ficha en **SVG** y **PNG**.

**NO suman** (higiene, corrección de defectos y operativo): toda la línea de contraste
(tokens `-txt`, `--gris` en la raíz, chips del panorama, anclas y glosa de la ficha,
sufijo de significancia, retiro de mayúsculas sostenidas); el pie de sección sin repetir
la explicación y la tira externa apilada (correcciones de defectos de #150/#151); el
rótulo "territorio" → "entidad"; la reorganización de los tabs del modal (corrección de
un error de especificación); los cinco despliegues a `docs/`; los logs, encargos,
mockups y la decisión de contraste.

- **Sesión 31** (2026-09-23): cambios **157–160** (detalle en v30 §4 y en los logs `20260917_vista_historica_territorial_s31_log.md`, `20260917_correcciones_revision_s31b_log.md` y `20260917_forma_y_despliegue_s31c_log.md`; cubre los encargos s31, s31b y s31c, sin traspaso intermedio). Compuerta de repositorio ejecutada, vista histórica del panorama territorial y corrección del estado sin comparación publicada, todo desplegado:
- **#157** — **Compuerta de repositorio ejecutada por primera vez** (9/9) y `cierre_incompleto` de v29 saldado en `ESTADO.md`. Cierra el único pendiente marcado como bloqueante en el traspaso v29.
- **#158** — **Vista histórica del panorama territorial** (P-VISTA-TERRITORIAL): selector Vista actual / Vista histórica; por sección de GSE, franja de reparto de estado en los años que lo publican y matriz de establecimiento × año con el puntaje propio de cada uno, color calibrado, orden por el último año y clic a la ficha. Sin agregación: el territorio sigue sin producir un puntaje propio.
- **#159** — **El estado vs GSE sin comparación publicada deja de contarse como "sin diferencia"** en la barra del panorama, en la tarjeta y en la fila del comparador; la barra lo declara con "+N sin comparación publicada" y el CSV del comparador suma la columna `n_sin_comparacion`. Afectaba a 900 establecimientos del país en 4° básico 2025.
- **#160** — **Calibración del color y años con estado, derivados en R** (`meta.vista_territorial`): percentiles 5 y 95 del país por nivel e indicador, años con `sigdifgru` publicado y tinte mínimo, con constantes nombradas en `10_utils/10_configuracion.R`.
- **Sesión 32** (2026-09-23): cambios **161–169** (detalle en v31 §4 y en los logs `20260923_conteos_teclado_enmienda_s32_log.md`, `20260923_teclado_territorio_definitivos_2025_s32b_log.md`, `20260923_leyendas_censo_despliegue_s32c_log.md`, `20260923_tabla_comparador_scroll_s32d_log.md`, `20260923_foco_modal_s32e_log.md`, `20260923_sin_comparacion_valida_s32f_log.md` y `20260923_contraste_paleta_indicador_s32g_log.md`; cubre los encargos s32 a s32g, sin traspaso intermedio). Cuatro pendientes menores de s31, IDPS 2025 definitivos y la ruta de interfaz (tabla del comparador, foco del modal, rótulo del estado, contraste §5.6), todo desplegado:
- **#161** — **Todo conteo visible con plural concordante**: los siete plurales escritos a mano ("1 comunas", "1 establecimientos") y dos ternarios pasan por los ayudantes `nEE` y `nCom`, en el modal, las barras y los `title` de exportación. Resuelve el pendiente 1 de v30.
- **#162** — **Filas del modal de entidades operables con teclado**: Tab llega a cada fila, Enter y Espacio eligen (territorio) o conmutan (comparador), las filas deshabilitadas se saltan y el foco se ve con un contorno de 2 px. Resuelve el pendiente 4 de v30.
- **#163** — **IDPS 2025 definitivos reemplazan a los preliminares** en 4° básico, 2° medio y 8° básico: 2025 deja de marcarse como preliminar, los años anteriores quedan idénticos y los preliminares se archivan en `_archivo/20260923/`.
- **#164** — **El asterisco del preliminar solo se explica si algún año visible es preliminar**, en la leyenda de la vista histórica del panorama y en la glosa de la vista histórica de la ficha.
- **#165** — **El censo de insumos deja de sellar la hora de build**, así que un `run_all()` sin cambios de insumos no ensucia el árbol; el banner del script dice el conteo real de tablas (28).
- **#166** — **La tabla del comparador hace scroll en vez de comprimirse**: `min-width` de 810 px (columnas de indicador de al menos 150 px). Resuelve el pendiente 6 de v30.
- **#167** — **El foco queda dentro del modal y vuelve a su origen al cerrarlo**: Tab y Shift+Tab dan la vuelta dentro del modal, y al cerrar por cualquier vía el foco vuelve al botón que lo abrió.
- **#168** — **El estado vacío se rotula "sin comparación válida"** en la tarjeta, las barras y los CSV, y la columna `n_con_dato` del CSV del comparador pasa a `n_con_comparacion`. Resuelve D-1 y D-3 de s31.
- **#169** — **Texto legible sobre la paleta de indicador (§5.6)**: el título "¿Qué mide este indicador?" en tinta con filete del color (opción B, elegida sobre mockup), etiquetas de la barra de niveles por mayor contraste, glifos y tendencia de la vista histórica con tokens de texto, y la línea "vs GSE" del tooltip en blanco.
- **Sesión 33** (2026-09-24 / 2026-09-26): cambios **170–193** (detalle en v32 §4 y en los 20 logs `50_documentacion/andamios/logs/2026092[45]_*_log.md`, más el registro `20260924_registro_asistente_s33.md`; cubre los encargos s33 a s33u — s33k quedó superado por s33m y no corrió —, sin traspaso intermedio). Cierre de los pendientes de v31, matriz de patrones de usabilidad entre los tres motores de la cartera y adopción de lo que mostró que faltaba (motor sin red, exportación del comparador y el panorama en SVG y PNG, verificador versionado del dato, vistas con dirección propia), todo desplegado:
- **#170** — **Código muerto retirado** (`_txtOn` y `const col`) y encabezado de §5 de la decisión de contraste al día, sin cambio visible. Resuelve el pendiente 1 de v31.
- **#171** — **Foco de respaldo del modal**: si el botón que lo abrió ya no existe (tope de 10 entidades, salto a la ficha), el foco queda en el contador del comparador o en el nombre de la ficha, no en `body`. Resuelve el pendiente 2 de v31.
- **#172** — **Anillo de foco del nombre de la ficha legible** sobre la barra azul (`--cream`, 11,01:1, antes 1,84:1).
- **#173** — **Cada cifra del modal y del chip nombra su universo** ("en el directorio", "con IDPS en <nivel> <año>"), lo que explica la divergencia 39 frente a 24 del SLEP sin cambiar ninguna cifra. Resuelve el pendiente 3 de v31.
- **#174** — **Modal del comparador alineado con el del hermano**: "Traspaso AAAA" en la fila SLEP, ✕ en el encabezado de los dos modales, Nacional sin buscador y franja para quitar una entidad al tope. Resuelve el pendiente 8 de v31 y dos divergencias del log s29 §36.7.
- **#175** — **Accesibilidad en pantallas angostas**: hover del ✕ de quitar con contraste AA, sin desborde de página a 320 y 360 px, chip con el año preliminar y foco de vuelta en la pestaña al salir de Nacional. Resuelve el pendiente 6 de v31.
- **#176** — **CSV de la vista histórica del panorama**: una fila por establecimiento, año con medición e indicador, con su GSE de ese año; el nombre declara cuando se excluye "sin clasificar". Resuelve el pendiente 4 de v31.
- **#177** — **Pestañas y vista histórica sin desborde en pantallas angostas**: la pestaña larga parte en dos líneas a 320 px y la matriz histórica conserva su scroll sin empujar la página.
- **#178** — **Las filas del modal caben en su lista**: el texto secundario cede ancho antes que el nombre, sin scroll horizontal ni fondo cortado (defecto reportado por el titular en el gate visual).
- **#179** — **`renv` sincronizado** con un `.renvignore` que excluye la suite de documentación. Resuelve el pendiente 9 de v31.
- **#180** — **Parquet del contrato de contexto autorizado** en la lista de datos versionados, por su ruta exacta, tras verificar que es dato público por establecimiento.
- **#181** — **Decisiones de base pequeña y de exportación de imagen**, sobre tres diagnósticos (base pequeña con réplica en R validada contra el motor, exportación con mockup de tres alternativas, ordenación del repositorio).
- **#182** — **Matriz de 20 patrones de usabilidad en los tres motores de la cartera** (slep_idps, slep_simce_adecuado, slep_categoria_desempeno), con evidencia por celda; insumo del estándar de motores.
- **#183** — **Marca de base pequeña en el comparador**: `N` junto a cada barra y asterisco con menos de 5 establecimientos con comparación válida, con nota al pie. Resuelve el pendiente 5 de v31.
- **#184** — **Defectos que la matriz encontró en este motor**: plural de "indicador", universo de la fila Región, sufijo de GSE en el nombre del CSV del comparador y "sin comparación válida" en el ancla de la ficha.
- **#185** — **Impresión limpia** del comparador, el panorama y la ficha en A4 horizontal, sin controles y con las barras en color.
- **#186** — **Ordenación del repositorio**: el escáner excluye node_modules, packrat, venv y .quarto, y el marcador apaga el gatillo 4bis (PR #4, integrado). Resuelve el pendiente 12 de v31.
- **#187** — **El motor abre sin red**: React y ReactDOM en línea con sha384 verificado y JSX transpilado en el build con V8, con el método del hermano.
- **#188** — **Contrato de contexto integrado en `main`**: rama sin normativos, paso 36 en `run_all()`, fecha leída una vez, periodo derivado, escritura solo si cambia el contenido y parquet regenerado con `periodo 2026-09`, corrigiendo las etiquetas con escapes UTF-8 del parquet de julio. Resuelve el pendiente 10 de v31.
- **#189** — **`renv.lock` completo**: askpass, curl, Rcpp y sys registrados como dependencias de V8 y openssl.
- **#190** — **Exportación del comparador en SVG y PNG** desde un trazado único de la barra, con la pantalla idéntica a la publicada. Primera parte de P-EXPORTACION-IMAGEN (pendiente 7 de v31).
- **#191** — **Exportación del panorama en SVG y PNG** en la vista actual y en la histórica, con los rótulos del marco compartidos entre pantalla e imagen. Cierra P-EXPORTACION-IMAGEN.
- **#192** — **Verificador versionado del motor** (`tests/verificar_motor.R`): hash §8.2 del payload, 16 celdas ancla frente al parquet, red y motor = `docs/`.
- **#193** — **Vistas con dirección propia** (`#panorama`, `#ficha`, `#comparador`), con Atrás y Adelante.

**NO suman:** los seis despliegues, los encargos, logs, registro y documentos de diagnóstico por separado, las reparaciones de las auditorías propias, el encargo de alineamiento redactado para `slep_categoria_desempeno` (repo distinto) y el mensaje de contexto para `slep_minuta_buenas_senales`.

- **Sesión 34** (2026-09-26 / 2026-10-07): cambios **194–201** (detalle en v33 §4 y en los 4 logs `50_documentacion/andamios/logs/2026*_s34[a-d]_log.md`, más el registro `20260926_registro_asistente_s34.md`; cubre los encargos s34a a s34d, sin traspaso intermedio). Atrás y posición por vista, cabecera con el logo del servicio, fuentes de marca que cargan, gobCL Bold y verificador de fuentes, todo desplegado:
- **#194** — **Atrás tras desplazarse, medido en el motor publicado**: vuelve a la misma vista y al mismo lugar a 1280 y 390 px, con clic y teclado; la ficha, en cambio, abría a media página. Resuelve D-5 de s33u (validación de v32, pendiente 1, en lo que toca a Atrás).
- **#195** — **La ficha abre arriba y cada vista recupera su posición** al volver con Atrás o Adelante (`scrollRestoration` manual e identificador por entrada del historial).
- **#196** — **Ramas remotas ya integradas borradas** (`ordenacion/20260925`, `feat/contrato-contexto-v2`). Resuelve el pendiente 6 de v32 en lo remoto.
- **#197** — **Las fuentes de marca cargan en el sitio**: el base64 de las `@font-face` va sin saltos de línea; antes el navegador descartaba las siete reglas y la estación del titular lo tapaba con gobCL instalada.
- **#198** — **Cabecera con el logo oficial del servicio y "Área de Monitoreo"** (opción C entre tres maquetas), con el logo sobre el título hasta 720 px.
- **#199** — **Instrumentos de s34c guardados fuera de `/tmp`**, en `_archivo/instrumentos/s34c/` con un `LEEME.md`, sin versionar.
- **#200** — **El verificador revisa las fuentes embebidas**: una línea por archivo que falla sin caras, con saltos o espacios en `url(data:…)` o con un base64 que no decodifica a un OpenType entero.
- **#201** — **gobCL Bold embebida**: lo que la interfaz pide en negrita sale en la Bold y no en la Heavy; el generador se detiene si falta una fuente.
- **Sesión 35** (2026-12-16 / 2026-12-18): cambios **202–207** (detalle en v34 §4 y en los 3 expedientes de `50_documentacion/encargos/202612/`; cubre los encargos `20261216_slep_proximo_anio_filtro` (congelado), `20261216_slep_proximo_anio_dc1` y `20261217_ficha_paso_adelante`, sin traspaso intermedio). Filtro SLEP D-C1 publicado, ficha con paso hacia adelante y criterios, orientación y lienzo de «Avances y alertas»:
- **#202** — **Filtro SLEP por año de traspaso (D-C1)**: el año de cada comuna sale de `agno_mes_traspaso_educ` y el filtro muestra los nueve SLEP que reciben establecimientos en 2027, sin Chacabuco ni Los Viñedos; publicado junto a los productos hermanos y revisado en el sitio.
- **#203** — **Cambiar de establecimiento en la ficha es un paso hacia adelante**: entrada nueva con `#ficha` y la ficha arriba; Atrás repone el anterior con su nivel, su vista y su posición. Resuelve s34b D-3 (S35-2).
- **#204** — **Criterios de «Avances y alertas» de idps**: alerta por indicador bajo su GSE, prioridades crítica, alta y seguimiento, avances, unidad por establecimiento y grado (D1 a D3), cambio frente a la evaluación anterior y denominador con los excluidos visibles.
- **#205** — **Orientación de uso de la sección**, alineada al material de formación en uso de datos del Área: cuáles indicadores, años rotulados, lenguaje de apoyo, referencia nacional por grado, panel con el Modelo de uso de datos de la Agencia y prácticas por indicador.
- **#206** — **Lienzo aprobado de «Avances y alertas»**: resumen en párrafos que se adaptan a cualquier territorio, marcador amarillo claro, marcas por indicador con leyenda y recuadro emergente, bloque fijo al hacer scroll y panel desplegable; fija la norma común de los tres productos.
- **#207** — **Decisiones sobre las dudas abiertas de s34** (S35-1 a S35-6): recarga arriba, paso hacia adelante en la ficha, bancos de prueba por estación, convención del puntero, instrumentos solo en el expediente y la Heavy 900 sin cambios.
- **Sesión 36** (2026-12-18 / 2026-12-29): cambios **208–213** (detalle en v35 §4 y en los 2 expedientes de `50_documentacion/encargos/202612/`; cubre los encargos `20261218_avances_y_alertas` y `20261218_porcentaje_sin_espacio`, sin traspaso intermedio). Salto de 4° básico medido, pestaña «Avances y alertas» publicada con reglas en R y porcentajes sin espacio:
- **#208** — **Salto de 4° básico en Costa Central medido antes de publicar**: de 3 a 13 establecimientos con sus cuatro indicadores bajo su GSE; no se explica por un cambio de GSE (2 de 13 cambiaron de grupo, hacia uno de promedio igual o menor) y 12 bajaron frente a 2024; en el país también subió. Resuelve el pendiente 2 de v34.
- **#209** — **Pestaña «Avances y alertas» publicada**: reglas y textos en R con su prueba de 21 comprobaciones, el bloque en su propio marcador sin cambiar el hash del payload y la cuarta pantalla `#alertas`. Resuelve el pendiente 1 de v34.
- **#210** — **La pestaña lleva solo 4° básico y 2° medio** (D-S36-1), para que toda fila abra la ficha en su grado; 6° y 8° básico quedan fuera mientras el motor no los muestre.
- **#211** — **Leyenda alineada sobre la tinta y marcas en cajas de 30 px** (D-S36-5): el hueco entre la tinta de los títulos y cada borde es el mismo, y los textos de las dos filas empiezan en la misma columna.
- **#212** — **Nada de la pestaña sale de su contenedor**: leyenda que se ajusta bajo 1.240 y 900 px, etiqueta «Sin comparación» y marcador dentro del párrafo, medido entre 360 y 1.920 px.
- **#213** — **Porcentajes sin espacio antes del signo** en la pestaña y en los textos de las barras, con la prueba de alertas rechazando la forma vieja (regla canónica del titular del 2026-12-18).
- **Sesión 37** (2026-12-29 / 2026-12-30): cambios **214–219** (detalle en v36 §4 y en el expediente de `50_documentacion/encargos/202612/`; cubre el encargo `20261229_traspaso_slep_2027`, sin traspaso intermedio). Cinco comunas que postergaron su traspaso fuera de sus SLEP, con la misma regla en los tres productos, sitio publicado y pipeline desde una copia limpia:
- **#214** — **Cinco comunas que postergaron su traspaso salen de sus SLEP** (Mejillones, Sierra Gorda, Rengo, Ñuñoa y Peñaflor), con un archivo de postergaciones común a los tres productos SIMCE y la planilla oficial intacta; cambian cuatro SLEP y ninguna cifra de un establecimiento. Resuelve el pendiente 7 de v35.
- **#215** — **Regla de traspaso con año y mes, contrastada con el directorio**: el catálogo se detiene si la dependencia de alguna comuna contradice la regla, para que los traspasos de julio de 2027 no se den por hechos antes de tiempo.
- **#216** — **Guarda de los años de «Avances y alertas»**: el motor no se construye si el dato trae una evaluación más nueva que la que nombran los textos, y dice qué constantes cambiar.
- **#217** — **El catálogo de SLEP llega hasta el año en curso, 2027**, y no hasta el siguiente (decisión del titular del 2026-12-30, común a los tres productos): los SLEP de 2028 entran cuando empiece ese año.
- **#218** — **Repositorio en orden y `renv` sin avisos**: excepciones de estructura declaradas, prototipo del radar en andamios y los anexos de los encargos fuera de la revisión de dependencias. Resuelve parte del pendiente 3 de v35.
- **#219** — **El pipeline corre desde una copia limpia, del paso 32 al 36**: seis planillas con mayúscula en el nombre detenían el paso 34; se renombraron sin cambiar su contenido.


---

## Delta del backlog (consolidación v14)

- **+21 entradas reconciliadas** respecto al último conteo verificable (83 a v09):
  84–87 (s10), 88–90 (s11), 91–96 (s12), 97–100 (s13), 101–104 (s14).
- **Cierre de A22:** este documento es la reconciliación que v10–v13 difirieron.
  En adelante, el conteo acumulado se actualiza en este archivo en cada cierre, no
  se difiere.
- **3 categorías nuevas** en la taxonomía (Verificación/auditoría;
  Decisión/gobernanza de producto; Documentación de proyecto), todas por
  separación de categorías existentes que acumularon entradas de naturaleza
  distinta; sin reclasificar entradas históricas (la subdivisión opera sobre la
  distribución, no reescribe entradas previas).
- **En observación:** "Documentación de proyecto (suite/política)" está bajo el 2%
  (1 entrada); se absorbe en una sesión futura si no acumula. "Decisión /
  gobernanza de producto" (3%) y "Verificación / auditoría" (6%) quedan por encima
  del umbral de absorción.

---

## Delta del backlog (consolidación v15)

- **+2 entradas** (105–106): P-PALETA-v2 (#105) y P-DOC-RENDER (#106). Total 104 → **106**.
- **Sin categorías nuevas:** #105 entra en "Visualización / diseño — rediseño UI"
  (15 → 16); #106 en "Documentación de proyecto (suite/política)" (1 → 2).
- **"Documentación de proyecto (suite/política)" alcanza el 2%** (2 entradas): sale
  del umbral de absorción <2% en el que quedó en observación en v14.

---

## Delta del backlog (consolidación v16)

- **+1 entrada** (107): P-ORG (#107). Total 106 → **107**. Verificado contra el
  detalle cronológico (último #106 a v15), no contra la tabla heredada (A22).
- **Sin categorías nuevas:** #107 entra en "Limpieza / deuda técnica" (11 → 12).
  Ninguna categoría cruza el 25% ni cae bajo el 2% con este cambio; sin subdivisión
  ni absorción.
- **Cierre de la deuda de cierre de s16:** el traspaso v16 §9 declaraba el total en
  107, pero la entrada no se había integrado al archivo (quedó descrita en v16 §4
  sin numerar aquí). Esta consolidación la integra, manteniendo A22 (no diferir el
  conteo).
- **⚠️ Deuda de integridad detectada (heredada de la reconciliación v14/v15, NO de
  P-ORG):** la suma de la tabla de clasificación temática da **106** (105 a v15 + 1
  de P-ORG), mientras el correlativo global —la fuente de verdad por A22— da **107**.
  El descuadre de 1 nació en la reconciliación v14: una de las entradas 84–106 nunca
  se asignó a una categoría al recalcular la distribución. El conteo correlativo
  (1–107) es correcto y es la cifra válida; la clasificación es una vista derivada
  con un faltante de 1 por localizar. **No se corrige reasignando entradas
  históricas a ciegas** (violaría la regla de no reescribir entradas previas);
  queda como pendiente menor para una sesión de higiene del backlog: identificar la
  entrada huérfana entre 84–106 contra el detalle de cada traspaso v10–v14 y
  declarar su categoría con una nota, sin renumerar.

---

## Delta del backlog (consolidación v17)

- **+3 entradas** (108–110): consolidación del backlog a v16/107 (#108),
  P-SUITEDOC-INLINE + P-SUITEDOC-SANEAMIENTO (#109) y regeneración de la suite de
  `slep_idps` como standalone offline + retiro de `inline_suite.R` (#110). Total
  107 → **110**. Verificado contra el detalle cronológico (último #107 a v16), no
  contra la tabla heredada (A22).
- **Sin categorías nuevas:** #108 entra en "Limpieza / deuda técnica" (12 → 13);
  #109 y #110 en "Documentación de proyecto (suite/política)" (2 → 4). Ninguna
  categoría cruza el 25% ni cae bajo el 2% con estos cambios; sin subdivisión ni
  absorción.
- **#109 es trabajo sobre repo distinto (`herramientas_dev`/`suitedoc`)**, no sobre
  `slep_idps`. Se contabiliza aquí porque la solicitud del titular (documentación
  compartible offline de este proyecto) lo originó y su intención primaria es la
  herramienta de documentación de `slep_idps`; el detalle de ejecución del paquete
  vive en `suitedoc/dev_logs/` (no en este repo).
- **Cierre de la deuda de cierre de s17:** el traspaso v17 §5 declaró el total en
  110 con las entradas 108–110 descritas pero pendientes de escribir en este
  archivo (A22: no diferir el conteo). Esta consolidación las integra.
- **⚠️ Deuda de integridad heredada (sin cambios respecto a v16):** la suma de la
  tabla de clasificación temática sigue arrastrando el descuadre de 1 nacido en la
  reconciliación v14/v15 (una entrada de 84–106 sin categoría asignada). Con el
  delta v17 la tabla suma **109** (106 a v16 + 3 de v17) frente al correlativo
  **110**; el faltante de 1 es el mismo de v16, no uno nuevo (los 3 cambios de v17
  sí se clasificaron). El correlativo (1–110) es la cifra válida (A22); la
  clasificación es vista derivada con el faltante heredado por localizar
  (pendiente P-BACKLOG-INTEGRIDAD, sin renumerar entradas históricas).

---

## Delta del backlog (consolidación v19)

- **s18: +0 entradas.** Cierre puramente documental (escritura de 108–110 —ya
  contadas en s17—, versionado de traspasos s16/s17, rotación del escáner,
  eliminación de un stray cruzado). Por la nota metodológica y el criterio explícito
  del propio v18 (§4: "la numeración global del backlog NO avanza"; §5: "Delta v18:
  0 entradas nuevas"), s18 no aporta cambios al correlativo. Total a v18 = **110**.
- **s19: +9 entradas** (111–119): los 9 ítems UI/UX del motor (Ítems 1, 2, 3, 5, 6,
  7, 8, 9, 10). Total 110 → **119**. Verificado contra el detalle cronológico (último
  #110 a v17), no contra la tabla heredada (A22). Cada ítem es una solicitud
  distinguible que el titular enumeró (4 y 11 quedaron diferidos a s20); aunque se
  ejecutaron en 3 encargos autónomos y ~13 commits técnicos, se cuenta por solicitud,
  no por commit (nota metodológica). El bugfix 8b (cruce territorio→EE) iba dentro del
  Ítem 8 reportado por el titular, no se cuenta aparte.
- **Clasificación:** los 9 ítems entran en "Visualización / diseño — rediseño UI"
  (16 → 25): todos son presentación/UX del motor (ancla, barras, definición, media
  móvil, selector de grado, modal, botón). Ninguna categoría cruza el 25% (25/119 =
  21%) ni cae bajo el 2%; sin subdivisión ni absorción. (Los porcentajes de la tabla
  son indicativos —nota de la sección—; la fuente de verdad del cuadre es la columna
  N° contra el correlativo.)
- **Cierre de P-BACKLOG-INTEGRIDAD (integrado en s19, NO es entrada nueva):** la deuda
  de integridad heredada de v14/v15 (la tabla sumaba 109 vs correlativo 110) se cerró
  reasignando la entrada huérfana **#93** (bugfix dedup de establecimientos por RBD,
  s12) a "Saneamiento / calidad de datos de presentación" (14 → 15), dejando la tabla
  en 110 = correlativo ANTES de integrar los 9 ítems. Es una reconciliación de la
  vista derivada con el correlativo, no un cambio correlativo nuevo (no añade un #111
  propio). Tras integrar los 9 ítems, tabla y correlativo avanzan juntos a **119**. La
  deuda de integridad queda **CERRADA**: la suma de la tabla vuelve a cuadrar con el
  correlativo.
- **Deuda A38 de s18 versionada en s19:** acto operativo (versionar el traspaso v18 y
  el escáner que s18 dejó sin pushear); no entra al correlativo, igual que en s18.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla
  temática = **119**; correlativo global (detalle cronológico, último #119) = **119**;
  fila Total del resumen estadístico = **119**; encabezado del archivo = v19/**119**.
  Los cuatro cuadran.

---

## Delta del backlog (consolidación v21)

- **s20: +11 entradas** (120–130): P-TIPOGRAFIA (#120) + 10 ítems del lote UI directo
  (#121–130). Total 119 → **130**. Razonado en v20 §5; verificado contra el detalle
  cronológico (último #119 a v19), no contra la tabla heredada (A22). NO suman: el fix
  del Bug s7-1 en `.ancla` (bugfix hallado por Claude Code, no reportado por el titular),
  el ítem #19 del lote (solo diagnóstico) y la consolidación recursiva del cronológico
  s18/s19 (criterio v18).
- **s21: +3 entradas** (131–133): polígono GSE de referencia en el radar (#131), texto
  del bloque azul (#132) y eliminación de la leyenda duplicada (#133). Total 130 →
  **133**. NO suman: la afinación de textos (refinamiento de #132), los diagnósticos
  read-only (análisis), la decisión versionada (justificación de #131) y el deploy/push
  (operativo).
- **Clasificación:** #120 (tipografía) → "Limpieza / deuda técnica" (13 → 14:
  tokenización/refactor de la escala tipográfica a 7 tokens). #121–133 (10 del lote s20
  + 3 de s21) → "Visualización / diseño — rediseño UI" (25 → 38). Recalculada la columna
  % sobre 133.
- **⚠️ Observación de umbral:** "Visualización / diseño — rediseño UI" llega a **38/133
  = 29%**, cruzando el umbral del 25% que en deltas previos se vigilaba para subdivisión.
  NO se subdivide aquí: exigiría reclasificar entradas históricas (contra la regla
  append-only / A37). Queda **EN OBSERVACIÓN** para una sesión de higiene del backlog
  (mismo criterio con que v14 puso categorías en observación), p. ej. separar "tweaks de
  presentación" de "features de visualización" sin renumerar.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática
  = **133**; correlativo global (detalle cronológico, último #133) = **133**; fila Total
  del resumen estadístico = **133**; encabezado del archivo = v21/**133**. Los cuatro
  cuadran.

---

## Delta del backlog (consolidación v23)

> Esta consolidación integra **dos** sesiones que el maestro no había recogido: s22
> (cuyas piezas quedaron preparadas en el traspaso v22 pero no se escribieron aquí, por
> haber cerrado s22 con todo sin commitear) y s23. Verificado contra el detalle
> cronológico (último #133 a v21), no contra la tabla heredada (A22).

- **s22: +8 entradas** (134–141): #134 `.axis-lab.b` por peso; #135 alto de barras; #136
  leyenda media móvil; #137 tope comparador 4→10; #138 color sin-diferencia; #139
  señalética sigdif temporal; #140 etiqueta externa segmentos finos; #141 texto "qué
  refleja un puntaje alto". Total 133 → **141**. NO suman: #9 cerrado sin código
  (DS22-1), el refresco de `documentar.R` (mantención de doc) y los diagnósticos de zona.
- **s23: +3 entradas** (142–144): #142 anclas del indicador en una fila (#5); #143
  etiquetas del radar sin colisión (#8); #144 eliminación del rótulo "Mirada integral".
  Total 141 → **144**. NO suman: la publicación del lote s22 (#138–141 ya numeradas en
  s22), la eliminación de `PanelEvolucion` y la corrección del comentario de `ScoreBar`
  (higiene hallada por Claude Code, no solicitudes del titular; mismo criterio que el fix
  `.ancla` en s20), P-DOC-REGEN (mantención de doc) y el deploy/push (operativo).
- **Clasificación:** #134 → "Limpieza / deuda técnica" (14 → 15); #135–140 (6) y #142–144
  (3) → "Visualización / diseño — rediseño UI" (38 → 47); #141 → "Documentación
  conceptual / contenido" (9 → 10). Recalculada la columna % sobre 144 (cambia el
  denominador de todas las filas).
- **⚠️ Observación de umbral (continúa de v21/v22):** "Visualización / diseño — rediseño
  UI" pasa de 38/133 (29%) a **47/144 (33%)**. Sigue cruzando el 25% pero NO se subdivide:
  el backlog es append-only y la categoría es coherente por intención (presentación del
  motor). Permanece **EN OBSERVACIÓN** para una sesión de higiene del backlog (candidata a
  subdividir, p. ej. "comparador" vs "ficha/histórico", sin renumerar).
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática
  = **144** (5+5+14+47+4+15+10+7+15+9+6+3+4); correlativo global (detalle cronológico,
  último #144) = **144**; fila Total del resumen estadístico = **144**; encabezado del
  archivo = v23/**144**. Los cuatro cuadran.

---

## Delta del backlog (consolidación v25)

> Integra **s24** (administrativa, 0 al correlativo) y **s25** (+3). Verificado contra el
> detalle cronológico (último #144 a v23), no contra la tabla heredada (A22).

- **s24: +0 entradas.** Sesión administrativa (DEC-s24-1): consolidación del backlog a
  v23/144 (el delta v23 de este archivo), eliminación de CSS muerto `.evol-*`/`.fr-head`
  (P-CSS-MUERTO) y deploy del lote. Trabajo recursivo/higiene; por la nota metodológica no
  aporta cambios al correlativo. Total a v24 = **144**.
- **s25: +3 entradas** (145–147): valor de la media móvil en la vista histórica (#145),
  distancia vs GSE en el tooltip de indicador (#146) y señalética `·` para años históricos
  sin comparación publicada (#147). Total 144 → **147**. NO suman: la documentación de
  cobertura histórica (decisión + constancia en pipeline `34`/`35` + nota visible 2019), las
  correcciones de texto de la vista histórica, la reubicación de la leyenda de media móvil
  (P-LEYENDA-MMOVIL-UBICACION) y la eliminación de la regla CSS `.hist-leg` (P-CSS-HIST-LEG)
  —higiene—, ni el deploy/push (operativo).
- **Clasificación:** #145–147 (3) → "Visualización / diseño — rediseño UI" (47 → 50).
  Recalculada la columna % sobre 147; por ser un cambio de denominador pequeño (144→147),
  solo "Rediseño UI" varía su redondeo (33% → 34%); las demás filas conservan su % redondeado.
- **⚠️ Observación de umbral (continúa de v21/v23/v24) — ATENDIDA:** "Visualización / diseño —
  rediseño UI" pasa de 47/144 (33%) a **50/147 (34%)**, sigue sobre el 25%. Esta consolidación
  **atiende** la observación con una **vista analítica no-correlativa** (opción 2): una
  sub-tabla bajo la tabla temática que desglosa las 50 entradas por zona del motor para
  lectura, SIN reclasificar, renumerar ni alterar el correlativo ni la tabla temática
  (append-only / A37). La categoría temática se conserva intacta; la sub-tabla es un lente.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática =
  **147** (5+5+14+50+4+15+10+7+15+9+6+3+4); correlativo global (detalle cronológico, último
  #147) = **147**; fila Total del resumen estadístico = **147**; encabezado del archivo =
  v25/**147**. Los cuatro cuadran. La sub-tabla analítica suma **50** internamente (no entra al
  cuadre correlativo).

## Delta del backlog (consolidación v29)

> Integra **s29 y s30** (+9; un solo traspaso, v29, cubre las dos sesiones: s29 se
> extendió en ocho encargos, s29–s29i, y s30 en dos, s30a–s30b). Verificado contra el
> detalle cronológico (último #147 a v25), no contra la tabla heredada (A22). Primer
> cierre instrumentado del repositorio (`cierre_sesion_autonomo_cc_v14.md`).

- **s26–s28: sin filas en este archivo.** Los traspasos v26–v28 existen; el correlativo
  quedó en **147** a v25 y este archivo no registra entradas de esas sesiones.
- **s29 + s30: +9 entradas** (148–156). Foco: comparador de entidades (nacional y establecimiento), contraste accesible en toda la interfaz y exportación de datos e imagen, todo desplegado. NO suman: la línea de contraste
  (tokens `-txt`, `--gris` en la raíz, chips, anclas y glosa, sufijo de significancia,
  retiro de mayúsculas sostenidas), las correcciones de defectos de #150/#151, el rótulo
  "territorio" → "entidad", la reorganización de los tabs del modal, los cinco
  despliegues a `docs/`, los logs, encargos, mockups y la decisión de contraste. Total
  147 → **156**.
- **Clasificación (reparto de autoría):** #148 → "Visualización / diseño — rediseño UI"; #149 → "Visualización / diseño — rediseño UI"; #150 → "Visualización / diseño — rediseño UI"; #151 → "Visualización / diseño — rediseño UI"; #152 → "Visualización / diseño — rediseño UI"; #153 → "Visualización / diseño — rediseño UI"; #154 → "Exportación de datos"; #155 → "Exportación de datos"; #156 → "Exportación de datos". "Visualización / diseño — rediseño
  UI" 50 → **56**.
- **Categoría nueva "Exportación de datos"** (3 entradas, 2%): sacar del motor, como archivo, lo que la pantalla ya dibuja, para que el equipo lo abra fuera de la herramienta. Ejemplo del proyecto: #154, CSV del comparador con los filtros vigentes, en formato Excel español. Se crea porque las tres entradas no son presentación (no cambian lo que se ve) ni pipeline (no tocan el dato), y meterlas en "Visualización / diseño — rediseño UI" habría engordado la categoría que ya está en observación por umbral con entradas que no son suyas.
- **Reclasificaciones:** ninguna.
- **Lectura:** La sesión sigue siendo mayoritariamente de presentación (seis de nueve entradas), lo que empuja otra vez la categoría que está en observación de umbral desde v21; la observación continúa y no se subdivide ni se renumera, por append-only. Lo nuevo del período es que el motor deja de ser solo una pantalla y empieza a tener salidas: tres entradas abren la primera categoría de entrega desde "Deploy / publicación", y la distinción que vale para leer el backlog hacia adelante es publicar el motor (deploy) frente a sacarle datos (exportación).
- **⚠️ Observación de umbral (continúa de v21/v23/v24/v25):** "Visualización / diseño —
  rediseño UI" pasa de 50/147 (34%) a **56/156 (36%)**, sigue sobre el
  25%. La vista analítica no-correlativa de v25 no se actualiza en este cierre (sigue
  desglosando las 50 entradas a v25); no se reclasifica ni se renumera (append-only / A37).
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática =
  **156** (5+5+14+56+4+15+10+7+15+9+6+3+4+3); correlativo global (detalle cronológico,
  último #156) = **156**; fila Total del resumen estadístico = **156**; encabezado del
  archivo = v29/**156**. Los cuatro cuadran. Suma de porcentajes redondeados: 101%.

## Delta del backlog (consolidación v30)

> Integra **s31** (sesión 31; tres encargos autónomos s31, s31b y s31c bajo un solo traspaso, v30, sin traspaso intermedio). Verificado contra el detalle cronológico (último #156 a v29). Segundo cierre instrumentado del repositorio (`cierre_sesion_autonomo_cc_v15.md`).

- **s31: +4 entradas** (157–160). Foco: compuerta de repositorio ejecutada, vista histórica del panorama territorial y corrección del estado sin comparación publicada, todo desplegado. Total 156 → **160**.
- **Clasificación (reparto de autoría):** #157 → "Limpieza / deuda técnica"; #158 → "Visualización / diseño — rediseño UI"; #159 → "Saneamiento / calidad de datos de presentación"; #160 → "Pipeline / motor (código productivo)". "Limpieza / deuda técnica" 15 → **16**; "Visualización / diseño — rediseño UI" 56 → **57**; "Saneamiento / calidad de datos de presentación" 15 → **16**; "Pipeline / motor (código productivo)" 7 → **8**.
- **Categorías nuevas:** ninguna.
- **Reclasificaciones:** ninguna.
- **Lectura:** La sesión rompe el patrón de las anteriores: por primera vez desde v21 la categoría de presentación aporta una sola entrada de cuatro, y el peso se reparte entre gobernanza del cierre, calidad del dato mostrado y pipeline. Lo que la caracteriza no es el volumen sino el método: dos revisiones independientes después del "terminado" encontraron siete defectos que la auditoría del propio ejecutor no vio, y el más grave de la sesión (el estado nulo contado como "sin diferencia") era un defecto del motor ya publicado, no del trabajo nuevo.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática = **160** (5+5+14+57+4+16+10+8+16+9+6+3+4+3); correlativo global (detalle cronológico, último #160) = **160**; fila Total del resumen estadístico = **160**; encabezado del archivo = v30/**160**. Los cuatro cuadran. Suma de porcentajes redondeados: 102%.

## Delta del backlog (consolidación v31)

> Integra **s32** (sesión 32; siete encargos autónomos s32 a s32g bajo un solo traspaso, v31, sin traspaso intermedio). Verificado contra el detalle cronológico (último #160 a v30). Tercer cierre instrumentado del repositorio (`cierre_sesion_autonomo_cc_v15.md`).

- **s32: +9 entradas** (161–169). Foco: cuatro pendientes menores de s31, IDPS 2025 definitivos y la ruta de interfaz (tabla del comparador, foco del modal, rótulo del estado, contraste §5.6), todo desplegado. Total 160 → **169**.
- **Clasificación (reparto de autoría):** #161 → "Saneamiento / calidad de datos de presentación"; #162 → "Visualización / diseño — rediseño UI"; #163 → "Saneamiento / calidad de datos de presentación"; #164 → "Saneamiento / calidad de datos de presentación"; #165 → "Limpieza / deuda técnica"; #166 → "Visualización / diseño — rediseño UI"; #167 → "Visualización / diseño — rediseño UI"; #168 → "Saneamiento / calidad de datos de presentación"; #169 → "Visualización / diseño — rediseño UI". "Saneamiento / calidad de datos de presentación" 16 → **20**; "Visualización / diseño — rediseño UI" 57 → **61**; "Limpieza / deuda técnica" 16 → **17**.
- **Categorías nuevas:** ninguna.
- **Reclasificaciones:** ninguna.
- **Lectura:** La sesión vuelve al patrón de presentación (8 de 9 entradas entre rediseño UI y saneamiento de presentación), pero con foco en accesibilidad y en que el texto diga exactamente lo que el dato permite: plurales, estado sin comparación válida y marca preliminar solo cuando existe.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática = **169** (5+5+14+61+4+17+10+8+20+9+6+3+4+3); correlativo global (detalle cronológico, último #169) = **169**; fila Total del resumen estadístico = **169**; encabezado del archivo = v31/**169**. Los cuatro cuadran. Suma de porcentajes redondeados: 100%.

## Delta del backlog (consolidación v32)

> Integra **s33** (sesión 33; veinte encargos autónomos s33 a s33u, s33k superado por s33m y sin correr, bajo un solo traspaso, v32, sin traspaso intermedio). Verificado contra el detalle cronológico (último #169 a v31). Cuarto cierre instrumentado del repositorio (`cierre_sesion_autonomo_cc_v15.md`).

- **s33: +24 entradas** (170–193). Foco: pendientes de v31 cerrados, matriz de usabilidad entre motores y sus adopciones (sin red, exportación SVG y PNG, verificador, direcciones), todo desplegado. Total 169 → **193**.
- **Clasificación (reparto de autoría):** #170 → "Limpieza / deuda técnica"; #171 → "Visualización / diseño — rediseño UI"; #172 → "Visualización / diseño — rediseño UI"; #173 → "Saneamiento / calidad de datos de presentación"; #174 → "Visualización / diseño — rediseño UI"; #175 → "Visualización / diseño — rediseño UI"; #176 → "Exportación de datos"; #177 → "Visualización / diseño — rediseño UI"; #178 → "Visualización / diseño — rediseño UI"; #179 → "Limpieza / deuda técnica"; #180 → "Gobernanza de datos"; #181 → "Decisión / gobernanza de producto"; #182 → "Verificación / auditoría (independiente)"; #183 → "Saneamiento / calidad de datos de presentación"; #184 → "Saneamiento / calidad de datos de presentación"; #185 → "Exportación de datos"; #186 → "Limpieza / deuda técnica"; #187 → "Pipeline / motor (código productivo)"; #188 → "Pipeline / motor (código productivo)"; #189 → "Limpieza / deuda técnica"; #190 → "Exportación de datos"; #191 → "Exportación de datos"; #192 → "Verificación / auditoría (independiente)"; #193 → "Visualización / diseño — rediseño UI". "Limpieza / deuda técnica" 17 → **21**; "Visualización / diseño — rediseño UI" 61 → **68**; "Saneamiento / calidad de datos de presentación" 20 → **23**; "Exportación de datos" 3 → **7**; "Gobernanza de datos" 5 → **6**; "Decisión / gobernanza de producto" 3 → **4**; "Verificación / auditoría (independiente)" 6 → **8**; "Pipeline / motor (código productivo)" 8 → **10**.
- **Categorías nuevas:** ninguna.
- **Reclasificaciones:** ninguna.
- **Lectura:** La exportación de datos pasa de categoría marginal (3 entradas) a la que más crece junto con rediseño UI (+4 y +7), y verificación y pipeline suman dos cada una; rediseño UI sigue sobre el 25 %, pero por primera vez la sesión reparte su peso entre presentación, exportación e infraestructura del motor.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática = **193** (5+6+14+68+4+21+10+10+23+9+8+4+4+7); correlativo global (detalle cronológico, último #193) = **193**; fila Total del resumen estadístico = **193**; encabezado del archivo = v32/**193**. Los cuatro cuadran. Suma de porcentajes redondeados: 100%.

## Delta del backlog (consolidación v33)

> Integra **s34** (sesión 34; cuatro encargos autónomos s34a a s34d bajo un solo traspaso, v33, sin traspaso intermedio). Verificado contra el detalle cronológico (último #193 a v32). Quinto cierre instrumentado del repositorio (`cierre_sesion_autonomo_cc_v16.md`).

- **s34: +8 entradas** (194–201). Foco: Atrás y posición por vista, cabecera con el logo del servicio, fuentes de marca que cargan, gobCL Bold y verificador de fuentes, todo desplegado. Total 193 → **201**.
- **Clasificación (reparto de autoría):** #194 → "Verificación / auditoría (independiente)"; #195 → "Visualización / diseño — rediseño UI"; #196 → "Limpieza / deuda técnica"; #197 → "Pipeline / motor (código productivo)"; #198 → "Visualización / diseño — rediseño UI"; #199 → "Limpieza / deuda técnica"; #200 → "Verificación / auditoría (independiente)"; #201 → "Visualización / diseño — rediseño UI". "Verificación / auditoría (independiente)" 8 → **10**; "Visualización / diseño — rediseño UI" 68 → **71**; "Limpieza / deuda técnica" 21 → **23**; "Pipeline / motor (código productivo)" 10 → **11**.
- **Categorías nuevas:** ninguna.
- **Reclasificaciones:** ninguna.
- **Lectura:** La sesión empieza validando y termina en identidad visual; el hallazgo de más peso (fuentes que nunca cargaron) salió de medir un cambio estético, y quedó cubierto por el verificador para que no vuelva.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática = **201** (5+6+14+71+4+23+10+11+23+9+10+4+4+7); correlativo global (detalle cronológico, último #201) = **201**; fila Total del resumen estadístico = **201**; encabezado del archivo = v33/**201**. Los cuatro cuadran. Suma de porcentajes redondeados: 97%.

## Delta del backlog (consolidación v34)

> Integra **s35** (sesión 35; tres encargos autónomos bajo un solo traspaso, v34, sin traspaso intermedio: `20261216_slep_proximo_anio_filtro`, congelado, su relanzamiento `20261216_slep_proximo_anio_dc1` y `20261217_ficha_paso_adelante`). Verificado contra el detalle cronológico (último #201 a v33). Sexto cierre instrumentado del repositorio (`cierre_sesion_autonomo_cc_v20.md`).

- **s35: +6 entradas** (202–207). Foco: Filtro SLEP D-C1 publicado, ficha con paso hacia adelante y criterios, orientación y lienzo de «Avances y alertas». Total 201 → **207**.
- **Clasificación (reparto de autoría):** #202 → "Pipeline / motor (código productivo)"; #203 → "Visualización / diseño — rediseño UI"; #204 → "Decisión / gobernanza de producto"; #205 → "Documentación conceptual / contenido"; #206 → "Visualización / diseño — rediseño UI"; #207 → "Decisión / gobernanza de producto". "Pipeline / motor (código productivo)" 11 → **12**; "Visualización / diseño — rediseño UI" 71 → **73**; "Decisión / gobernanza de producto" 4 → **6**; "Documentación conceptual / contenido" 10 → **11**.
- **Categorías nuevas:** ninguna.
- **Reclasificaciones:** ninguna.
- **Lectura:** La sesión sube el peso de las decisiones de producto, que preparan la sección común de alertas de los tres productos.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática = **207** (5+6+14+73+4+23+11+12+23+9+10+6+4+7); correlativo global (detalle cronológico, último #207) = **207**; fila Total del resumen estadístico = **207**; encabezado del archivo = v34/**207**. Los cuatro cuadran. Suma de porcentajes redondeados: 99%.

## Delta del backlog (consolidación v35)

> Integra **s36** (sesión 36; dos encargos autónomos bajo un solo traspaso, v35, sin traspaso intermedio: `20261218_avances_y_alertas` y `20261218_porcentaje_sin_espacio`). Verificado contra el detalle cronológico (último #207 a v34). Séptimo cierre instrumentado del repositorio (`cierre_sesion_autonomo_cc_v21.md`).

- **s36: +6 entradas** (208–213). Foco: Salto de 4° básico medido, pestaña «Avances y alertas» publicada con reglas en R y porcentajes sin espacio. Total 207 → **213**.
- **Clasificación (reparto de autoría):** #208 → "Verificación / auditoría (independiente)"; #209 → "Pipeline / motor (código productivo)"; #210 → "Decisión / gobernanza de producto"; #211 → "Visualización / diseño — rediseño UI"; #212 → "Saneamiento / calidad de datos de presentación"; #213 → "Saneamiento / calidad de datos de presentación". "Verificación / auditoría (independiente)" 10 → **11**; "Pipeline / motor (código productivo)" 12 → **13**; "Decisión / gobernanza de producto" 6 → **7**; "Visualización / diseño — rediseño UI" 73 → **74**; "Saneamiento / calidad de datos de presentación" 23 → **25**.
- **Categorías nuevas:** ninguna.
- **Reclasificaciones:** ninguna.
- **Lectura:** La sesión convierte en código la sección común de alertas decidida en la sesión 35, con las reglas en R y su prueba, y suma dos entradas de calidad de presentación.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática = **213** (5+6+14+74+4+23+11+13+25+9+11+7+4+7); correlativo global (detalle cronológico, último #213) = **213**; fila Total del resumen estadístico = **213**; encabezado del archivo = v35/**213**. Los cuatro cuadran. Suma de porcentajes redondeados: 100%.

## Delta del backlog (consolidación v36)

> Integra **s37** (sesión 37; un encargo autónomo bajo un solo traspaso, v36, sin traspaso intermedio: `20261229_traspaso_slep_2027`). Verificado contra el detalle cronológico (último #213 a v35). Octavo cierre instrumentado del repositorio (`cierre_sesion_autonomo_cc_v21.md`).

- **s37: +6 entradas** (214–219). Foco: Cinco comunas que postergaron su traspaso fuera de sus SLEP, con la misma regla en los tres productos, sitio publicado y pipeline desde una copia limpia. Total 213 → **219**.
- **Clasificación (reparto de autoría):** #214 → "Saneamiento / calidad de datos de presentación"; #215 → "Pipeline / motor (código productivo)"; #216 → "Pipeline / motor (código productivo)"; #217 → "Decisión / gobernanza de producto"; #218 → "Limpieza / deuda técnica"; #219 → "Limpieza / deuda técnica". "Saneamiento / calidad de datos de presentación" 25 → **26**; "Pipeline / motor (código productivo)" 13 → **15**; "Decisión / gobernanza de producto" 7 → **8**; "Limpieza / deuda técnica" 23 → **25**.
- **Categorías nuevas:** ninguna.
- **Reclasificaciones:** ninguna.
- **Lectura:** La sesión corrige qué comunas forman cada SLEP y deja esa regla igual en los tres productos SIMCE. Lo demás es prevención: guardas que detienen el pipeline ante un año atrasado y un repositorio que vuelve a correr fuera de la máquina donde se creó.
- **Verificación de cuadre (cuatro totales):** suma de la columna N° de la tabla temática = **219** (5+6+14+74+4+25+11+15+26+9+11+8+4+7); correlativo global (detalle cronológico, último #219) = **219**; fila Total del resumen estadístico = **219**; encabezado del archivo = v36/**219**. Los cuatro cuadran. Suma de porcentajes redondeados: 100%.
