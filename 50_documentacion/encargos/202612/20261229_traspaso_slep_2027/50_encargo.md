# Encargo autónomo dirigido por meta: comunas que postergaron su traspaso a un SLEP

> El motor agrupa hoy, en cuatro SLEP de 2027, a cinco comunas que postergaron su
> traspaso. El código, la corrección, su prueba y la decisión ya están escritos y
> probados con los datos reales, en Linux. Tu trabajo es instalarlos con dos
> parches, correr dos pasos del pipeline, comprobar que todo queda igual a lo
> medido y publicar `main` sin tocar el sitio.

## 0. Contrato

- **Meta:** que el catálogo de SLEP y el motor de `40_salidas/` dejen de agrupar en su SLEP a Mejillones, Sierra Gorda, Rengo, Ñuñoa y Peñaflor, con la regla de traspaso por año y mes y su prueba, sin que cambie ninguna cifra de un establecimiento ni el sitio publicado
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261229_traspaso_slep_2027`; ORIGEN: ninguno
- **MARCO:** `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con Windows del titular, Git Bash, en la raíz de `slep_idps`; R 4.5.2. Con red para git. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 12 a 19; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C4 y C8); anexo al final
- **PUSH:** autorizado: a `main` de este repositorio, normal, si T1 y T2 quedaron completadas, el 🔒 1 es PASA y la FASE R queda en APROBADO o APROBADO CON ADVERTENCIAS. En cualquier otro caso no se publica nada
- **Grafo:** T1 no depende de ninguna; T2 depende de T1

En lo que sigue, `<EXP>` es el expediente, `<A>` es `<EXP>/anexos` y `<M>` es
`bash <A>/50_medir.sh`. En un comando, cada marcador se escribe con su ruta
completa desde la raíz del repositorio.

**Los scripts del log, en esta máquina.** `Rscript.exe` pasa sus argumentos por el
intérprete de Windows, que corta `|`, `&` y `>`. Por eso todo lo que el marco manda
correr con `log_encargo.R` o con `medir.R` se corre con los mismos argumentos a
través de `bash <A>/50_kit.sh log …` y `bash <A>/50_kit.sh medir …`, que los pasan
por la entrada estándar. Antes de crear el log,
`bash <A>/50_kit.sh eco 'a | b & c > d ^ "e" ñ 🔒'` tiene que devolver esa misma
línea; si no, se corrige `50_kit.sh` y se anota. En `medir`, el comando es siempre
`<M> <clave>`, con `--timeout=600`; `50_medir.sh` trae el comando completo de cada
clave, y se lee antes de usarlo. `medir.R` une las líneas
de la salida con ` / `: el esperado se escribe con esa unión. Una clave que sale vacía se repite a la vista, sin
`2>/dev/null`, para leer la causa.

**INSUMOS.** Todos en `<A>`:

| archivo | qué es |
|---|---|
| `50_t1_reglas.patch`, `50_t1_md5.txt` | los cinco archivos de T1 y su md5 final |
| `50_t2_verificador.patch`, `50_t2_md5.txt` | el verificador de T2 y su md5 final |
| `50_medir.sh` | las mediciones, con nombre |
| `50_comparar_intermedios.R`, `50_comparar_motor.R` | qué cambió en los catálogos y en el motor |
| `50_kit.sh`, `50_kit.R` | el paso de argumentos a los scripts del log |
| `50_0_entorno_esperado.txt` | lo que espera `sonda_entorno.R` |

**ALCANCE.**

| tarea | rutas que puede crear o editar |
|---|---|
| todas | `<A>/trabajo/`, `<EXP>/50_log.md` y, si uno falla en esta máquina, `50_kit.sh`, `50_kit.R` o `50_medir.sh`; en la FASE L, `50_documentacion/encargos/50_indice_encargos.md` |
| T1 | `10_utils/10_traspaso_slep.R`, `tests/test_traspaso_slep.R`, `20_insumos/auxiliares/correccion_traspaso_slep.csv` y `50_documentacion/activa/decisiones/20261229_decision_traspaso_slep.md`, a crear; `30_procesamiento/33_construir_catalogos.R`; en `40_salidas/intermedios/`, los cuatro archivos que escribe el paso 33 |
| T2 | `tests/verificar_motor.R` y `40_salidas/motor_idps.html` |

