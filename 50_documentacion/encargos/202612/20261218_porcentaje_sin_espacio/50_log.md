---
expediente: 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio
repo: slep_idps
protocolo: "v1.16"
encargo_md5: "8991d3614afc4eff03376d7be42c5732"
origen: ninguno
inicio: 2026-12-18T15:09:02-03:00
fin: 2026-12-18T15:22:10-03:00
hash_inicial: "17919f9"
hash_final: "547e990"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 2, bloquea: 1, corregir: 6, menor: 22, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO", bloquea: 0, repara: 0, advierte: 0, reparados: 0}
invariantes: {pasa: 8, total: 8}
errores_por_origen: {ejecucion: 0, encargo: 1, protocolo: 0, entorno: 0}
dudas_abiertas: 1
intervenciones_humanas: 1
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: no_medible, duracion_min: 13, espera_humana_min: 0, duracion_activa_min: 12, desvio_estimacion: no_medible}
push: "no"
---

# Log · Porcentajes sin espacio antes del signo en el motor IDPS

- **Meta:** que todo porcentaje del motor se escriba sin espacio antes del signo, en la pestaña Avances y alertas y en los textos de las barras, con la prueba vigilando la regla; sin push.
- **Fecha:** 2026-12-18
- **Repo y rama:** slep_idps, main
- **EXPEDIENTE:** 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio · **ORIGEN:** ninguno
- **EJECUCIÓN (declarada):** celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
- **ESTIMACIÓN (declarada):** sin base (n < 5)
- **Orquestación real:** modelo claude-opus-5-5 (F0); esfuerzo high, el declarado en EJECUCIÓN, no medible en la sesión porque el titular lanza con herdr (D-16); orquestación secuencial; subagentes usados: 0, por contrato.
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, C4, C8)
- **Grafo:** T1 independiente; T2 requiere T1.
- **Plan de concurrencia:** sin subagentes (0, por contrato).
- **ENTORNO:** Claude Code en la estación Windows del titular, lanzado con herdr con el directorio en <REPO>; shell Git Bash; modo de permisos auto; red solo git ls-remote; sin instalaciones; R 4.5.2 en el PATH; sin node ni navegador.
- **Topes de esfuerzo:** 3 intentos por bug; 2 ciclos de reparación en FASE R; 1 reintento por comando que falla por causa transitoria.

## J. Juicio

- Meta y resultado: que todo porcentaje del motor se escriba sin espacio antes del signo en Avances y alertas y en los textos de las barras, con la prueba vigilando la regla → cumplida.
- Estado por tarea: T1 completada (f802fc4) · T2 completada (547e990).
- Commits: 2 en 17919f9..547e990 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO; hallazgos B/R/A = 0/0/0; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 2; BLOQUEA/CORREGIR/MENOR = 1/6/22; MENOR abiertos 0.
- Invariantes: 8/8 PASA; FALLA: ninguno.
- Cifras críticas: intactas (evidencia: hash §8.2 `(= esperado)` en los dos motores, 🔒3 `2 / 0`; `alertas Costa Central: 11 2 6 14 10 15` en el paso 35 y en `<PRUEBA>`; 🔒4 `73`).
- Decisiones autónomas de mayor riesgo: una, reversible: correr las formas exactas del gancho de §0.3 punto 7 dentro de dos `.sh` para medirlas con `medir.R` (alternativa descartada: correrlas sueltas con su `esperado:` en una edición aparte).
- Desviaciones respecto del encargo: ninguna.
- Calidad del encargo: 1 defecto (premisa_refutada: `kit_head` previsto `40840ec`, medido `e1551c7`); escapo_a: no_detectable.
- Dudas abiertas: 1; ¿se registra en la sesión redactora el avance del kit de `40840ec` a `e1551c7`, sin cambio en los instrumentos ni el gancho? (sí o no).
- Errores propios: 0 registrados (4.1); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: (1) la compuerta visual en el navegador y el equipo del titular: el resumen de «Avances y alertas» en Costa Central y en el país, y el texto de ayuda de las barras del panorama, con los porcentajes sin espacio antes del signo; (2) que los textos de la pestaña los revisó `<PRUEBA>` por reglas de redacción, no por lectura; (3) que este encargo no corrió el instrumento de Chrome de la plantilla de forma (D-S36-6).
- No publicado / queda al usuario: push retenido (`main` por delante de `origin/main`), la compuerta visual y la duda del kit.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:13 (ficha; activa 12); compactaciones de contexto 0.

## Registro por fase

### FASE -1: permisos ejercidos

dato: inicio 2026-12-18T15:07:17-03:00

lecturas previas: ninguna

Excepción del arranque (§0.1): la llamada del testigo, la de las rutas y el testigo de permisos corren antes del pre-registro; sus esperados se escriben después, con la marca `(escrito después: arranque)`. La llamada del testigo se corrió con el envoltorio `bash -c` (diferencia (24)). El resto de FASE -1 se copia de `<TRABAJO>/50_preregistro.txt`, cuyos esperados se escribieron en una sola edición anterior a la primera medición.

Arranque, llamada del testigo: `bash -c 'B="$(basename "$(pwd -P)")"; if [ "$(cygpath -m "$(pwd -P)")" = "$(git rev-parse --show-toplevel)" ] && [ "$B" = slep_idps ]; then mkdir -p 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo && echo "$B"; else echo "detenido:$B"; fi'`
esperado: slep_idps (escrito después: arranque)
obtenido: slep_idps

Arranque, llamada de las rutas: `bash -c 'cygpath -m "$(pwd -P)"'`
esperado: una ruta impresa a la terminal (escrito después: arranque)
obtenido: ruta impresa a la terminal (no se transcribe)

Arranque, testigo de permisos: `<TRABAJO>/50_testigo.txt` escrito con `testigo`, leído y editado a `testigo editado`
esperado: escrito, leído y editado sin diálogo pendiente (escrito después: arranque)
obtenido: escrito, leído y editado sin diálogo pendiente

