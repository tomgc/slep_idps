# Traspaso de cierre v36, slep_idps, sesión 37

## 1. Identificación

- **Proyecto:** slep_idps (motor de comparación de los Indicadores de Desarrollo Personal y Social).
- **Versión:** v36. **Fecha:** 2026-12-30. **Sesión:** 37 (abierta el 2026-12-29 en `f762d1a`).
- **Foco:** sacar de sus SLEP a las cinco comunas que postergaron su traspaso, con la misma regla y el mismo archivo que los otros dos productos SIMCE, y publicar los tres sitios. Además, dejar el pipeline corriendo desde una copia limpia y el repositorio en orden.
- **Entorno:** la máquina con Windows del titular. La sesión redactora trabajó en el chat, con la carpeta de repositorios conectada (git solo de lectura), y la consola hizo todo lo que escribe git.
- **Archivos principales modificados:** `10_utils/10_traspaso_slep.R` (nuevo), `10_utils/10_alertas.R`, `30_procesamiento/33_construir_catalogos.R`, `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv` (nuevo), `tests/test_traspaso_slep.R` (nuevo), `tests/test_alertas.R`, `tests/verificar_motor.R`, `50_documentacion/activa/decisiones/20261229_decision_traspaso_slep.md` (nuevo), `50_documentacion/activa/50_excepciones_estructura.md` (nuevo), `40_salidas/intermedios/sleps_chile.parquet`, `40_salidas/motor_idps.html` y `docs/index.html`.
- **Normativos leídos en el cierre:** `> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo` (SETTINGS) y `> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y` (POLITICA), los dos del kit en `b7de348` y con el mismo md5 que las copias de `50_documentacion/activa/` (fuente: `md5sum`, 2026-12-30). Instrumento de cierre: `cierre_sesion_autonomo_cc_v21.md`.

## 2. Resumen ejecutivo

La sesión partió con un error publicado: cuatro SLEP con traspaso en 2027 (Antofagasta, Valle Cachapoal, La Quebrada y Talagante) agrupaban cinco comunas que habían postergado su traspaso. El encargo `20261229_traspaso_slep_2027` las sacó del catálogo y cambió la regla para que compare año y mes; cumplió su meta con 6 de 6 invariantes y FASE R «APROBADO». El titular fijó después un archivo de postergaciones común a los tres productos SIMCE, y este proyecto reemplazó el suyo por ese. También decidió que el catálogo llegue solo hasta el año en curso y que `ANIO_EN_CURSO` pase a 2027. Los tres productos dieron el mismo catálogo (2.992 establecimientos, 45 SLEP y 211 comunas) y el sitio de `slep_idps` se publicó en `de45317`; ninguna cifra de un establecimiento cambió. En paralelo, el paso 35 quedó con una guarda que lo detiene si los años fijos de «Avances y alertas» no son los del dato, `renv` quedó sin avisos y los desvíos estructurales del censo bajaron de 5 a 0. Un repaso encontró que el pipeline se detenía en una copia limpia, por seis planillas con mayúscula en el nombre; quedó corregido. Sigue pendiente el paso 31, que necesita un directorio con RUT que no está en el repositorio: por eso `run_all()` completo no corre en la máquina con Windows.

## 3. Estado al cierre

- **Funciona:** el sitio publicado, igual byte a byte a `docs/index.html` y a `40_salidas/motor_idps.html` (md5 `2332536fb89b86e04f00a6be2b7699b6`, `de45317`). Última verificación, 2026-12-30: `verificar_motor: todo cuadra`, `ALERTAS OK (23 comprobaciones)` y `TRASPASO OK (29 comprobaciones)`, con `catalogo: 2992 07719a36f9949145de8631d4b5ddd2dd`. En el sitio abierto en un navegador, los cuatro SLEP aparecen con «Traspaso 2027», Chacabuco no aparece y Talagante cuenta 26 establecimientos.
- **Funciona en una copia limpia:** los pasos 32 a 36, en Linux, con las tres pruebas en lo esperado (2026-12-30).
- **No funciona:** `run_all()` completo se detiene en el paso 31 si falta `20_insumos/auxiliares/directorio_oficial_ee.csv`, que trae RUT y Git ignora. Hoy falta en la máquina con Windows; se corre con `run_all(skip = 31L)`.
- **Delta respecto de v35:** cinco comunas fuera de sus SLEP y publicadas; regla de traspaso en su propio archivo, con prueba; guarda de años de las alertas; `renv` consistente; 0 desvíos estructurales; planillas con nombre en regla. La revisión de la pestaña «Avances y alertas» y la prueba en Safari de iPhone quedan superadas por declaración del titular (2026-12-30).
- **Los tres productos:** publicados el 2026-12-30, con 0 commits por delante de su remoto (fuente: `git rev-list --count origin/main..HEAD` en los tres, 10:31).
- **Compuerta de repositorio:** corrida sobre una copia con el mismo árbol que `de45317`. Pasan I1, I2, I4, I5, I6, I8 e I9. I3 (la copia no tiene el remoto) e I7 (escáner del día) las resuelve este cierre. I10 falla y no es exigible: `92 desvios propios (versionado_indebido 2, regla_contradictoria 76, revisar 13, remoto_no_github 1)`; el último es de la copia.
- **Repositorio (previo al commit de cierre):** `main` en `de45317`, igual a `origin/main`, sin stash. Con cambios sin commit, solo `50_documentacion/andamios/20261230_errores_asistente_sesion37.md` y `20261230_pendientes_sesion37.md`, además de este paquete.