**PRUEBAS.** `<M> t1prueba`, desde T1, y `<M> t2ver` y `<M> t2alertas`, desde T2,
con el esperado que trae cada tarea.

**El código se instala tal como viene.** Es el que produjo los valores esperados.
Solo se edita si falla por el sistema (una ruta, una codificación), en la línea que
falla y en un commit `fix` propio. Una regla de traspaso no se toca nunca.

**Condiciones de detención.** Solo estas congelan algo:

1. `<M> t1paso` o `<M> t1prueba`, después de los intentos del marco, no dan lo esperado → se congelan T1 y T2. Razón: el motor se construiría con un catálogo de SLEP que nadie midió.
2. `<M> t2comp`, después de los intentos del marco, muestra otro bloque, otra columna u otro territorio cambiado → T2 se congela y no se publica. Razón: serían cifras cambiadas que nadie midió.
3. `<M> k1` no da lo esperado → no se publica. Razón: el push cambiaría el sitio, que espera a los otros dos productos.

Si una tarea se congela, lo instalado y lo que escribió un paso quedan sin commit, no
se restituyen, y van como pendiente con las rutas de `git status --short`. Si se
congela T2, el commit de T1 queda en el `main` local, sin publicar.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala
de decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo: restituir con
`git restore` los tres intermedios que nombra T1, solo después de que `<M> t1int`
dé `mismo_contenido=3 de 3`; `git add -f` de
`20_insumos/auxiliares/correccion_traspaso_slep.csv`; y el push normal a `main`.
Nada más de esta clase. En particular, no: copiar el motor a `docs/index.html`,
borrar archivos, cambiar la planilla de la Dirección de Educación Pública ni
cambiar `ANIO_EN_CURSO`.

## 1. Estado de partida

- `main` y `origin/main` están en `f762d1a`, y fuera de este expediente no hay nada sin commit (hipótesis, se mide en FASE 0: H1).
- Los dos archivos que se modifican tienen el md5 con que se hicieron los parches, y los dos parches se aplican (hipótesis, se mide en FASE 0: H3).
- Lo publicado y el motor de `40_salidas/` son el mismo archivo, y el verificador los da por buenos (hipótesis, se mide en FASE 0: H4).
- En Linux, con R 4.3.3, el código de partida reproduce el hash publicado y el código nuevo da los valores de §5 (fuente: corrida de los pasos 33 y 35 sobre un clon de `f762d1a`, en esta sesión).
- La planilla trae `2027-1` para las cinco comunas, y `2035-1` para otras tres, que nombra como postergaciones autorizadas (fuente: columnas `agno_mes_traspaso_educ` y `urls_otras_fuentes_normativas` del xlsx, en esta sesión).
- El directorio de establecimientos de 2025 trae con `COD_DEPE` 6 a los 150 establecimientos de las comunas con traspaso en julio de 2025, Costa Central entre ellas: por eso `MES_DATOS_VIGENTE` es 7 y no 4 (fuente: cruce del directorio con la planilla, en esta sesión).
- El paso 33 reescribe cuatro intermedios. En esta máquina, tres de ellos quedan con otros bytes y el mismo contenido (fuente: `50_log.md` de `20261216_slep_proximo_anio_dc1`, en esta sesión).
- `*.csv` está ignorado en este repositorio, y `20_insumos/*/*` está autorizado en `50_datos_versionados_autorizados.md` (fuente: `.gitignore` y ese archivo, en esta sesión).

## 2. Decisiones del titular que rigen