Paso 1. Anexos **(criterio)**: `bash <TRABAJO>/50_fm1_anexos.sh > <TRABAJO>/50_fm1_anexos.txt`, leído con la herramienta de lectura
esperado: las 7 lineas de 4bis: d61ecdede7a7ab5109ce6ba82c9b62d4 50_0_entorno_esperado.txt / b36416e007d3062b830cb55a6f79c448 50_10_alertas.R / 34123dbc305575460b27eaa9f4362b94 50_35_motor_template.html / 222da17b5da987b21d3cacebe46a25e7 50_avisos.awk / f2b2c4034e04355f16f26f27d2dad7e9 50_decision_avances_y_alertas.md / cbbc8a42d02ae36345ca4ac5fc3f0b39 50_f0_repo.sh / 19c1c699ffa12bd1af30c7f10eddc740 50_test_alertas.R (rutas completas bajo <EXP>/anexos/), ninguna otra linea
obtenido: las 7 lineas de 4bis, con sus md5 y en ese orden; ninguna otra linea (leido de <TRABAJO>/50_fm1_anexos.txt)

F0. Modelo **(dato)**:
esperado: claude-opus-5-5
obtenido: claude-opus-5-5

F1. Shell **(criterio)**: `bash -c 'uname -s | grep -c MINGW'`
esperado: 1
obtenido: 1

F2. R en una línea y su versión **(criterio)**: `bash -c 'Rscript --no-init-file -e "cat(1 + 1, R.version[[\"minor\"]])" 2>/dev/null | tail -1'`
esperado: 2 5.2
obtenido: 2 5.2

F3. `medir.R` en la estación **(dato**, un solo esperado para las tres**)**: `medir.R` con `--log=<TRABAJO>/50_fm1_medir_log.md --esperado='a-b' --comando='bash <TRABAJO>/50_fm1_medir.sh'`; las tres últimas líneas del log de prueba; `medir.R --revisar=<TRABAJO>/50_fm1_medir_log.md`
esperado: terminal rc 0 y coincide: si; ultimas tres lineas del log de prueba medir: / esperado: a-b / obtenido: a-b; --revisar esperado: 1 \| medidos: 1 \| sin_medir: 0 \| escrito_despues: 0 \| obtenido: 1
obtenido: terminal rc 0 y coincide: si; ultimas tres lineas del log de prueba medir: / esperado: a-b / obtenido: a-b; --revisar esperado: 1 \| medidos: 1 \| sin_medir: 0 \| escrito_despues: 0 \| obtenido: 1

Las tres últimas líneas del log de prueba:

```text
 medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_fm1_medir.sh`
 esperado: a-b
 obtenido: a-b
```

F4. `Rscript` con `renv`, la guarda y los paquetes **(dato)**: `bash <TRABAJO>/50_fm1_rscript.sh`
esperado: fm1_paquetes=14
obtenido: fm1_paquetes=14

F5. Copia de instalación en seco **(criterio)**: `bash -c 'cp -- <EXP>/anexos/50_0_entorno_esperado.txt <TRABAJO>/50_fm1_cp.txt && md5sum <TRABAJO>/50_fm1_cp.txt | cut -d" " -f1'` (rutas literales en el comando)
esperado: d61ecdede7a7ab5109ce6ba82c9b62d4
obtenido: d61ecdede7a7ab5109ce6ba82c9b62d4

F6a. Gancho en seco, calibración **(dato)**: la forma de calibración de §0.3 punto 7 con la salida a `<TRABAJO>/50_fm1_prepush_calibracion.txt`
esperado: 1
obtenido: 1

F6b. Gancho en seco, punta **(dato)**: la forma de la punta de §0.3 punto 7 con la salida a `<TRABAJO>/50_fm1_prepush.txt`
esperado: 0
obtenido: 0

F7. Indexador en seco **(dato)**: `bash <TRABAJO>/50_fm1_indexador.sh` (salida a `<TRABAJO>/50_fm1_indexador.txt`)
esperado: 0
obtenido: 0

F8. Red de git **(dato)**: `bash -c 'set -o pipefail; GIT_TERMINAL_PROMPT=0 git ls-remote origin refs/heads/main | cut -c1-7; echo $?'`
esperado: a2455d4 / 0
obtenido: a2455d4 / 0

F9. Entorno **(criterio** en las claves de la regla 3**)**: `bash <TRABAJO>/50_fm1_entorno.sh`
esperado: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: (se registra) / comparadas: 10 , difieren: 0
obtenido: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / comparadas: 10 , difieren: 0

F10. Los dos `sed -i` en seco **(criterio)**: `bash <TRABAJO>/50_fm1_sed.sh`
esperado: 0 / 1
obtenido: 0 / 1

Estado: completada (todas las formas en lo esperado)

Fricciones de entorno: ninguna

Dudas: ninguna

dato: fin 2026-12-18T15:08:38-03:00

### FASE 0: log, punto de retorno e hipótesis

dato: inicio 2026-12-18T15:09:02-03:00
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h0.sh`
esperado: rama=main / head=2e27998 / origin_main=a2455d4 / head_es_descendiente=0 / origin_reflog=(se registra) / adelante=4 / stash=0
obtenido: rama=main / head=2e27998 / origin_main=a2455d4 / head_es_descendiente=0 / origin_reflog=5 / adelante=4 / stash=0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h1.sh`
esperado: en_expediente=8 / fuera=0
obtenido: en_expediente=8 / fuera=0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h2.sh`
esperado: medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=40840ec
obtenido: medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=e1551c7
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h10.sh`
esperado: maquina: estacion_windows / sesion_abierta: true
obtenido: maquina: estacion_windows / sesion_abierta: true

Nota H2 **(dato)**: md5 y blobs de los cuatro instrumentos y el md5 del gancho iguales a los previstos de §1; `kit_head` avanzó de `40840ec` (previsto) a `e1551c7` con `kit_modificados_total=0` (otra sesión del titular trabajó en el kit, como §1 admite). Va como duda y como fila `premisa_refutada`; no detiene. Base del 🔒5: lo medido aquí.

Paso 3. md5 del encargo: `md5sum <EXP>/50_encargo.md | cut -d' ' -f1` → `8991d3614afc4eff03376d7be42c5732` (a la ficha, `encargo_md5`). `auditoria_redaccion` desde el anexo de auditoría: nivel 3, puntaje 5, rondas 2, BLOQUEA 1+0, CORREGIR 5+1, MENOR 18+4, MENOR abiertos 0, completa.
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_preparar.sh`
esperado: add=0 / 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/50_encargo.md
obtenido: add=0 / 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/50_encargo.md

Paso 4. Commit `docs(encargo)`: `git commit -m "docs(encargo): porcentaje_sin_espacio" -- <EXP>/50_encargo.md 2>/dev/null` (ruta literal en el comando), hash con `git rev-parse --short HEAD`
esperado: [main <hash>] docs(encargo): porcentaje_sin_espacio
obtenido: [main 17919f9] docs(encargo): porcentaje_sin_espacio (escrito después: FASE 0)