**Insumos declarados (I9), primer nivel de `./20_insumos`:**

| Entrada | Contenido | Modificado | Tamaño |
|---|---|---|---|
| `./20_insumos` | 33 elementos, 2 de ellos carpetas | 2026-11-06 13:42 | 104,4 MB |

La huella es de la máquina con Windows y no incluye `directorio_oficial_ee.csv`, que solo necesita el paso 31.

## 4. Registro detallado de cambios

**C1. Cinco comunas que postergaron salen de sus SLEP (pendiente 7 de v35).** Archivos: `10_utils/10_traspaso_slep.R`, paso 33, `sleps_chile.parquet`, `motor_idps.html`, `tests/test_traspaso_slep.R` y la decisión. Commits `016905f`, `53b027f` y `34e2964` (encargo) y `dcde7c1` (archivo común). Categoría: Saneamiento / calidad de datos de presentación. Qué: Mejillones, Sierra Gorda, Rengo, Ñuñoa y Peñaflor llevan `2035-1` en un archivo aparte, `20261229_postergaciones_traspaso_slep.csv` (md5 `51d5af3c958762831a74cd84c10af6bc`), igual en los tres productos. Por qué: la Ley 21.859 permitió postergar y la planilla de la Dirección de Educación Pública es anterior; esa planilla no se corrige. Cómo se verificó: log del encargo leído completo (270 líneas, 29 mediciones en lo esperado); en el motor solo cambia el SLEP de 58 establecimientos y el resumen de alertas de cuatro SLEP; el catálogo es el común a los tres. Si la planilla deja de traer el valor anotado, el paso 33 se detiene y nombra la comuna.

**C2. Regla de traspaso con año y mes, contrastada con el directorio.** Archivos: `10_utils/10_traspaso_slep.R` (`traspaso_rama()` y `traspaso_comprobar_dependencia()`), paso 33. Commit `016905f`. Categoría: Pipeline / motor (código productivo). Qué: una comuna cuenta como traspasada según el año y el mes, y el paso se detiene si la dependencia del directorio contradice la regla, en cualquiera de los dos sentidos. Por qué: comparar solo el año daría por traspasadas a las 20 comunas de julio de 2027. Cómo se verificó: casos de la prueba y una simulación del directorio de 2027. Con julio municipal y mes 4, o julio como SLEP y mes 7, quedan 2.992 establecimientos; con el mes equivocado, se detiene.

**C3. Guarda de los años de «Avances y alertas».** Archivos: `10_utils/10_alertas.R` (`alertas_vigencia()`), `tests/test_alertas.R`, decisión de la pestaña §2. Commit `548c6fb`. Categoría: Pipeline / motor (código productivo). Qué: si el dato trae una evaluación más nueva que los años fijos, el paso 35 se detiene antes de escribir el motor y dice qué constantes cambiar. Por qué: la pestaña podía seguir diciendo «la última evaluación (2025)» junto a datos nuevos. Cómo se verificó: 23 comprobaciones, y con un año atrasado el paso se detiene sin escribir.

**C4. Catálogo de SLEP hasta el año en curso, con `ANIO_EN_CURSO` en 2027.** Archivos: los de C2, prueba y decisión §1. Commits `0c462e4` y `f8f15e3`. Categoría: Decisión / gobernanza de producto. Qué: la rama prospectiva llega hasta el año en curso y no hasta el siguiente. Por qué: decisión del titular del 2026-12-30, común a los tres; el calendario de 2028 todavía puede cambiar por decreto. Cómo se verificó: el catálogo no cambia. La prueba falla si se cambia solo la constante o solo la regla.

