# Decisión: pestaña «Avances y alertas» del motor IDPS (P-AVANCES-ALERTAS)

- **Fecha:** 2026-12-18
- **Sesiones:** 35 (criterios, orientación de uso y lienzo aprobados; traspaso v34 §8) y 36 (alcance de grados, forma del bloque y ajustes de la leyenda).
- **Encargo que la implementa:** `50_documentacion/encargos/202612/20261218_avances_y_alertas/50_encargo.md`.
- **Código:** reglas y textos en `10_utils/10_alertas.R` (fuente única), con su prueba en `tests/test_alertas.R`; bloque del payload en el paso 35 (`30_procesamiento/35_generar_motor_html.R`); pantalla en `30_procesamiento/35_motor_template.html` (`AlertasPantalla`).
- **Tipo:** decisión de producto. No cambia ninguna cifra publicada de las otras vistas: el payload de siempre conserva su hash §8.2.
- **Estado:** criterios, orientación de uso, diseño, grados (D-S36-1) y leyenda (D-S36-5) adoptados por el titular; D-S36-2 a D-S36-4 son decisiones de la sesión redactora de la sesión 36, informadas al titular. Esta decisión reúne en el repositorio lo que hasta la sesión 36 vivía en el Project «Simce» (`claude/propuesta_alertas_idps.md` y `claude/diseno_avances_y_alertas.md`) y en el lienzo «Avances y alertas de IDPS: propuesta», que pasan a ser antecedentes.

## 1. Alerta, prioridad y avance (D-S35-A, D-S35-B)

- **Alerta:** un indicador significativamente bajo su grupo socioeconómico (`sigdifgru = -1`, dato de la Agencia, sin recalcular). Cuatro indicadores por grado.
- **Prioridad de una fila:** crítica, 4 de 4 indicadores bajo su GSE; alta, 2 o 3; seguimiento, 1.
- **Avances**, solo en una fila con comparación hoy y sin alerta, y en este orden (el primero que se cumple):
  1. **Salió de alerta:** 1 o más indicadores bajo su GSE en la evaluación anterior y ninguno hoy, con comparación hoy.
  2. **Subió frente a la anterior:** subida significativa (`sigdif = 1`) en 2 o más indicadores.
  3. **Sobre su GSE:** 2 o más indicadores sobre su GSE y ninguno bajo.
- **Denominador:** establecimientos con comparación frente a su GSE. Los que tienen puntaje y no tienen comparación en ningún grado del nivel quedan fuera del total, como grupo visible y con su motivo.

## 2. Grados y años (D-S36-1)

La pestaña lleva **solo 4° básico y 2° medio**, los grados del motor (`GRADOS_MOTOR`), para que toda fila abra la ficha del establecimiento en su grado. Última evaluación: 2025 en los dos; evaluación anterior: 2024 en los dos. El lienzo aprobado en la sesión 35 incluía 6° y 8° básico; el titular lo acotó el 2026-12-18 al ver que el motor no muestra esos grados. Ampliar el motor a 6° y 8° básico es otra decisión, que cambiaría `GRADOS_MOTOR` y todas las vistas.

**Guarda de los años (2026-12-30).** Los años se fijan a mano. Si el dato trae una evaluación más nueva, `alertas_vigencia()` detiene el paso 35 antes de escribir el motor y dice qué constantes cambiar. Así la pestaña no sigue diciendo «la última evaluación (2025)» junto a un motor que ya muestra la siguiente.

Constantes: `ALERTAS_GRADOS`, `ALERTAS_ULTIMA`, `ALERTAS_ANTERIOR`, `ALERTAS_NIVEL`, `ALERTAS_CRITICA`, `ALERTAS_ALTA_MIN`, `ALERTAS_AVANCE_MIN` y `ALERTAS_MAX_COMUNAS`, en `10_utils/10_alertas.R`.

## 3. Unidad, niveles y cambio (D-S35-C)

- **Una fila por establecimiento y grado.** Las tarjetas y el cambio cuentan filas; la cifra principal cuenta establecimientos distintos, con su desglose por grado.
- **Selector «Todos | Básica | Media»** solo en esta pestaña (Básica es 4° básico; Media, 2° medio). **«Todos» junta grados solo en conteos de establecimientos;** los porcentajes van siempre por grado, nunca en «Todos».
- **Cambio frente a 2024**, por grado: los que tenían sus cuatro indicadores bajo su GSE y hoy siguen, ya no lo están, ya no tienen comparación o ya no tienen resultados; los que no lo estaban y ahora sí; y, aparte, **los que en 2024 no tenían comparación con su GSE y ahora tienen los cuatro bajo** (D-S36-4, sesión 36: en Costa Central, 12 y 1 en 4° básico; el lienzo los sumaba como 13).
- **Referencia nacional** por grado («en el país, Q%»), salvo cuando el territorio es el país.

## 4. Orientación de uso (D-S35-D)

- La fila dice cuáles indicadores están bajo su GSE (cuatro marcas, A, C, P y H) y la evaluación anterior lleva su año.
- Cautela de una línea bajo los avances. Lenguaje de apoyo; nunca una etiqueta de juicio (el titular vetó una expresión de ese tipo el 2026-12-18).
- Panel «Cómo usar esta lista» con los cuatro pasos del Modelo de uso de datos para el mejoramiento escolar de la Agencia (2021), la lista como insumo del diagnóstico del PME y tres cautelas (percepciones recogidas por cuestionario; la significancia depende del tamaño; en cada evaluación responden estudiantes distintos), y qué refleja un puntaje alto en cada indicador (Mineduc, 2019).
- El nombre abre la ficha en el grado de la fila (paso hacia adelante, como S35-2). Descarga CSV con punto y coma y BOM, con todas las filas del filtro activo.