hash_inicial: 17919f9 (de `git rev-parse --short HEAD`)
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h3.sh`
esperado: r_una_linea=2 / r_version=(se registra) / paquetes_ok=1
obtenido: r_una_linea=2 / r_version=R version 4.5.2 (2025-10-31 ucrt) / paquetes_ok=1
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h4.sh`
esperado: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: (se registra) / comparadas: 10 , difieren: 0
obtenido: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / comparadas: 10 , difieren: 0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h5.sh`
esperado: 10_utils/10_alertas.R 0f6afacee35b06d1ef19f8529c82ddc3 0f6afacee35b06d1ef19f8529c82ddc3 / tests/test_alertas.R 6c6d69f885cd9d5703a228577cecbf2a 6c6d69f885cd9d5703a228577cecbf2a / 30_procesamiento/35_motor_template.html 5aae2d10e357fb68d44026d8ab41eb25 5aae2d10e357fb68d44026d8ab41eb25 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md f66b849830e021704d42064b136732b5 f66b849830e021704d42064b136732b5 / 40_salidas/motor_idps.html 8bf5b27e2d793b166daed646c1c052f0 8bf5b27e2d793b166daed646c1c052f0 / docs/index.html 8bf5b27e2d793b166daed646c1c052f0 8bf5b27e2d793b166daed646c1c052f0 / 30_procesamiento/35_generar_motor_html.R 1d6574d84b322d2dc06da8de6ddbdfe2 1d6574d84b322d2dc06da8de6ddbdfe2 / tests/verificar_motor.R d7123555cf0c996f8f6de1ce0b885dff d7123555cf0c996f8f6de1ce0b885dff / tests/verificar_motor_helpers.R b55bb2e30e0397735953c8e80714655c b55bb2e30e0397735953c8e80714655c
obtenido: 10_utils/10_alertas.R 0f6afacee35b06d1ef19f8529c82ddc3 0f6afacee35b06d1ef19f8529c82ddc3 / tests/test_alertas.R 6c6d69f885cd9d5703a228577cecbf2a 6c6d69f885cd9d5703a228577cecbf2a / 30_procesamiento/35_motor_template.html 5aae2d10e357fb68d44026d8ab41eb25 5aae2d10e357fb68d44026d8ab41eb25 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md f66b849830e021704d42064b136732b5 f66b849830e021704d42064b136732b5 / 40_salidas/motor_idps.html 8bf5b27e2d793b166daed646c1c052f0 8bf5b27e2d793b166daed646c1c052f0 / docs/index.html 8bf5b27e2d793b166daed646c1c052f0 8bf5b27e2d793b166daed646c1c052f0 / 30_procesamiento/35_generar_motor_html.R 1d6574d84b322d2dc06da8de6ddbdfe2 1d6574d84b322d2dc06da8de6ddbdfe2 / tests/verificar_motor.R d7123555cf0c996f8f6de1ce0b885dff d7123555cf0c996f8f6de1ce0b885dff / tests/verificar_motor_helpers.R b55bb2e30e0397735953c8e80714655c b55bb2e30e0397735953c8e80714655c
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h6.sh`
esperado: babel indice=0 blob_arbol=8830ea360e6bc7ec272015f86b113cda88f2765d blob_head=8830ea360e6bc7ec272015f86b113cda88f2765d cr=0 / d3 indice=0 blob_arbol=33bb880268a5403d6aa21a12389470cebd66e512 blob_head=33bb880268a5403d6aa21a12389470cebd66e512 cr=0 / pako indice=0 blob_arbol=2535eafcc30cfc6bf138e8861723cdb8fd491a80 blob_head=2535eafcc30cfc6bf138e8861723cdb8fd491a80 cr=0 / react-dom indice=0 blob_arbol=fb4e099c05623afac0779278631c0712676e2b65 blob_head=fb4e099c05623afac0779278631c0712676e2b65 cr=0 / react indice=0 blob_arbol=9f467cace439d574903ae9d7aa6ef1068552c2f6 blob_head=9f467cace439d574903ae9d7aa6ef1068552c2f6 cr=0
obtenido: babel indice=0 blob_arbol=8830ea360e6bc7ec272015f86b113cda88f2765d blob_head=8830ea360e6bc7ec272015f86b113cda88f2765d cr=0 / d3 indice=0 blob_arbol=33bb880268a5403d6aa21a12389470cebd66e512 blob_head=33bb880268a5403d6aa21a12389470cebd66e512 cr=0 / pako indice=0 blob_arbol=2535eafcc30cfc6bf138e8861723cdb8fd491a80 blob_head=2535eafcc30cfc6bf138e8861723cdb8fd491a80 cr=0 / react-dom indice=0 blob_arbol=fb4e099c05623afac0779278631c0712676e2b65 blob_head=fb4e099c05623afac0779278631c0712676e2b65 cr=0 / react indice=0 blob_arbol=9f467cace439d574903ae9d7aa6ef1068552c2f6 blob_head=9f467cace439d574903ae9d7aa6ef1068552c2f6 cr=0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h7.sh`
esperado: autocrlf=false
obtenido: autocrlf=false
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h8.sh`
esperado: datos_versionados=73
obtenido: datos_versionados=73
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h9.sh`
esperado: indexador=0 / gancho=0
obtenido: indexador=0 / gancho=0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h12.sh`
esperado: a2455d4 / 0
obtenido: a2455d4 / 0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h13.sh`
esperado: codigo=0 / 0 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_f0_h14.sh`
esperado: pct_espacio_pub=12 / pct_espacio_motor=12 / pct_pegado_pub=1
obtenido: pct_espacio_pub=12 / pct_espacio_motor=12 / pct_pegado_pub=1

Estado: completada (H0, H1, H3 a H10 y H12 a H14 en lo esperado; H2 con `kit_head` distinto del previsto, **(dato)**, sin efecto en md5 ni blobs)

Commits: `17919f9` docs(encargo): porcentaje_sin_espacio

Cambios sustantivos: ninguno (solo el commit del encargo)

Verificación: las mediciones de arriba (H0 a H14 con `medir.R`; el commit con su esperado en una edición anterior)