**C5. Repositorio en orden y `renv` sin avisos.** Archivos: `50_excepciones_estructura.md`, `50_ordenacion_repositorio.md`, `.gitignore`, `.renvignore`, `50_documentacion/andamios/diseno/radar/idps_radar_prototipo.jsx` (movido) y `50_documentacion/traspasos/.gitkeep` (retirado). Commit `3ea46b4`. Categoría: Limpieza / deuda técnica. Qué: los desvíos del censo bajan de 14 a 4, ninguno estructural, y `renv` ignora los anexos de los encargos. Por qué: dos anexos usan `suitedoc`, que no está en `renv.lock`. Cómo se verificó: censo del kit y `renv::status()` sin diferencias en la máquina con Windows.

**C6. Planillas con nombre en minúscula.** Archivos: seis `20_insumos/idps2m2024_*.xlsx` e `idps6b2024_*.xlsx`. Commit `1004314`. Categoría: Limpieza / deuda técnica. Qué: seis renombres, sin cambio de contenido. Por qué: el paso 34 solo acepta minúsculas y se detenía en una copia limpia. Cómo se verificó: los pasos 32 a 36 corren en una copia limpia. Los datos del motor salen idénticos; en `idps_largo.parquet` cambian 4.017 valores de `prom`, en 1,1 × 10⁻¹³ como máximo, y se conserva el archivo versionado.

**C7. Publicación.** Commit `de45317`: `docs/index.html` pasa a ser el motor nuevo y `HASH_PUBLICADO` vuelve a `NULL`. El titular la autorizó al enviar el mensaje. La página descargada tiene el mismo md5. No suma al backlog.

## 5. Backlog acumulativo

Seis entradas nuevas (214 a 219, numeración provisional), en `50_documentacion/activa/backlog_acumulativo.md`. **No suman:** la publicación, el expediente y su evaluación, los dos repasos, el registro de errores, el retiro de la línea de `mktemp` de las preferencias y el tablero de coordinación.

## 6. Bugs de la sesión

- **El pipeline se detenía en una copia limpia.** Síntoma: el paso 34 terminaba con «Algun xlsx no cumple el patron». Causa raíz: Git guardaba seis planillas con mayúscula (`idps2M2024_*`, `idps6B2024_*`) y `PATRON_DATOS` solo acepta minúsculas. En macOS el disco las mostraba en minúscula y el defecto no se veía. Solución: seis `git mv` (`1004314`). Verificación: los pasos 32 a 36 corren en una copia limpia. Patrón aprendido: la reproducibilidad se mide en una copia limpia, no en la carpeta de trabajo. Estado: resuelto.
- **`renv` daba el proyecto por desincronizado.** Síntoma: aviso en cada corrida. Causa raíz: `renv` revisaba los anexos de los encargos y dos usan `suitedoc`. Solución: la carpeta de encargos en `.renvignore` (`3ea46b4`). Estado: resuelto.
- **La prueba no notaba un cambio solo en la constante.** Síntoma: con `ANIO_EN_CURSO` en 2026 y sin volver a correr el paso 33, la prueba pasaba. Causa raíz: leía la constante y no la comparaba con el catálogo guardado. Solución: una comprobación más en `tests/test_traspaso_slep.R` (`f8f15e3`). Estado: resuelto.

## 7. Aprendizajes y restricciones descubiertas

- **El corte del directorio de establecimientos no es siempre abril.** Las glosas dicen 30 de abril, pero el de 2025 ya trae como SLEP a las comunas de julio de 2025. Con el mes en 4, Costa Central habría desaparecido del motor. Regla: el mes se fija a mano y el paso 33 lo contrasta con la dependencia.
- **Una comparación se informa con su tolerancia.** `all.equal()` acepta diferencias de hasta 1,5 × 10⁻⁸: lo que pasa ahí no es «idéntico». Para afirmar identidad se usa `identical()`.
- **Un cambio que toca a los tres productos se redacta después de leer `activa/decisiones/` de los otros dos, en el mismo turno.** Contexto: ERR-37-02 y ERR-37-03.
- **`git add` rechaza una ruta de `40_salidas/`,** porque una regla la ignora aunque esté versionada: para lo ya versionado se usa `git add -u --` con la ruta.
- **La planilla trae a la Antártica (12202) y el directorio no tiene establecimientos públicos ahí:** por eso son 211 comunas y no 212. Al comparar conjuntos se acota antes al mismo universo.

## 8. Decisiones de diseño