## 5. Diseño (D-S35-E y norma común de los productos hermanos)

Orden de la pestaña: controles (Territorio y Nivel); título «Avances y alertas en <territorio>» y frase de apoyo; resumen; tarjetas de avances (azul) con su cautela; tarjetas de alertas (crítica con fondo rojo, alta, seguimiento), que filtran la tabla y se quitan con un segundo clic o con «Quitar filtro»; barra de estado con la descarga; leyenda; tabla (avances primero, después alertas por prioridad; 50 filas por tramo con «Mostrar N más»); panel «Cómo usar esta lista»; notas.

- **Resumen:** hasta cuatro párrafos breves a todo el ancho, en un bloque #FFFDF7 con borde #E4DCC6 y radio 9 px; 14 px entre párrafos e interlineado 1,7; lenguaje completo para quien solo ve esta pantalla; siglas definidas al aparecer; textos que se adaptan a las cifras y al territorio (0, 1 y más de 1; sin datos; un solo establecimiento; sin comunas si el territorio es una comuna; las cinco comunas con más casos y «N en otras M comunas»; sin comparación con el país si el territorio es el país; punto de miles).
- **Resaltado:** marcador #FFF3C4 que cubre el texto con margen (padding .14em .32em, radio 4 px, `box-decoration-break: clone`), texto en tinta #23303A, sin negrita; una o dos marcas por párrafo.
- **Tabla:** Establecimiento (nombre y RBD), Comuna, Nivel (grado y año), Prioridad (etiqueta: crítica con fondo rojo y texto blanco; alta, fondo rosado y texto rojo oscuro; seguimiento, fondo crema; avance, fondo blanco con anillo azul; nunca verde para lo bueno), Avance o alerta (tipo y detalle), Frente a su GSE (cuatro marcas en una línea, con el borde superior en el color del indicador y un recuadro con el nombre completo, el estado, el puntaje, la diferencia en puntos con el promedio de su GSE y las dimensiones), Bajo su GSE y Sobre su GSE.
- **Bloque fijo** al bajar, desde la línea de estado (estado y descarga, leyenda y encabezados), bajo la barra de pantallas y con su altura medida. En pantallas de 1.180 px o menos la tabla se desplaza a lo ancho y el bloque no queda fijo.
- **Leyenda** (D-S36-5, decisión del titular del 2026-12-18): una grilla con las mismas columnas en sus dos filas (los cuatro indicadores; y bajo, sobre, sin diferencia y sin comparación con su GSE), para que los textos de las dos filas empiecen en la misma columna, y cada marca en una caja de 30 px, centrada. La ayuda «Pasa el cursor o toca una marca…» va debajo del recuadro. **Alineamiento vertical** de una caja con texto: el espacio visible entre la tinta del texto y el borde superior es igual al que queda entre la tinta y el borde inferior; se mide sobre una captura (los píxeles que pinta la letra, en los títulos de la columna izquierda, «Indicadores:» y «Frente a su GSE:»), no sobre la caja de la línea, y se corrige con el relleno inferior.
- **Sin mayúsculas sostenidas** en ningún texto ni etiqueta, salvo siglas; sin « · » como separador; los excluidos se nombran con su motivo y nada más.

## 6. Dónde vive cada cosa (D-S36-2, D-S36-3)

- **Las reglas y los textos se calculan en R** (`10_utils/10_alertas.R`), una vez para cada territorio que el selector ofrece (país, región, SLEP y comuna, cada uno sin dependencia y, salvo el SLEP, con cada dependencia) y cada nivel. El motor acota las filas ya clasificadas por territorio y nivel (con `pasaTerr`, como las otras vistas) y dibuja. **Excepción declarada:** las tarjetas cuentan en el motor esas filas clasificadas en R (un conteo de filas, sin ninguna regla); su coincidencia con R la miden el instrumento del encargo y el último párrafo del resumen en `tests/test_alertas.R`.
- **El bloque viaja en su propio marcador** (D-S36-2) (`__ALERTAS_DATA__`, comprimido como el payload), fuera de `json_root`: el payload de siempre no cambia y `tests/verificar_motor.R` sigue exigiendo el mismo hash §8.2. `tests/test_alertas.R` prueba las reglas, los textos (casos armados a mano, byte a byte, y defectos de redacción en todos los territorios y niveles) y el bloque del motor.
- **Cuarta pantalla** (D-S36-3) con dirección propia, `#alertas`, junto a `#panorama`, `#ficha` y `#comparador`; usa el mismo territorio que el panorama y su selector.

## 7. Cifras de referencia en Costa Central (paso 35 y prueba, sesión 36)

13 de los 65 establecimientos con comparación tienen sus cuatro indicadores bajo su GSE (13 en 4° básico y 1 en 2° medio; 1 en los dos); 22,4% en 4° básico y 8,3% en 2° medio, frente a 8,2% y 5,2% en el país. Filas: salió 11, subió 2, sobre su GSE 6, crítica 14, alta 10 y seguimiento 15 (58 filas). 19 establecimientos con avance y 36 con alerta; 2 fuera del total. Las fija `tests/test_alertas.R`.

El salto de 4° básico (3 establecimientos en 2024 y 13 en 2025) no se explica por un cambio de GSE: 2 de los 13 cambiaron de grupo, los dos hacia uno de promedio igual o menor; 12 bajaron significativamente frente a 2024 en al menos un indicador; y el promedio de cada GSE se movió un punto como máximo. En el país la proporción también subió (de 5,9% a 8,2%). Medición de la sesión 36, sobre `idps_largo.parquet` (md5 `b2aab20da2901bfb5152ba223a885be4`).