Alcance: `<EXP>/50_encargo.md` commiteado; `<EXP>/50_log.md` y `<TRABAJO>` sin seguimiento

Regresión: H13, línea base del verificador sobre `<PUB>`: `codigo=0`, `0` y `verificar_motor: todo cuadra`

Subagentes: 0

Bugs: ninguno

Decisiones autónomas: ninguna

Errores propios: ninguno

Defectos del encargo:
  - DE-01: H2 `kit_head` medido `e1551c7`, previsto `40840ec` (premisa_refutada; §1 lo anticipaba como **(dato)**); md5 y blobs iguales a lo previsto

Fricciones de entorno: ninguna

Intervenciones humanas: ninguna

Dudas:
  - el kit avanzó de `40840ec` a `e1551c7` durante el depósito y el lanzamiento, sin tocar los cuatro instrumentos ni el gancho: ¿se registra el avance en la sesión redactora? (sí o no)

dato: fin 2026-12-18T15:12:50-03:00

### FASE T1: Instalación, motor y prueba de la regla

dato: inicio 2026-12-18T15:13:16-03:00

Paso 0: leídos con la herramienta de lectura los INSUMOS `00_build.R`, `10_utils/10_locale.R`, `10_utils/10_utils.R`, `10_utils/10_configuracion.R`, `tests/verificar_motor.R`, `tests/verificar_motor_helpers.R`, `10_utils/10_alertas.R`, `tests/test_alertas.R`, `50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md` y `30_procesamiento/35_generar_motor_html.R` (estado de partida); ninguno decide un criterio.

Verificación:
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_instalar.sh`
esperado: 10_utils/10_alertas.R b36416e007d3062b830cb55a6f79c448 / tests/test_alertas.R 19c1c699ffa12bd1af30c7f10eddc740 / 30_procesamiento/35_motor_template.html 34123dbc305575460b27eaa9f4362b94 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md f2b2c4034e04355f16f26f27d2dad7e9 / 1 1 10_utils/10_alertas.R / 10 10 30_procesamiento/35_motor_template.html / 3 3 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / 8 8 tests/test_alertas.R
obtenido: 10_utils/10_alertas.R b36416e007d3062b830cb55a6f79c448 / tests/test_alertas.R 19c1c699ffa12bd1af30c7f10eddc740 / 30_procesamiento/35_motor_template.html 34123dbc305575460b27eaa9f4362b94 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md f2b2c4034e04355f16f26f27d2dad7e9 / 1 1 10_utils/10_alertas.R / 10 10 30_procesamiento/35_motor_template.html / 3 3 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / 8 8 tests/test_alertas.R
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_paso35.sh`
esperado: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=(se registra) / 0 / 32 / alertas Costa Central: 11 2 6 14 10 15
obtenido: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=1 / 0 / 32 / alertas Costa Central: 11 2 6 14 10 15
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_testigo.sh`
esperado: pct_espacio_motor=0 / pct_espacio_pub=12 / pct_pegado_motor=11 / pct_pegado_pub=1
obtenido: pct_espacio_motor=0 / pct_espacio_pub=12 / pct_pegado_motor=11 / pct_pegado_pub=1
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_verificar.sh`
esperado: codigo=0 / 0 / 1 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / 1 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_prueba.sh`
esperado: codigo=0 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS OK (21 comprobaciones) ===
obtenido: codigo=0 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS OK (21 comprobaciones) ===
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_prueba_pub.sh`
esperado: codigo=1 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS FALLA (2 de 21): Motor: resumen de Costa Central en Todos, byte a byte ===
obtenido: codigo=1 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS FALLA (2 de 21): Motor: resumen de Costa Central en Todos, byte a byte ===
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_alcance.sh`
esperado: encargo_md5=8991d3614afc4eff03376d7be42c5732 /  M 10_utils/10_alertas.R /  M 30_procesamiento/35_motor_template.html /  M 40_salidas/motor_idps.html /  M 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md /  M tests/test_alertas.R
obtenido: encargo_md5=8991d3614afc4eff03376d7be42c5732 /  M 10_utils/10_alertas.R /  M 30_procesamiento/35_motor_template.html /  M 40_salidas/motor_idps.html /  M 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md /  M tests/test_alertas.R
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_preparar.sh`
esperado: add=0 / add_u=0 / 10_utils/10_alertas.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / tests/test_alertas.R
obtenido: add=0 / add_u=0 / 10_utils/10_alertas.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / tests/test_alertas.R

Commit T1: `git commit -m "fix(alertas): porcentajes sin espacio antes del signo" -- 10_utils/10_alertas.R tests/test_alertas.R 30_procesamiento/35_motor_template.html 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md 40_salidas/motor_idps.html 2>/dev/null`
esperado: [main <hash>] fix(alertas): porcentajes sin espacio antes del signo
obtenido: [main f802fc4] fix(alertas): porcentajes sin espacio antes del signo (escrito después: FASE T1)
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_alcance_post.sh`
esperado: status_fuera=0 / 10_utils/10_alertas.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / tests/test_alertas.R
obtenido: status_fuera=0 / 10_utils/10_alertas.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / tests/test_alertas.R
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t1_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

Estado: completada (f802fc4)

Commits: `f802fc4` fix(alertas): porcentajes sin espacio antes del signo (las cuatro rutas de `<INST>` y `<MOTOR>`)

Cambios sustantivos: instalados por copia los cuatro anexos (`<REGLAS>`, `<PRUEBA>`, `<TPL>`, `<DEC>`), con md5 iguales a sus anexos y numstat `1 1`, `8 8`, `10 10` y `3 3`; `<MOTOR>` regenerado con el paso 35 (una corrida).

Verificación: las ocho mediciones de arriba; (a) a (f) en lo esperado: el testigo pasa de `12` a `0` en la forma vieja y de `1` a `11` en la nueva; la prueba da `=== ALERTAS OK (21 comprobaciones) ===` sobre el motor nuevo y `=== ALERTAS FALLA (2 de 21) ...` sobre el publicado (caso malo).

Alcance: antes del commit, exactamente las cinco rutas de la tarea y `encargo_md5` igual; después, `status_fuera=0` y el commit con las cinco rutas.

Regresión: el verificador sobre `<MOTOR>`: `codigo=0`, `0` `[FALLA]`, `1` `(= esperado)`, `verificar_motor: todo cuadra`.

Subagentes: 0

Bugs: ninguno

Decisiones autónomas: ninguna

Errores propios: ninguno

Defectos del encargo: ninguno

Fricciones de entorno: ninguna

Intervenciones humanas: ninguna

Dudas: ninguna

dato: fin 2026-12-18T15:16:19-03:00

### FASE T2: Despliegue en docs/index.html

dato: inicio 2026-12-18T15:16:29-03:00

Paso 0: T2 no pide lecturas propias; depende de T1, completada (verificador y `<PRUEBA>` de T1 en lo esperado).

Verificación:
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_desplegar.sh`
esperado: iguales=0 / pct_espacio_pub=0 / pct_pegado_pub=11
obtenido: iguales=0 / pct_espacio_pub=0 / pct_pegado_pub=11
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_verificar.sh`
esperado: codigo=0 / 0 / 2 / 1 / verificar_motor: todo cuadra / codigo=0 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS OK (21 comprobaciones) ===
obtenido: codigo=0 / 0 / 2 / 1 / verificar_motor: todo cuadra / codigo=0 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS OK (21 comprobaciones) ===
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_alcance.sh`
esperado: encargo_md5=8991d3614afc4eff03376d7be42c5732 /  M docs/index.html
obtenido: encargo_md5=8991d3614afc4eff03376d7be42c5732 /  M docs/index.html
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_preparar.sh`
esperado: add=0 / docs/index.html
obtenido: add=0 / docs/index.html

Commit T2: `git commit -m "deploy(docs): porcentajes sin espacio antes del signo" -- docs/index.html 2>/dev/null`
esperado: [main <hash>] deploy(docs): porcentajes sin espacio antes del signo
obtenido: [main 547e990] deploy(docs): porcentajes sin espacio antes del signo (escrito después: FASE T2)
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_alcance_post.sh`
esperado: status_fuera=0 / docs/index.html
obtenido: status_fuera=0 / docs/index.html
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_t2_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