- **D-S37-1 (titular, 2026-12-29):** las cinco comunas llevan `2035-1`, con un archivo común a los tres productos y sin tocar la planilla. Alternativa descartada: 2028, que además detendría el catálogo al pasar `ANIO_EN_CURSO` a 2028.
- **D-S37-2 (titular, 2026-12-30):** `ANIO_EN_CURSO` en 2027 y catálogo hasta el año en curso. Alternativas descartadas: dejarlo en 2026, o mostrar también los 12 SLEP de 2028.
- **D-S37-3 (titular, 2026-12-30):** la coordinación con los otros dos productos va en un tablero común y no en mensajes entre chats.
- **D-S37-4 (titular, 2026-12-30):** se conserva el `idps_largo.parquet` versionado frente a la diferencia de 1,1 × 10⁻¹³.
- **D-S37-5 (sesión redactora):** `ANIO_DATOS_VIGENTE` y `MES_DATOS_VIGENTE` se fijan a mano y el directorio los contrasta. Alternativa descartada: deducir el mes del propio directorio, que escondería un dato contradictorio.

Las dos primeras y la quinta viven en `50_documentacion/activa/decisiones/20261229_decision_traspaso_slep.md`.

## 9. Constantes y parámetros

| Constante | Valor anterior | Valor nuevo | Archivo | Motivo |
|---|---|---|---|---|
| `ANIO_EN_CURSO` | 2026 | 2027 | `30_procesamiento/33_construir_catalogos.R` | D-S37-2 |
| `MES_DATOS_VIGENTE` | no existía | 7 | `30_procesamiento/33_construir_catalogos.R` | D-S37-5 |
| `RUTA_CORRECCION` | no existía | archivo común de postergaciones | `10_utils/10_traspaso_slep.R` | D-S37-1 |
| `HASH_ESPERADO` | `36b14fa161b10dd3…` | `ea83f8f3f8b5107f…` | `tests/verificar_motor.R` | catálogo nuevo |
| `HASH_PUBLICADO` | no existía | `NULL` | `tests/verificar_motor.R` | permite que lo publicado y lo construido difieran por un tiempo |

`ANIO_DATOS_VIGENTE` sigue en 2025. Las demás, vigentes en `10_utils/10_alertas.R`, `10_utils/10_configuracion.R` y los pasos 33 y 35.

## 10. Arquitectura de archivos

El escáner lo regenera `/cierre` como último acto sobre el árbol. Archivos nuevos: los de §1, el expediente `50_documentacion/encargos/202612/20261229_traspaso_slep_2027/` y dos registros en `50_documentacion/andamios/`. La carpeta `activa/prototipos/` sale del repositorio. Censo del kit: 0 desvíos estructurales y 4 menores (documentos de `activa/` sin el prefijo `50_`).

## 11. Pendientes y ruta sugerida

**Inventario**

