# Decisión: año de traspaso de las comunas a su SLEP (D-C1, ampliada)

- **Fecha:** 2026-12-29 (la regla base, D-C1, es del 2026-12-16)
- **Sesiones:** 35 (D-C1), 36 (revisión de los traspasos de 2027) y 37 (corrección y regla con mes)
- **Encargo que la implementa:** `50_documentacion/encargos/202612/20261229_traspaso_slep_2027/50_encargo.md`; el archivo común reemplazó al propio el 2026-12-30
- **Código:** reglas en `10_utils/10_traspaso_slep.R`, que usa el paso 33 (`30_procesamiento/33_construir_catalogos.R`); prueba en `tests/test_traspaso_slep.R`
- **Tipo:** datos de referencia. No cambia ninguna cifra de un establecimiento; cambia qué establecimientos agrupa cada SLEP
- **Estado:** aprobada por el titular. D-C1 rige igual en `slep_idps`, `slep_simce_adecuado` y `slep_categoria_desempeno`; hasta hoy no tenía un documento propio en el repositorio: su texto estaba en el encargo `20261216_slep_proximo_anio_dc1`, en los comentarios del paso 33 y en la base de conocimiento del Project

## 1. La regla base (D-C1, titular, 2026-12-16)

- La fuente de SLEP por comuna es la planilla de la Dirección de Educación Pública, `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, hoja `Sheet 1`. No se corrige nunca.
- El año de traspaso de cada comuna es el de `agno_mes_traspaso_educ`, porque esa columna registra las postergaciones. No se usa `agno_traspaso_educ`.
- **Comunas traspasadas:** sus establecimientos con `COD_DEPE` 6.
- **Comunas por traspasar** hasta el año en curso, incluido: sus establecimientos con `COD_DEPE` 1 o 2. Hasta el 2026-12-30 la regla llegaba al año siguiente. El titular la acotó ese día, para los tres productos, junto con el paso de `ANIO_EN_CURSO` a 2027: un traspaso puede postergarse por decreto hasta cuatro meses antes de su fecha (Ley 21.859, artículo único, número 2), así que el calendario de 2028 todavía puede cambiar. Los 12 SLEP que la planilla pone en 2028 entran cuando la constante pase a 2028.
- Una comuna con un año posterior sigue siendo municipal y no se asocia a un SLEP. `2035-1` es la marca de «postergada sin fecha», no un año de traspaso: la ley fija 2035 como último año para traspasar.
- Si una norma cambia después de la planilla, se agrega una fila al archivo de corrección de §2. Reemplaza lo que decía D-C1, que era esperar otra planilla.
- La fecha del sistema no filtra. `ANIO_EN_CURSO` se cambia a mano, y el paso 33 avisa cuando quedó atrás.

## 2. Las cinco comunas que postergaron en diciembre de 2026 (titular, 2026-12-29)

La Ley 21.859, publicada el 17 de diciembre de 2026, permitió pedir la postergación del traspaso del 1 de enero de 2027. El Ministerio de Educación acogió cinco solicitudes el 21 de diciembre, según la prensa. La planilla es anterior y todavía trae `2027-1` para ellas.

| Comuna | SLEP | Planilla | Corregido |
|---|---|---|---|
| Mejillones (2102) | Antofagasta | `2027-1` | `2035-1` |
| Sierra Gorda (2103) | Antofagasta | `2027-1` | `2035-1` |
| Rengo (6115) | Valle Cachapoal | `2027-1` | `2035-1` |
| Ñuñoa (13120) | La Quebrada | `2027-1` | `2035-1` |
| Peñaflor (13605) | Talagante | `2027-1` | `2035-1` |

- **Por qué 2035 y no 2028.** La postergación no tiene una fecha de término cierta. El Ministerio evalúa cada año si la comuna sigue cumpliendo, y la comuna puede mantener sus establecimientos por un año adicional, renovable (Ley 21.040, artículo décimo transitorio, con los incisos que agregó la Ley 21.859). El tope es 2035 (Ley 21.819). La planilla ya marca así a Zapallar, El Carmen y Santo Domingo, con su postergación autorizada. Además, con 2028 el catálogo se detendría al pasar `ANIO_EN_CURSO` a 2028, porque los cuatro SLEP quedarían con dos años de traspaso.
- **Dónde vive la corrección.** En `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv`, una fila por comuna, con el valor de la planilla, el corregido, la norma y la fuente. El paso 33 la aplica. Si la planilla deja de traer el valor anotado, el paso se detiene y nombra la comuna: esa fila sobra.
- **El archivo es común a los tres productos** (titular, 2026-12-29). Su origen es `slep_categoria_desempeno`, con su propia decisión, `20261229_decision_postergaciones_traspaso.md`. Cada producto lleva una copia sin cambios, con md5 `51d5af3c958762831a74cd84c10af6bc`, hasta que exista en el repositorio común de bases. Reemplaza al archivo propio que este proyecto tuvo el 2026-12-30, `correccion_traspaso_slep.csv`, con las mismas cinco comunas y los mismos valores.
- **Se revisa cada año.** Si una de las cinco deja de cumplir o no renueva, su fila cambia al año de traspaso que corresponda.
- **Santo Domingo queda por aclarar.** La planilla le pone `2035-1`, pero su observación habla del 1 de julio de 2027. Sigue fuera del motor, como hasta ahora.
- **Falta** el número de cada resolución: se conocen por la prensa. Un cambio en el archivo se hace en los tres productos a la vez.

## 3. Lo que se confirmó y no cambia

- **Traspasos de julio de 2027:** del Litoral, Los Cerezos y Los Copihues traspasan el 1 de julio de 2027 (Ley 21.859, artículo segundo transitorio). La planilla trae `2027-7`.
- **Chacabuco y Los Viñedos** no traspasan en 2027 (Ley 21.864, de Presupuestos 2027, artículo 39). La ley no fija la fecha nueva: `2028-1` es de la planilla.
- **Calbuco y Requínoa:** su solicitud fue rechazada y podían apelar hasta el 29 de diciembre de 2026, según la prensa. Siguen con `2027-1`. Si una apelación se acoge, se agrega su fila al archivo de corrección.

## 4. La regla usa año y mes, y el directorio la comprueba

Comparar solo el año daría por traspasadas en 2027 a las 20 comunas de julio, que al 30 de abril siguen siendo municipales. El paso 33 compara ahora el año y el mes (`ANIO_DATOS_VIGENTE` y `MES_DATOS_VIGENTE`).

**El mes no es siempre abril.** Las glosas del directorio de establecimientos dicen que su información es al 30 de abril de cada año (`20_insumos/auxiliares/glosas_directorio_oficial_ee.pdf`), pero el de 2025 trae ya como SLEP a las comunas que traspasaron en julio de 2025: Costa Central y Elqui. Con el mes en 4, Costa Central habría desaparecido del motor. Por eso `MES_DATOS_VIGENTE` es 7 con el directorio de 2025, y el paso 33 se detiene si la dependencia del directorio contradice a la regla, en cualquiera de los dos sentidos. Al cambiar de directorio se revisan las dos constantes.

## 5. Efecto y publicación

- En el catálogo, los cuatro SLEP quedan con: Antofagasta, 2 comunas y 58 establecimientos (antes, 4 y 65); Valle Cachapoal, 6 y 50 (antes, 7 y 77); La Quebrada, 2 y 40 (antes, 3 y 58); Talagante, 4 y 28 (antes, 5 y 41). El selector del motor cuenta solo los que tienen datos: 49, 47, 37 y 26 (antes, 55, 71, 53 y 38).
- En el motor, 58 establecimientos con datos dejan de tener SLEP y siguen como municipales de su comuna. Cambian los agregados de esos cuatro SLEP en toda la serie y sus resúmenes de «Avances y alertas». Todo lo demás queda igual.
- **Compuerta de cartera:** ninguno de los tres productos publica este cambio hasta que los tres den el mismo conjunto: `2992 07719a36f9949145de8631d4b5ddd2dd`. Es la línea `catalogo` de `tests/test_traspaso_slep.R` (una línea `cod_slep cod_com_rbd rbd` por establecimiento de `sleps_chile.parquet`, ordenadas por bytes). Son 45 SLEP y 211 comunas; con traspaso 2027, 9 SLEP, 43 comunas y 655 establecimientos. El conjunto de los 9 SLEP que comparaba D-C1 ya no basta: es el mismo antes y después.
- Mientras tanto, `40_salidas/motor_idps.html` trae el cambio y `docs/index.html`, no. `tests/verificar_motor.R` lo sabe (`HASH_PUBLICADO`). Al publicar, se copia el motor a `docs/index.html` y `HASH_PUBLICADO` vuelve a `NULL`, en el mismo commit.

## 6. Fuentes

Consultadas el 2026-12-29.

- Ley 21.859: https://www.bcn.cl/leychile/navegar?idNorma=1231832
- Ley 21.040, artículo décimo transitorio, texto vigente, que señala lo que agregó cada ley: https://www.bcn.cl/leychile/navegar?idNorma=1111237
- Ley 21.864, artículo 39: https://www.bcn.cl/leychile/navegar?idNorma=1231937
- Postergaciones acogidas y rechazadas: https://www.latercera.com/nacional/noticia/mineduc-ya-tiene-su-veredicto-cinco-municipios-cumplen-los-requisitos-para-aplazar-su-ingreso-a-los-slep/
- Plazo de apelación: https://ellibero.cl/newsletter/pwc-chile-presenta-gobierno-dice-que-agua-del-mapocho-es-segura-para-el-riego-razones-del-mineduc-para-no-posponer-traslados-a-slep-en-dos-comunas/