Estado: completada (547e990)

Commits: `547e990` deploy(docs): porcentajes sin espacio antes del signo (solo `<PUB>`)

Cambios sustantivos: `<PUB>` reemplazado por copia de `<MOTOR>` (`cmp` iguales).

Verificación: (a) `iguales=0 / pct_espacio_pub=0 / pct_pegado_pub=11`; (b) verificador sobre los dos motores (`2` `(= esperado)`, `1` `el mismo archivo`, `verificar_motor: todo cuadra`) y `<PRUEBA>` sobre `<PUB>` con `=== ALERTAS OK (21 comprobaciones) ===`.

Alcance: antes del commit, solo ` M docs/index.html` y `encargo_md5` igual; después, `status_fuera=0` y el commit con `docs/index.html`.

Regresión: el verificador sin argumentos sobre `<PUB>` y `<MOTOR>`: `codigo=0`, `0` `[FALLA]`, `verificar_motor: todo cuadra`.

Subagentes: 0

Bugs: ninguno

Decisiones autónomas: ninguna

Errores propios: ninguno

Defectos del encargo: ninguno

Fricciones de entorno: ninguna

Intervenciones humanas: ninguna

Dudas: ninguna

dato: fin 2026-12-18T15:17:46-03:00

### FASE R: auditoría y reparación

dato: inicio 2026-12-18T15:18:51-03:00

**Inventario de afirmaciones auditables** (derivado del log, antes de auditar):

- R-01: FASE -1 paso 1, los siete anexos con los md5 de §4bis.
- R-02: FASE 0, H0 a H14 en lo esperado (H2 con `kit_head=e1551c7`, dato).
- R-03: `hash_inicial` `17919f9` (`docs(encargo)`).
- R-04: T1 (a), las cuatro rutas de `<INST>` con el md5 de su anexo y numstat `1 1`, `10 10`, `3 3` y `8 8`.
- R-05: T1 (b), paso 35 con `codigo=0`, `0` errores, `32` líneas `RBD <omitido>` y `alertas Costa Central: 11 2 6 14 10 15`.
- R-06: T1 (c), testigo `pct_espacio_motor=0`, `pct_espacio_pub=12`, `pct_pegado_motor=11`, `pct_pegado_pub=1`.
- R-07: T1 (d), verificador sobre `<MOTOR>`: `codigo=0`, `0`, `1` y `verificar_motor: todo cuadra`.
- R-08: T1 (e), `<PRUEBA>` sobre `<MOTOR>`: `=== ALERTAS OK (21 comprobaciones) ===` con las líneas `textos:`, `reglas:` y `motor:` esperadas.
- R-09: T1 (f), `<PRUEBA>` sobre el `<PUB>` de partida: `codigo=1` y `=== ALERTAS FALLA (2 de 21): ...`.
- R-10: T1, commit `f802fc4` con las cinco rutas y `status_fuera=0`.
- R-11: T2 (a), `iguales=0`, `pct_espacio_pub=0`, `pct_pegado_pub=11`.
- R-12: T2 (b), verificador con `2` `(= esperado)`, `1` `el mismo archivo` y `todo cuadra`; `<PRUEBA>` sobre `<PUB>` en OK.
- R-13: T2, commit `547e990` solo con `docs/index.html` y `status_fuera=0`.
- R-14: 🔒1 sin push ni fetch.
- R-15: 🔒2 solo cambian los archivos de `<CAMBIAN>`.
- R-16: 🔒3 el payload de siempre no cambia.
- R-17: 🔒4 datos versionados `73`.
- R-18: 🔒5 instrumentos del kit sin cambios.
- R-19: 🔒6 sin atribución, una línea, sin cuatro dígitos.
- R-20: 🔒7 anexos depositados sin cambios.
- R-21: 🔒8 expediente sin rutas absolutas, RUT ni identidad.
- R-22: alcance global (seis rutas, `status_fuera=0`, `encargo_md5`, scripts citados).
- R-23: regresión completa (verificador sin argumentos tras T2).
- R-24: privacidad por tarea `0 / 0 / 0` en T1 y T2.