1. **Leer el directorio de establecimientos desde `_canonico`.** Contexto: el paso 31 depura un csv con RUT que no está en el repositorio ni en la máquina con Windows, y por eso `run_all()` completo no corre. `slep_simce_adecuado` ya lee el directorio del espacio común de bases (`20261229_decision_directorio_canonico.md`, D39-1). Tipo: deuda técnica. Impacto: medio. Dependencias: la carpeta `_canonico` en la máquina donde corra. Complejidad: media. Principios: pipeline de cero sin intervención manual; dato personal fuera del repositorio. Precauciones: el catálogo no puede cambiar; revisar los tres lugares que leen `directorio_oficial_ee_publico.csv` (pasos 33 y 35 y `tests/test_traspaso_slep.R`). Enfoque: un encargo que tome como modelo el de `slep_simce_adecuado`. Criterio de éxito: `run_all()` completo sin saltar pasos, con el mismo catálogo y el mismo hash del motor.
2. **Bloque 6 de la ordenación (versionado).** Contexto: 76 archivos versionados que una regla ignora, 13 por revisar y 2 salidas versionadas. Tipo: deuda técnica. Impacto: bajo. Dependencias: conviene después del pendiente 1, que retira un insumo. Complejidad: media. Principios: criterio único de versionado (POLITICA §3). Precauciones: no sacar del índice nada que el sitio o una copia limpia necesiten. Enfoque: encargo según SETTINGS §4.7.2. Criterio de éxito: I10 en PASA y la línea del bloque 6 en `50_ordenacion_repositorio.md`.
3. **Fin de línea (`.gitattributes`).** Contexto: heredado; en el repositorio solo quedan con CRLF 31 anexos de encargos, que son evidencia. Tipo: deuda técnica. Impacto: bajo. Dependencias: ninguna. Complejidad: baja. Principios: portabilidad entre sistemas. Precauciones: en un cambio propio, sin tocar los anexos. Enfoque: tomar el archivo de `slep_categoria_desempeno`. Criterio de éxito: `git ls-files --eol` sin CRLF fuera de los anexos y el motor con el mismo hash.
4. **Ruido numérico de `prom`.** Contexto: D-S37-4 y la primera duda de la compuerta. Tipo: verificación. Impacto: bajo. Dependencias: una sesión en la máquina con macOS. Complejidad: baja. Principios: reproducibilidad. Precauciones: no commitear el parquet regenerado. Enfoque: correr el paso 34 ahí y comparar con `identical()`. Criterio de éxito: causa confirmada o descartada.
5. **Referencia del país en «Avances y alertas».** Contexto: hoy cuenta todos los establecimientos con comparación, también para un SLEP; `slep_categoria_desempeno` propone comparar con el mismo tipo de establecimiento (#28). Tipo: funcionalidad. Impacto: medio, porque cambia textos públicos. Dependencias: decisión del titular en esa sesión. Complejidad: media. Principios: reglas en R con su prueba. Precauciones: no preparar otra propuesta; seguir la común. Enfoque: aplicar la regla aprobada en `10_utils/10_alertas.R`. Criterio de éxito: los tres productos con la misma referencia.
6. **« · » en las vistas antiguas.** Contexto: la regla del titular pide comas o paréntesis; la pestaña «Avances y alertas» cumple, y la cabecera, la ficha, el panorama y el comparador no. Tipo: mejora visual. Impacto: bajo. Dependencias: conviene coordinarla con los otros dos productos, que tienen lo mismo. Complejidad: media. Principios: norma de diseño común. Precauciones: también aparece en la exportación de imágenes y en la glosa del csv. Enfoque: un encargo de texto, con un testigo que cuente apariciones. Criterio de éxito: 0 apariciones visibles como separador.
7. **Traspasos que pueden cambiar.** Contexto: las cinco comunas se evalúan cada año y faltan los números de sus resoluciones; Calbuco y Requínoa podían apelar; Santo Domingo trae `2035-1` y una observación que habla de julio de 2027. Tipo: datos de referencia. Impacto: medio. Dependencias: publicaciones oficiales. Complejidad: baja. Principios: cambio en los tres productos a la vez. Precauciones: no corregir la planilla. Enfoque: una fila en el archivo común. Criterio de éxito: cada comuna con su norma o su resolución citada.
8. **Constantes que se revisan por calendario.** Contexto: cada enero, `ANIO_EN_CURSO` (con 2028 entran los 12 SLEP de ese año). Al llegar el directorio de 2027, `ANIO_DATOS_VIGENTE` en 2027 y `MES_DATOS_VIGENTE` en 4 si las comunas de julio vienen municipales, o en 7 si vienen como SLEP. Tipo: datos de referencia. Impacto: medio. Dependencias: la fecha o el directorio nuevo. Complejidad: baja. Principios: constantes con nombre. Precauciones: cambiarlas en los tres productos. Enfoque: cambiar, correr el paso 33 y la prueba. Criterio de éxito: `TRASPASO OK` y el mismo catálogo en los tres.
9. **Dos cambios al protocolo de encargos** (DP-01 y DP-02 de la evaluación de `20261218_avances_y_alertas`). Contexto: el protocolo cambió después (v1.21, con un script que lleva el log). Tipo: documentación (kit). Impacto: bajo. Dependencias: una sesión del kit. Complejidad: baja. Principios: costo proporcional. Precauciones: ninguna. Enfoque: comprobar si la versión vigente ya los resuelve. Criterio de éxito: resueltos o descartados.
10. **Restos en la máquina con Windows.** Contexto: la carpeta vacía `50_documentacion/activa/prototipos/` y el archivo vacío `.git/stale-maintenance-lock-20261229`. Tipo: limpieza. Impacto: ninguno. Dependencias: ninguna. Complejidad: baja. Principios: orden. Precauciones: comprobar que siguen vacíos. Enfoque: borrarlos a mano. Criterio de éxito: ninguno de los dos existe.

**Resueltos de v35:** 1 y 2 (superados por el titular), 4 (los tres productos ya tienen la sección), 6 (línea retirada de las preferencias) y 7. Del 3 quedan el bloque 6 y el fin de línea.

**Deuda técnica:** el paso 31 es la única dependencia de un archivo que no viaja con el repositorio. La regla de traspaso está escrita en los tres productos; la sesión del kit lleva el tema de tenerla en un solo código.

**Auditoría de cierre (POLITICA 5.6):** 2, no: el paso 31 depende de un archivo ausente (pendiente 1). 5, sí: `traspaso_comprobar_dependencia()`, `alertas_vigencia()` y tres pruebas. 6, sí para el motor; en `idps_largo.parquet` hay ruido numérico (pendiente 4). 7, sí (§9). 8, sí en lo nuevo; quedan nombres heredados con guion, declarados en `50_excepciones_estructura.md`. 9, la guarda es igual a la plantilla en su código (difieren comentarios); no se la vio fallar en la sesión.

**Compuerta de dudas (5 registradas):**

- supuesto: la diferencia de `prom` viene de convertir el número a texto y de vuelta en otro procesador. predicado: en la máquina con macOS, el paso 34 da un `idps_largo.parquet` con `prom` idéntico al versionado. medicion: correr `run_all(only = 34L)` ahí y comparar con `identical()`.
- supuesto: el directorio de 2025 de `_canonico` trae lo mismo que `directorio_oficial_ee_publico.csv`. predicado: con las columnas que usan los pasos 33 y 35, las filas de los dos son iguales. medicion: leer los dos en R y comparar con `identical()`, ordenados por RBD, antes de redactar el encargo del pendiente 1.
- supuesto: las cinco postergaciones se acogieron como informó la prensa. predicado: existe una resolución del Mineduc para cada una de las cinco comunas. medicion: buscar las cinco resoluciones y citar su número en el archivo común.
- supuesto: Calbuco (10102) y Requínoa (6116) traspasan el 1 de enero de 2027. predicado: no hay resolución que acoja su apelación. medicion: buscar esa resolución al abrir la sesión 38; si existe, se suman al archivo común.
- supuesto: Santo Domingo (5606) no traspasa en 2027. predicado: no hay norma que fije su traspaso el 1 de julio de 2027. medicion: leer la norma que cita la observación de la planilla.

**Ruta sugerida para la sesión 38:** (1) el pendiente 1, porque es el único «no» de la auditoría y devuelve el pipeline completo a cualquier máquina del equipo; criterio de éxito, el de su ficha. (2) El bloque 6 y el fin de línea, en ese orden. (3) La referencia del país, si el titular ya decidió la #28. Diferir: el pendiente 4 a una sesión en la máquina con macOS; el 9, a una sesión del kit.

## 12. Instrucciones específicas para la próxima sesión

- ⚠️ NO escribir «peor situación» ni usar mayúsculas sostenidas en ningún texto del producto.
- ⚠️ NO calcular alertas ni avances en el motor: van en `10_utils/10_alertas.R` con su prueba.
- ⚠️ NO escribir un porcentaje con espacio antes del signo, ni usar « · » como separador en texto nuevo.
- ⚠️ NO cambiar `ANIO_EN_CURSO` sin volver a correr el paso 33 y sin acordarlo con los otros dos productos.
- ⚠️ NO preguntar por la revisión de la pestaña «Avances y alertas» ni por Safari: están superadas.
- ✅ ANTES de un cambio que toque a los tres productos, leer el tablero común y las decisiones vigentes de los otros dos repositorios.
- ✅ ANTES de publicar, comprobar que los otros dos productos también pueden hacerlo, si la decisión es conjunta.
- ✅ ANTES de cambiar un texto de la pestaña, correr `tests/test_alertas.R` sobre el motor nuevo y sobre el publicado.
- ✅ ANTES de publicar un cambio visual, medir que nada sale de su contenedor entre 360 y 1.920 px.
- 🔒 No corregir la planilla de la Dirección de Educación Pública: toda corrección va en el archivo común de postergaciones, igual en los tres productos.
- 🔒 No tocar los nombres de establecimientos.
- 🔒 Git desde el puente del chat, solo de lectura y sin `fetch`; todo lo que escribe git lo hace la consola.
- 🔒 El bloque de alertas viaja en su propio marcador, fuera del payload.

## 13. Fragmentos de código de referencia

Los patrones nuevos viven en el repositorio: la regla de traspaso en `10_utils/10_traspaso_slep.R` y su prueba en `tests/test_traspaso_slep.R`. El único que no está en un script es la corrida completa sin el paso 31:

```r
source(here::here("00_build.R"))
run_all(skip = 31L)
```

## 14. Síntesis para la apertura

- **Dónde quedó:** los tres productos SIMCE están publicados con el mismo catálogo de SLEP, sin las cinco comunas que postergaron su traspaso; `slep_idps`, en `de45317`. El pipeline corre desde una copia limpia, salvo el paso 31, que necesita un directorio con RUT que no está en el repositorio. No hay errores conocidos en el sitio.
- **Foco propuesto:** leer el directorio de establecimientos desde `_canonico`, en reemplazo del paso 31. Criterio de éxito: `run_all()` completo sin saltar pasos, con `catalogo: 2992 07719a36f9949145de8631d4b5ddd2dd` y el mismo hash del motor.
- **Acciones al abrir:** leer este traspaso; leer el tablero común; buscar la resolución de Calbuco y Requínoa; comparar el directorio de `_canonico` con el csv del proyecto.
- **Contingencias:**
  - si el directorio de `_canonico` difiere del csv en alguna columna que usa el proyecto, entonces medir el efecto en el catálogo antes de redactar el encargo;
  - si Calbuco o Requínoa obtuvieron su postergación, entonces sumarlas al archivo común en los tres productos;
  - si el titular ya aprobó la #28 en `slep_categoria_desempeno`, entonces ese cambio pasa a segundo lugar en la ruta;
  - si la sesión se abre en la máquina con macOS, entonces correr también la medición del pendiente 4.
- **Insumos de la próxima sesión:**
  1. Normativos (desde el disco): `POLITICA_PROYECTO.md` (`> **Versión 6.9 — vigente.** Documento maestro único de arquitectura y`) y `SETTINGS_Y_PROMPTS_OPERACIONALES.md` (`> **Versión 57.** Emitida con el protocolo de encargos v1.18 por el encargo`), de `50_documentacion/activa/`.
  2. Opcionales: `CLAUDE.md` (los encargos corren en la consola).
  3. Específicos: `traspaso_cierre_v36.md`; `50_documentacion/activa/decisiones/20261229_decision_traspaso_slep.md`; `10_utils/10_traspaso_slep.R`; `30_procesamiento/31_depurar_directorio_oficial.R`; `30_procesamiento/33_construir_catalogos.R`; `tests/test_traspaso_slep.R`; y, en `slep_simce_adecuado`, `50_documentacion/activa/decisiones/20261229_decision_directorio_canonico.md`.
- **Nota final obligatoria:** si algún archivo listado cambió entre sesiones, adjuntar la versión más actualizada al abrir y avisarlo en ese momento, debajo del mensaje de apertura.

## 15. Errores del asistente

| momento | disparador | que_paso | regla_violada | causa_raiz | salvaguarda_presente | patron | gatillo_observable | intentos_previos | costo |
|---|---|---|---|---|---|---|---|---|---|
| ERR-37-01: preparación del encargo de traspasos | asistente lo señaló espontáneamente | corrió `git fetch` desde el puente del chat, que escribe en `.git/`; dejó un `maintenance.lock` que el puente no puede borrar | traspaso v35 §12: git desde el puente, solo de lectura | trató `fetch` como lectura | la instrucción heredada, transcrita en el acuse de la misma sesión | PAT-03, comando de git que escribe corrido en el puente | comando-entorno: `git fetch` en una llamada al puente | 0 | un candado huérfano, renombrado a `.git/stale-maintenance-lock-20261229` (vacío, sin efecto) |
| ERR-37-02: ruta propuesta en la apertura | asistente lo señaló espontáneamente | recomendó el archivo de corrección en este proyecto sin decir que el titular, ese mismo día en `slep_simce_adecuado` (traspaso v38, D38-5), lo había dejado para el repositorio común de bases | leer lo vigente de los productos hermanos antes de proponer un cambio de cartera (D-C1) | leyó las notas del Project, donde la decisión figura abierta, y no el traspaso v38 del repositorio hermano | POLITICA §0.7: el Project es hipótesis hasta verificarla en el repositorio | PAT-01, fuente secundaria con la primaria disponible | afirmar-sin-leer: opción de cartera ofrecida sin leer el traspaso vigente de los hermanos | 0 | se le informó al entregar el encargo |
| ERR-37-03: encargo `20261229_traspaso_slep_2027`, entregado sin leer la decisión del 2026-12-29 de `slep_categoria_desempeno` | usuario lo corrigió («leiste esto? si no, hazlo ahora») | el encargo creó un archivo de corrección propio, cuando el titular ya había fijado uno común a los tres productos, con otro nombre, otras columnas y detención en vez de aviso | leer lo vigente de los productos hermanos antes de un cambio de cartera (D-C1) | una búsqueda en los hermanos se cortó por tiempo y la reemplazó por el traspaso v36 de ese producto y su catálogo, sin mirar sus decisiones ni sus encargos del día | D-C1; ERR-37-02, registrado la misma sesión | PAT-01, fuente secundaria con la primaria disponible | encargos-premisas: encargo de cartera sin la lista de `activa/decisiones/` de cada hermano leída en el turno | 1: ERR-37-02, el mismo mecanismo | un segundo cambio para reemplazar el archivo; las cifras y el catálogo son los mismos |
| ERR-37-04: mensaje del orden del repositorio (2026-12-30) | usuario lo señaló sin nombrarlo error (reporte de la consola) | el mensaje pedía correr el censo «con --repo apuntando a la raíz», y el script solo acepta `--repo=` seguido de la ruta, con el signo igual; el primer intento falló | auditar cada comando de un mensaje contra el script antes de entregarlo | describió el argumento con palabras, aunque lo había corrido con el signo igual en su copia | la regla de auditar los comandos; la cabecera del script, leída en el mismo turno | PAT-02, comando descrito en prosa sin comprobar su forma exacta | comando-entorno: argumento de un script nombrado sin su forma exacta | 0 | un intento fallido, que la sesión de consola resolvió sola |
| ERR-37-05: orden del repositorio, commit `3ea46b4` (2026-12-30) | asistente, en el repaso de la sesión, al correr la compuerta de cierre | tituló «Bloques 5 y 6» la nota de la ordenación, como si el bloque 6 (versionado) estuviera resuelto; solo había resuelto una de sus líneas, y la I10 marca 92 desvíos | afirmar un estado solo con la medición que lo decide | tomó el nombre que el traspaso v35 le daba a la línea `!` por el bloque completo, sin leer SETTINGS §4.7.2 ni correr el inventario | la compuerta de cierre del kit, que mide el bloque 6 | PAT-01, parte de una tarea declarada como la tarea completa | afirmar-sin-leer: bloque de la ordenación dado por hecho sin su inventario | 0 | una corrección en dos documentos |
| ERR-37-06: repaso de la sesión y mensaje de las seis planillas (2026-12-30) | usuario lo señaló sin nombrarlo error (la consola se detuvo al comparar) | afirmó que los siete parquet regenerados eran idénticos y pidió «contenido idéntico» como resultado esperado; en `idps_largo.parquet` cambian 4.017 valores, en 1,1 × 10⁻¹³ como máximo | una comparación se informa con la tolerancia con que se hizo | comparó con `all.equal()`, que acepta diferencias de hasta 1,5 × 10⁻⁸, y lo informó como igualdad exacta | ninguna en la copia; la comparación exacta del paso 4 del mensaje | PAT-13, igualdad con tolerancia informada como exacta | cifras-datos: «idéntico» escrito a partir de `all.equal()` | 0 | una detención de la consola y una corrección en tres documentos |
| ERR-37-07: mensaje de publicación del sitio (2026-12-30) | asistente, en el segundo repaso de la sesión | pidió la autorización para publicar este producto sin decir que los otros dos todavía no podían publicarse; la decisión común (D-C4) pide publicarlos juntos | D-C4: después de que los tres cumplan, los tres juntos, con la revisión del titular | trató el catálogo igual en los tres como la única condición; no avisó del estado de los otros dos, que estaba en el tablero | el tablero de los tres productos, leído en el mismo turno | PAT-07, condición conjunta comprobada solo en parte | restriccion-no-propagada: autorización pedida sin nombrar lo que faltaba de la condición | 0 | los sitios no calzaron por unos minutos: `slep_idps` se publicó a las 10:23 y el último de los otros dos, después de las 10:30 |

**Fricciones**
- friccion: las sesiones de los tres productos se mandaban mensajes que el titular llevaba de un chat a otro → tablero común en el Project, que cada sesión lee y actualiza.
- friccion: se volvió a preguntar por la revisión de la pestaña y por Safari → registradas como superadas, con la instrucción de no volver a preguntar.

## 16. Fuera del repositorio

| qué | dónde quedó | por qué no hace falta, o cómo se vuelve a obtener |
|---|---|---|
| Tablero de coordinación de los tres productos (`claude/tablero_productos_simce.md`) | base de conocimiento del Project «Simce» | coordina y no es fuente: las decisiones están en los tres repositorios, y lo que toca a este proyecto, en §8 y §11 |
| Copia de trabajo en Linux y scripts de medición (catálogo, comparación de parquet y de motores, simulación del directorio de 2027) | contenedor temporal de la sesión | son medios: sus resultados están en §4 y §11 y se repiten con una copia limpia del repositorio y `tests/test_traspaso_slep.R` |
| Diseño y línea editorial comunes de «Avances y alertas» (`claude/diseno_avances_y_alertas.md`, `claude/linea_editorial_alertas.md`) | base de conocimiento del Project «Simce» | lo que rige aquí está en `20261218_decision_avances_y_alertas.md`, §3 a §5; `slep_simce_adecuado` anotó en el tablero que los depositará en su ordenación |

La sesión escribió en la base de conocimiento del Project: el tablero, `claude/por_depositar_idps_s37.md`, `claude/errores_idps_s37.md` (hoy solo remite al repositorio) y una nota en `claude/decision_cartera_slep_traspaso.md`. En la memoria del Project quitó la línea de `mktemp`; las preferencias sobre Safari y sobre la coordinación entre productos las agregó el registro automático.