| decisión | dónde se aplica |
|---|---|
| Corregir ya las cinco comunas con `2035-1`, con la resolución por citar (2026-12-29) | T1: `correccion_traspaso_slep.csv` |
| Excepción, solo para esas cinco comunas, a «no tocar el catálogo SLEP» y a «el payload conserva su hash» (2026-12-29) | T1 y T2; el 🔒 4 mide que nada más cambia |
| La planilla de la Dirección de Educación Pública no se corrige; la corrección va en un archivo aparte, con comuna, año de la planilla, año correcto, norma y fuente | 🔒 2; T1 |
| Con datos de 2027 no se compara solo el año: las comunas de julio siguen municipales al 30 de abril | T1: `traspaso_rama()` y el grupo 3 de su prueba |
| D-C1: la misma regla en los tres productos, y ninguno publica hasta que los tres den el mismo conjunto (2026-12-16) | 🔒 1; T1, línea `conjunto 2027` |
| No tocar los nombres de establecimientos | 🔒 4 |
| Las alertas se calculan en `10_utils/10_alertas.R`, nunca en el motor, y viajan en su propio marcador | 🔒 3: esos archivos no cambian |
| Porcentajes sin espacio antes del signo, sin «peor situación» ni mayúsculas sostenidas | `<M> t2alertas`, que lo comprueba en todos los territorios |
| El código R no lleva rutas fijas | los archivos de T1 usan `here::here()` |
| Ni el punto medio ni la raya larga como separador en los textos nuevos | los textos de T1, este encargo y las notas del log |
| Ningún commit ni documento lleva la firma de una herramienta | los asuntos de este encargo y la FASE R |
| La carpeta `Claude outputs/` no se usa | nada se escribe ahí |

## 3. Invariantes (🔒)

| # | qué | comando | valor | control positivo |
|---|---|---|---|---|
| 🔒 1 | el sitio publicado no cambia | `<M> k1` | `publicado=c2a9225cdc554ef7df87ba0f98e0843c en_commits=0` | el motor nuevo tiene otro md5 |
| 🔒 2 | la planilla y los demás insumos, intactos | `<M> k2` | `planilla=52602cd9bc9b5acddeffe8c02589e6f7 insumos_cambiados=0` | el archivo de corrección sí sale en `git diff --name-only f762d1a -- 20_insumos`, después de T1 |
| 🔒 3 | el dato IDPS y las reglas de alertas, intactos | `<M> k3` | `idps_largo=b2aab20da2901bfb5152ba223a885be4 intermedios_cambiados=40_salidas/intermedios/sleps_chile.parquet reglas_alertas=0` | la misma línea nombra el único intermedio que sí cambia |
| 🔒 4 | ninguna cifra ni nombre de establecimiento cambia | `<M> k4` | el de T2, punto 3 | en el anexo: un motor con una cifra cambiada sale en `bloques=` |
| 🔒 5 | ningún RUT ni ruta personal en lo que se publica | `<M> k5` | `en_commits=0 en_anexos=0` | `<M> k5control` da `ve=3` |
| 🔒 6 | el kit no se toca | `<M> k6`, contra H5 | igual | si otra sesión lo actualizó, es PASA con la evidencia de ese commit en su reflog |

De los controles, solo `k5control` se corre: los demás ya se vieron al redactar (anexo).
En los 🔒 2 y 3, lo que cambió un commit ajeno integrado es PASA, con ese commit como
evidencia. El 🔒 2 cubre lo versionado.

## 4. FASE 0: hipótesis

Según el marco. Las mediciones van antes del commit del encargo, que lleva
`<EXP>/50_encargo.md` y todo `<A>/`.

| # | medición | esperado | si no se cumple |
|---|---|---|---|
| H1 | `<M> h1` | `puntas=f762d1a` y `fuera_del_expediente=0` | un commit posterior de `origin/main` se integra con `git pull --ff-only` y se anota; si tocó una ruta del ALCANCE, se decide leyendo su diff. Lo que haya sin commit es residuo y no se toca |
| H2 | `<M> h2` | `entorno=comparadas: 9 , difieren: 0`; `consola=2.1.354` o posterior; `paquetes=n=14` | es duda; si falta un paquete, T1 y T2 lo muestran |
| H3 | `<M> h3` | `33=6f77bc90866652b12b69aa9c17529e70 verificador=d7123555cf0c996f8f6de1ce0b885dff` y `parches=0,0` | se busca el commit que lo cambió; si el parche igual se aplica, se sigue y va como decisión |
| H4 | `<M> h4` | `iguales_al_esperado=2` y `verificar_motor: todo cuadra` | se anota: es el punto de comparación de T2 |
| H5 | `<M> h5` | el `HEAD` del kit, que se lee antes con `git rev-parse --short` | es la base del 🔒 6 |