**Mediciones de FASE R:**
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_t1.sh`
esperado: alertas=b36416e007d3062b830cb55a6f79c448 / test=19c1c699ffa12bd1af30c7f10eddc740 / template=34123dbc305575460b27eaa9f4362b94 / decision=f2b2c4034e04355f16f26f27d2dad7e9 / 1 1 10_utils/10_alertas.R / 10 10 30_procesamiento/35_motor_template.html / (se registra) / 3 3 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / 8 8 tests/test_alertas.R / t1_pct_espacio_motor=0 / ini_pct_espacio_pub=12 / t1_pct_pegado_motor=11 / ini_pct_pegado_pub=1
obtenido: alertas=b36416e007d3062b830cb55a6f79c448 / test=19c1c699ffa12bd1af30c7f10eddc740 / template=34123dbc305575460b27eaa9f4362b94 / decision=f2b2c4034e04355f16f26f27d2dad7e9 / 1 1 10_utils/10_alertas.R / 10 10 30_procesamiento/35_motor_template.html / 11 11 40_salidas/motor_idps.html / 3 3 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / 8 8 tests/test_alertas.R / t1_pct_espacio_motor=0 / ini_pct_espacio_pub=12 / t1_pct_pegado_motor=11 / ini_pct_pegado_pub=1
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_t1b.sh`
esperado: 32 / 0 / 11 2 6 14 10 15 / 11 2 6 14 10 15
obtenido: 32 / 0 / 11 2 6 14 10 15 / 11 2 6 14 10 15
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_t2.sh`
esperado: md5_pub_head=(se registra) / iguales_md5=si / pub_pct_espacio=0 / pub_pct_pegado=11
obtenido: md5_pub_head=c2a9225cdc554ef7df87ba0f98e0843c / iguales_md5=si / pub_pct_espacio=0 / pub_pct_pegado=11
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_verificar.sh`
esperado: codigo=0 / 0 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_inv_1.sh`
esperado: == candado1 / a2455d4 / 5 / a2455d4 / 0 / == candado2 / 0 / 0 / == candado3 / 2 / 0 / == candado4 / 73
obtenido: == candado1 / a2455d4 / 5 / a2455d4 / 0 / == candado2 / 0 / 0 / == candado3 / 2 / 0 / == candado4 / 73
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_inv_2.sh`
esperado: == candado5 / medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=e1551c7
obtenido: == candado5 / medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=e1551c7
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_inv_3.sh`
esperado: == candado6 / 0 / 0 / 0 / 0 / == candado7 / anexos_iguales=0 / == candado8 / 0 / 0 / 0
obtenido: == candado6 / 0 / 0 / 0 / 0 / == candado7 / anexos_iguales=0 / == candado8 / 0 / 0 / 0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_alcance.sh`
esperado: 10_utils/10_alertas.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / docs/index.html / tests/test_alertas.R / status_fuera=0 / encargo_md5=8991d3614afc4eff03376d7be42c5732
obtenido: 10_utils/10_alertas.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / docs/index.html / tests/test_alertas.R / status_fuera=0 / encargo_md5=8991d3614afc4eff03376d7be42c5732
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_scripts_citados.sh`
esperado: citados=(se registra) / faltantes=0
obtenido: citados=46 / faltantes=0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_prepush.sh`
esperado: 0
obtenido: 0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_prepush_calibracion.sh`
esperado: 1
obtenido: 1
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_plantado.sh`
esperado: 1 / 1
obtenido: 1 / 1
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_r_vaciar.sh`
esperado: lineas=1
obtenido: lineas=1

**Tabla de auditoría:**

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | anexos con los md5 de §4bis | `50_r_anexos.sh` (🔒7, `cmp` contra `50_fm1_anexos.txt`) | `anexos_iguales=0` | `anexos_iguales=0` | ninguna | ninguna | no aplica | no aplica |
| R-02 | H0 a H14 en lo esperado | 🔒1 (`origin/main`, reflog, `ls-remote`), 🔒4 y 🔒5 en `50_r_invariantes.sh` | `a2455d4`, `5`, `73`, H2 igual | iguales | ninguna | ninguna | no aplica | no aplica |
| R-03 | `hash_inicial` `17919f9` | `git diff --name-only 17919f9 HEAD` en `50_r_alcance.sh` | seis rutas | seis rutas | ninguna | ninguna | no aplica | no aplica |
| R-04 | T1 (a) md5 y numstat | `git show <T1>:<ruta> \| md5sum` y `git show --numstat` (`50_r_t1.sh`) | md5 de los anexos; `1 1`, `10 10`, `3 3`, `8 8` | iguales; motor `11 11` (dato) | ninguna | ninguna | no aplica | no aplica |
| R-05 | T1 (b) paso 35 | `awk` sobre `50_t1_paso35.txt` y cruce con `reglas:` de `50_t1_prueba.txt` (`50_r_t1b.sh`) | `32 / 0 / 11 2 6 14 10 15 / 11 2 6 14 10 15` | igual | ninguna | ninguna | no aplica | no aplica |
| R-06 | T1 (c) testigo | `git show <T1>:<MOTOR>` y `git show 17919f9:<PUB>` con `grep -o` (`50_r_t1.sh`) | `0`, `12`, `11`, `1` | `0`, `12`, `11`, `1` | ninguna | ninguna | no aplica | no aplica |
| R-07 | T1 (d) verificador sobre `<MOTOR>` | verificador sin argumentos (`50_r_verificar.sh`) | `codigo=0 / 0 / todo cuadra` | igual | ninguna | ninguna | no aplica | no aplica |
| R-08 | T1 (e) `<PRUEBA>` OK | citado de T1 (no se vuelve a correr, §6 paso 9); `reglas:` cruzada en `50_r_t1b.sh` | seis cifras iguales | iguales | ninguna | ninguna | no aplica | no aplica |
| R-09 | T1 (f) caso malo | citado de T1 (`codigo=1`, `FALLA (2 de 21)`) y testigo `12` de `17919f9:<PUB>` | dispara | dispara | ninguna | ninguna | no aplica | no aplica |
| R-10 | commit T1 con cinco rutas | `git show --numstat` de `f802fc4` (`50_r_t1.sh`) | cinco rutas | cinco rutas | ninguna | ninguna | no aplica | no aplica |
| R-11 | T2 (a) despliegue | `git show HEAD:<PUB> \| md5sum` frente a `md5 <MOTOR>` y `grep -o` (`50_r_t2.sh`) | `iguales_md5=si`, `0`, `11` | igual | ninguna | ninguna | no aplica | no aplica |
| R-12 | T2 (b) verificador y prueba | verificador sin argumentos (`50_r_verificar.sh`); 🔒3 | `todo cuadra`; `2` `(= esperado)` | igual | ninguna | ninguna | no aplica | no aplica |
| R-13 | commit T2 solo `<PUB>` | `git diff --name-only 17919f9 HEAD` (`50_r_alcance.sh`) | seis rutas | seis rutas | ninguna | ninguna | no aplica | no aplica |
| R-14 | 🔒1 | `50_r_inv_1.sh` | `a2455d4 / 5 / a2455d4 / 0` | igual | ninguna | ninguna | no aplica | no aplica |
| R-15 | 🔒2 | `50_r_inv_1.sh` | `0 / 0` | `0 / 0` | ninguna | ninguna | no aplica | no aplica |
| R-16 | 🔒3 | `50_r_inv_1.sh` | `2 / 0` | `2 / 0` | ninguna | ninguna | no aplica | no aplica |
| R-17 | 🔒4 | `50_r_inv_1.sh` | `73` | `73` | ninguna | ninguna | no aplica | no aplica |
| R-18 | 🔒5 | `50_r_inv_2.sh` | igual a H2 | igual a H2 | ninguna | ninguna | no aplica | no aplica |
| R-19 | 🔒6 | `50_r_inv_3.sh` | `0 / 0 / 0 / 0` | `0 / 0 / 0 / 0` | ninguna | ninguna | no aplica | no aplica |
| R-20 | 🔒7 | `50_r_inv_3.sh` | `anexos_iguales=0` | `anexos_iguales=0` | ninguna | ninguna | no aplica | no aplica |
| R-21 | 🔒8 | `50_r_inv_3.sh`; calibración con `50_r_plantado.sh` | `0 / 0 / 0`; plantado `1 / 1` | `0 / 0 / 0`; `1 / 1` | ninguna | ninguna | no aplica | no aplica |
| R-22 | alcance global | `50_r_alcance.sh` y `50_r_scripts_citados.sh` | seis rutas, `status_fuera=0`, `encargo_md5`, `faltantes=0` | igual; `citados=46` | ninguna | ninguna | no aplica | no aplica |
| R-23 | regresión completa | `50_r_verificar.sh` | `codigo=0 / 0 / todo cuadra` | igual | ninguna | ninguna | no aplica | no aplica |
| R-24 | privacidad por tarea | 🔒8 en `50_r_inv_3.sh` | `0 / 0 / 0` | `0 / 0 / 0` | ninguna | ninguna | no aplica | no aplica |

**Control positivo de la propia auditoría:** gancho `pre-push` en seco, punta `0` y calibración con `.parquet` plantado `1` (dispara); caso malo de `<PRUEBA>` de T1 (f), `codigo=1` y `=== ALERTAS FALLA (2 de 21) ...` (dispara); testigos `12` y `1` de `17919f9:docs/index.html` (el motor de antes, dispara frente a `0` y `11`); 🔒8 sobre el caso plantado `1 / 1` y vaciado a `lineas=1`; los casos plantados del anexo de auditoría del encargo se citan como dato de la sesión redactora (no se vuelven a correr).

**Veredicto:** APROBADO. Hallazgos B/R/A = 0/0/0, declarados con el control positivo de arriba. Sin ciclo de reparación.

Estado: completada

Subagentes: 0

Bugs: ninguno

Decisiones autónomas: los dos comandos del gancho de §0.3 punto 7 se corrieron dentro de `50_r_prepush.sh` y `50_r_prepush_calibracion.sh` (la forma exacta, sin cambio) para medirlos con `medir.R`; alternativa descartada: correrlos sueltos con su `esperado:` en una edición aparte; reversible (solo lectura).

Errores propios: ninguno

Defectos del encargo: ninguno

Fricciones de entorno: ninguna

Intervenciones humanas: ninguna

Dudas: ninguna

dato: fin 2026-12-18T15:21:21-03:00
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_l_arbol.sh`
esperado: status_fuera=0
obtenido: status_fuera=0

## Cierre

1. Resumen de la sesión

Se instalaron por copia los cuatro anexos (`<REGLAS>`, `<PRUEBA>`, `<TPL>`, `<DEC>`), con md5 iguales a sus anexos; el paso 35 regeneró `<MOTOR>` (código 0, `alertas Costa Central: 11 2 6 14 10 15`); el testigo de la forma vieja pasó de `12` a `0` y el de la nueva de `1` a `11`; el verificador dio `(= esperado)` y `todo cuadra`; `<PRUEBA>` dio `=== ALERTAS OK (21 comprobaciones) ===` sobre el motor nuevo y rechazó el publicado de partida (`FALLA (2 de 21)`). T2 desplegó `<MOTOR>` en `<PUB>` (`cmp` iguales) y las dos mediciones se repitieron sobre `<PUB>`. FASE R: APROBADO, 8/8 invariantes. Sin push. Sondeo del protocolo: las reglas que costaron más de una llamada (una `medir.R` por tanda, la relectura del log tras cada `medir.R` o commit, el `esperado:` de cada commit en una edición aparte, el pre-registro de FASE -1 en `<TRABAJO>`) evitaron un riesgo real (escrituras intercaladas en el log, ediciones sobre un archivo cambiado, pre-registro de lo que `medir.R` no corre); ninguna fila `protocolo`. La hora de cada sección en su propia llamada no se vuelve a registrar (§0.1).

2. Inventario de commits (de `git log 2e27998..HEAD --oneline`)

- FASE 0: `17919f9` docs(encargo): porcentaje_sin_espacio
- FASE T1: `f802fc4` fix(alertas): porcentajes sin espacio antes del signo
- FASE T2: `547e990` deploy(docs): porcentajes sin espacio antes del signo
- FASE L: `docs(log): porcentaje_sin_espacio` (su hash va al reporte)

3. Tabla de auditoría (FASE R) y veredicto

La tabla está en la sección de FASE R (R-01 a R-24, todas con severidad `ninguna`). Veredicto: APROBADO; hallazgos B/R/A = 0/0/0.

4. Verificación de invariantes

- 🔒1 Sin push ni fetch: PASA (`a2455d4 / 5 / a2455d4 / 0`, iguales a H0 y H12)
- 🔒2 Solo cambian los archivos de `<CAMBIAN>`: PASA (`0 / 0`)
- 🔒3 El payload de siempre no cambia: PASA (`2` `(= esperado)` en `50_t2_verificar.txt` / `0` rutas del generador, verificador, ayudas, configuración e insumos)
- 🔒4 Datos versionados: PASA (`73`, igual a H8)
- 🔒5 Instrumentos del kit: PASA (md5 y blobs iguales a H2; `kit_modificados_total=0`; `kit_head=e1551c7`, igual a H2)
- 🔒6 Sin atribución, una línea, sin cuatro dígitos: PASA (`0 / 0 / 0 / 0`)
- 🔒7 Anexos depositados sin cambios: PASA (`anexos_iguales=0`)
- 🔒8 Expediente sin rutas absolutas, RUT ni identidad: PASA (`0 / 0 / 0`; calibración con caso plantado `1 / 1`)