## 5. Tareas

### T1. La regla, la corrección y el catálogo

1. `git apply <A>/50_t1_reglas.patch`, y `<M> t1`, esperado `instalados=5`.
2. `<M> t1paso`, esperado `codigo=0 errores=0 traspaso_avisa=0`, `correccion de traspaso: 5 comunas` y `OK: 45 SLEPs, 2992 establecimientos`. Si la corrida es en 2027, `<A>/trabajo/50_paso33.txt` trae además el aviso de `ANIO_EN_CURSO`: es lo previsto y va como pendiente.
3. `<M> t1int`, esperado `mismo_contenido=3 de 3` y `sleps_antes=3057 sleps_hoy=2992 salen=65 salen_en_correccion=65 entran=0`.
4. `git restore -- 40_salidas/intermedios/catalogo_idps.parquet 40_salidas/intermedios/comunas_chile.parquet 40_salidas/intermedios/establecimientos_chile.parquet`. Si el punto 3 no dio `3 de 3`, no se restituyen: es una duda y quedan sin commit.
5. `<M> t1prueba`, esperado, en cuatro líneas: `reglas: 10 comprobaciones, 0 fallas`; `directorio: datos a 2025-7, 20 comunas en julio de 2027`; `conjunto 2027: 9 SLEP, 43 comunas, 655 establecimientos, md5 a991b06f1dca63b2886cf182d8ef0c80`; `=== TRASPASO OK (21 comprobaciones) ===`.
6. Las seis rutas de la lista `ARCH_T1` de `50_medir.sh`, en tres llamadas, porque `40_salidas/` y `*.csv` están ignorados: `git add -f --` con el archivo de corrección; `git add -u --` con el paso 33 y `sleps_chile.parquet`; y `git add --` con los tres archivos nuevos restantes. Después, el commit con las seis: `feat(slep): traspaso por anio y mes, con las cinco comunas que postergaron`.

Término: `<M> t1commit`, esperado `diferencias=0`.

### T2. El motor

1. `git apply <A>/50_t2_verificador.patch`, y `<M> t2`, esperado `instalados=1`.
2. `<M> t2paso`, esperado `codigo=0 errores=0 traspaso_avisa=0`, `alertas: 6406 filas con avance o alerta, 1167 territorios` y `alertas Costa Central: 11 2 6 14 10 15`. Demora alrededor de un minuto.
3. `<M> t2comp`, esperado `bloques=establecimientos columnas=cod_slep establecimientos=58 sin_slep=58 en_comunas_corregidas=58` y `alertas_resumen=slep/1308/,slep/1316/,slep/201/,slep/602/ alertas_otros=ninguno comparados=9136,1167`: solo cambian el SLEP de 58 establecimientos de las cinco comunas y el resumen de alertas de sus cuatro SLEP.
4. `<M> t2ver`, esperado `iguales_al_esperado=2 fallas=0` y `verificar_motor: todo cuadra`. El publicado se compara con su hash, y el motor nuevo, con el suyo.
5. `<M> t2viejo`, el caso malo, esperado `fallas=1`: el motor publicado, leído como si fuera el nuevo, no pasa.
6. `<M> t2alertas`, esperado, en cuatro líneas: `textos: 6 casos, 0 fallas`; `reglas: Costa Central 11 2 6 14 10 15`; `motor: 1167 territorios, 10188 parrafos revisados, 6406 filas`; `=== ALERTAS OK (21 comprobaciones) ===`.
7. `git add -u --` con las dos rutas de `ARCH_T2`, y el commit: `feat(motor): cuatro SLEP de 2027 sin las comunas que postergaron`.

Término: `<M> t2commit`, esperado `diferencias=0`.

## 6. FASE R y FASE L

Según el marco, con la revisión completa. Lo propio de este encargo:

- **Código propio** para volver a obtener, desde `sleps_chile.parquet` y sin usar `10_traspaso_slep.R`, las comunas y los establecimientos de Antofagasta (2 y 58), Valle Cachapoal (6 y 50), La Quebrada (2 y 40), Talagante (4 y 28) y Costa Central (4 y 73).
- **Caso plantado:** en una copia de `correccion_traspaso_slep.csv` dentro de `<A>/trabajo/`, con extensión `.txt`, cambiar `2027-1` por `2026-1` en una fila y leerla con `traspaso_leer_correccion()` y `traspaso_corregir()`: se detiene y nombra la comuna.
- Ensayo del push: `<M> push`, esperado `0`. El push es `git push origin HEAD:main`.
- `<A>/trabajo/` va completo en el commit del log. Dos de sus archivos quedan vacíos a propósito: `50_copia_publicada.html` y `50_plantado.txt`.
- **Al titular,** como `pendiente`: publicar el sitio cuando los tres productos den la misma línea `conjunto 2027`; completar el número de las cinco resoluciones; revisar cada año si las cinco comunas siguen postergadas; aclarar el año de Santo Domingo, que la planilla da por postergada y cuya observación dice julio de 2027; agregar a Calbuco o Requínoa si se acogió su apelación; y decidir `ANIO_EN_CURSO` en 2027.

**Queda fuera, con su razón:**

- Publicar el sitio: espera a `slep_simce_adecuado` y `slep_categoria_desempeno`.
- La guarda de los años de «Avances y alertas»: va en un encargo aparte, según la ruta aprobada.
- `ANIO_EN_CURSO` en 2027: suma 12 SLEP de 2028 al motor y es otra decisión (fuente: paso 33 corrido con ese valor en una copia, en esta sesión).
- La mención del archivo nuevo en `50_documentacion/suite/`: la suite se regenera completa en su propio encargo.
- La línea de excepción en `.gitignore`: es del bloque 6 de la ordenación, pendiente.

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 5: C1, C4 y C8)
- Rondas: 1 de 3 (un revisor independiente, con los tres papeles)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, modelo 0, no_reejecutables 0; igual con --reejecutar; --simular código 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de §2
- Ronda 1: BLOQUEA 0, CORREGIR 5, MENOR 8
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 7
- Límite declarado: el código corrió con los datos reales en Linux con R 4.3.3, no en Windows con R 4.5.2: FASE 0 y las PRUEBAS lo miden. Las correcciones de la ronda 1 no las vio un revisor: son de texto, salvo una comprobación nueva en `traspaso_corregir()` y tres líneas de los anexos, y el ensayo completo, de FASE 0 al push a un remoto de prueba, se repitió con ellas. Un hallazgo se acogió en parte: la planilla sí nombra como autorizadas las tres postergaciones que marca con 2035, y se agregó la contradicción de Santo Domingo. Los números de las cinco resoluciones no se encontraron
- Condición de la sesión: completa

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| 🔒 1: `<M> k1` | una línea agregada a `docs/index.html` (otro md5), frente al publicado | si | si |
| 🔒 2: `<M> k2` | una línea agregada al directorio de establecimientos (`insumos_cambiados=1`), frente al ensayo (`0`) | si | si |
| 🔒 4 y T2: `<M> t2comp` | un puntaje cambiado (`bloques=establecimientos,ind`) y un nombre cambiado (`bloques=regiones,establecimientos`), frente al motor nuevo (`bloques=establecimientos`) | si | si |
| 🔒 5: `<M> k5` | tres líneas plantadas y una limpia (`ve=3`), y una ruta personal en un commit, frente a los commits del ensayo (`0`) | si | si |
| T1: `<M> t1int` | un nombre de comuna cambiado (`mismo_contenido=2 de 3`) y tres filas menos (`salen=68`), frente al catálogo nuevo | si | si |
| T1: `<M> t1prueba` | el catálogo anterior (`FALLA`, 3 comprobaciones), y una regla que compara solo el año (`FALLA`), frente al nuevo (`OK`) | si | si |
| T1: `<M> t1paso` | `MES_DATOS_VIGENTE` en 4 (`codigo=1`, 8 comunas fuera), y `2028-1` con el año en curso 2027 (se detiene por dos años en un SLEP), frente al código nuevo (`codigo=0`) | si | si |
| T2: `<M> t2viejo` | el motor publicado leído como nuevo (`fallas=1`), frente a los dos archivos en su lugar (`fallas=0`) | si | si |
| FASE R, caso plantado | `2026-1` en la fila de Mejillones (se detiene y la nombra), frente a la corrección real | si | si |