5. Decisiones del usuario registradas

Ninguna.

6. Estado de cifras y datos críticos

- md5 en `HEAD` de `<INST>` (de `50_r_t1.sh`, en el commit de T1, sin cambios después): `<REGLAS>` `b36416e007d3062b830cb55a6f79c448`, `<PRUEBA>` `19c1c699ffa12bd1af30c7f10eddc740`, `<TPL>` `34123dbc305575460b27eaa9f4362b94`, `<DEC>` `f2b2c4034e04355f16f26f27d2dad7e9`.
- md5 de `<PUB>` en `HEAD`: `c2a9225cdc554ef7df87ba0f98e0843c`, igual al de `<MOTOR>` (`iguales_md5=si`, `50_r_t2.sh`).
- Testigo: antes `pct_espacio=12`, `pct_pegado=1` (H14); después `0` y `11` en `<MOTOR>` (T1 (c)) y en `<PUB>` (T2 (a)).
- Verificador: T1 (d) `1` línea `(= esperado)`; T2 (b) `2` líneas `(= esperado)` y `1` `el mismo archivo`; `verificar_motor: todo cuadra` en los dos.
- Paso 35: `alertas Costa Central: 11 2 6 14 10 15`.
- `<PRUEBA>`: T1 (e) `codigo=0 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS OK (21 comprobaciones) ===`; T1 (f) `codigo=1 / ... / === ALERTAS FALLA (2 de 21): Motor: resumen de Costa Central en Todos, byte a byte ===`; T2 (b) igual a T1 (e).

7. Dudas y pendientes consolidados

- duda: el kit avanzó de `40840ec` (previsto en §1) a `e1551c7` antes del lanzamiento, sin cambiar `medir.R`, `sonda_entorno.R`, `98_indexar_encargos.R`, `plantillas/10_locale.R` ni el gancho: ¿se registra ese avance en la sesión redactora? (sí o no)
- pendiente: compuerta visual del titular: abrir `docs/index.html` en el navegador y revisar el resumen de «Avances y alertas» en Costa Central y en el país y el texto de ayuda de las barras del panorama, con los porcentajes sin espacio antes del signo.
- pendiente: push de `main` por el titular, después de la compuerta visual (sin push en este encargo).
- pendiente: `ESTADO.md`, el backlog y el escáner, en el `/cierre`.
- pendiente: la misma regla de porcentajes en los otros productos (`slep_categoria_desempeno`, `slep_simce_adecuado`, la ficha de establecimiento), cada uno con su encargo (§11).

8. Registro de errores

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| DE-01 | encargo | premisa_refutada | FASE 0 | §1 Kit: `HEAD` `40840ec` (dato) | H2 midió `kit_head=e1551c7`, con md5 y blobs iguales | `kit_head` del momento del lanzamiento | ninguno | no_detectable | otro | otra sesión del titular trabajó en el kit después de la medición de la sesión redactora | ninguna |

9. Notas para el revisor

El triplete de `50_l_arbol.sh` (FASE L paso 1) quedó al final de la sección de FASE R, antes de `## Cierre`. Los tripletes de FASE L pasos 5 y 7 (validación de la ficha) quedan después de este cierre, por `medir.R`. Los dos comandos del gancho de §0.3 punto 7 se corrieron con su forma exacta dentro de `50_r_prepush.sh` y `50_r_prepush_calibracion.sh`. `<PRUEBA>` no se volvió a correr en FASE R (§6 paso 9).

10. Estado de cierre

Commiteado: `docs(encargo)`, T1 y T2 en `main`; `docs(log)` con el log, `<TRABAJO>`, los anexos depositados y el índice si cambia (su hash va al reporte). No publicado: todo (sin push; `main` queda por delante de `origin/main`). Queda al titular: la compuerta visual y el push.

11. Calidad del encargo

Ver las filas de origen `encargo` del punto 8 (DE-01).

12. Fricciones de entorno

Ninguna fila de origen `entorno` en el punto 8.

13. Intervenciones y tiempos

- intervencion: sesión en modo automático de permisos, sin el titular presente (conteo de diálogos no observable)
- inicio (ficha): 2026-12-18T15:09:02-03:00; fin (ficha): 2026-12-18T15:22:10-03:00; duración 13 min.
- Suma de las duraciones de las fases: FASE -1 81 s, FASE 0 228 s, FASE T1 183 s, FASE T2 77 s, FASE R 150 s; total 719 s (12 min).
- Compactaciones de contexto: ninguna.
- dato: privacidad sobre el expediente (`50_r_privacidad.sh` a `<TRABAJO>/50_l_privacidad.txt`): `0`, `0` y `0`; ningún reemplazo de §0.3 punto 10 (escrito después: FASE L)
- dato: `grep -c 'RBD [0-9]'` sobre el log `0` y sobre `<TRABAJO>/50_t1_paso35.txt` `0` (escrito después: FASE L)
- dato: `ls -ln` y `wc -l` del log: 48632 bytes, 582 líneas (antes de estas líneas `dato:`) (escrito después: FASE L)
- dato: `head -1` = `---`; termina en salto de línea; `grep -c '^### FASE'` = 5; `^esperado:` 66 + `^- faltante: esperado de` 0 = `^obtenido:` 66; `^## J` = 1, relleno (escrito después: FASE L)
- dato: `medir.R --revisar` sobre el log: `esperado: 66 \| medidos: 47 \| sin_medir: 19 \| escrito_despues: 7 \| obtenido: 66` (código 1); los 19 sin medir son las 16 de FASE -1 copiadas del pre-registro y los 3 commits, excepciones declaradas (§0.1); ninguna fila `ejecucion` (escrito después: FASE L)
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_l_indexador.sh`
esperado: indexador=0
obtenido: indexador=0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_l_validar.sh`
esperado: 0
obtenido: 0
medir: `bash 50_documentacion/encargos/202612/20261218_porcentaje_sin_espacio/anexos/trabajo/50_l_validar_paso7.sh`
esperado: 0
obtenido: 0
