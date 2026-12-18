---
expediente: 50_documentacion/encargos/202612/20261218_avances_y_alertas
repo: slep_idps
protocolo: "v1.16"
encargo_md5: "c005bd7dc334328229ca584bbf11c66e"
origen: ninguno
inicio: 2026-12-18T12:40:37-03:00
fin: 2026-12-18T12:55:27-03:00
hash_inicial: "8c7ba23"
hash_final: "1732995"
auditoria_redaccion: {nivel: 3, puntaje: 7, rondas: 2, bloquea: 1, corregir: 21, menor: 39, menor_abiertos: 6, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 2, reparados: 0}
invariantes: {pasa: 8, total: 8}
errores_por_origen: {ejecucion: 2, encargo: 1, protocolo: 2, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 1
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-INS, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: no_medible, duracion_min: 15, espera_humana_min: no_medible, duracion_activa_min: 14, desvio_estimacion: no_medible}
push: "no"
---

# Log · Pestaña «Avances y alertas» del motor IDPS

- **Meta:** que el motor tenga la pestaña Avances y alertas con las reglas y los textos calculados en R y probados, el bloque en su propio marcador sin cambiar el payload de siempre y la decisión en el repositorio; sin push.
- **Fecha:** 2026-12-18
- **Repo y rama:** slep_idps, main
- **EXPEDIENTE:** 50_documentacion/encargos/202612/20261218_avances_y_alertas · **ORIGEN:** ninguno
- **EJECUCIÓN:** celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
- **Orquestación real:** modelo claude-opus-5-5 (F0); esfuerzo high, el declarado en EJECUCIÓN, no medible en la sesión porque el titular lanza con herdr (D-16); orquestación secuencial; subagentes usados: 0, por contrato.
- **ESTIMACIÓN:** sin base (n < 5)
- **AUDITORÍA DE REDACCIÓN:** nivel 3, puntaje 7, criterios C1, C3, C4 y C8
- **Grafo:** T1 independiente; T2 requiere T1.
- **Plan de concurrencia:** sin subagentes (0, por contrato).
- **ENTORNO:** Claude Code en la estación Windows del titular, lanzado con herdr con el directorio en <REPO>; shell Git Bash; modo de permisos auto; red solo git ls-remote; sin instalaciones; R 4.5.2 en el PATH; node con puppeteer-core leído de la carpeta de otro repositorio y Chrome sin cabeza.
- **Topes de esfuerzo:** 3 intentos por bug; 2 ciclos de reparación en FASE R; 1 reintento por comando que falla por causa transitoria.

## J. Juicio

- Meta y resultado: pestaña Avances y alertas con reglas y textos en R probados, el bloque en su propio marcador sin cambiar el payload y la decisión en el repositorio, sin push → cumplida.
- Estado por tarea: T1 completada (5e37ee2) · T2 completada (1732995).
- Commits: 2 en 8c7ba23..1732995 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/2; reparados 0; abiertos 2 (A-01, A-02).
- Auditoría de redacción: nivel 3 (puntaje 7); rondas 2; BLOQUEA/CORREGIR/MENOR = 1/21/39; MENOR abiertos 6.
- Invariantes: 8/8 PASA; FALLA: ninguno.
- Cifras críticas: intactas (evidencia: verificador `(= esperado)` en los dos motores, md5 de las cinco instalaciones iguales a sus anexos, `<PUB>` igual a `<MOTOR>` con md5 `8bf5b27e2d793b166daed646c1c052f0`, Costa Central 11 2 6 14 10 15 en el paso 35 y en `<PRUEBA>`).
- Decisiones autónomas de mayor riesgo: (1) esperado de H0 en el orden de §4, sin abrir el anexo `50_f0_repo.sh` (alternativa descartada: abrirlo); (2) los chequeos de alcance de FASE R y FASE L imprimen `status_fuera=<n>` en lugar de la lista vacía (alternativa descartada: una salida vacía). Ambas reversibles y sin efecto en lo medido.
- Desviaciones respecto del encargo: ninguna en los criterios; de forma, EP-01 (una lectura fuera de INSUMOS) y EP-02 (una edición del log en la tanda de un `medir.R`).
- Calidad del encargo: 1 defectos (premisa_refutada); escapo_a: no_detectable.
- Dudas abiertas: 0.
- Errores propios: 2 registrados (4.1); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: (1) la compuerta visual de la pestaña en el navegador y el equipo del titular, que `<PASO>` no reemplaza: la lectura del resumen en Costa Central, en una comuna y en el país; las tarjetas y el filtro; la leyenda y el bloque fijo al bajar; el recuadro de una marca; el enlace a la ficha y Atrás; el panel «Cómo usar esta lista»; y la descarga en Excel; (2) que `<PASO>` midió en Chrome sin cabeza a 1280 × 900 y a 390 px, no en Safari de iPhone ni en otro navegador; (3) que los textos de los demás territorios los revisó `<PRUEBA>` por reglas de redacción, no por lectura; y (4) la igualdad de la tinta de la leyenda, que en la estación es dato (D-S36-5): `a4_tinta_igual=1` con huecos 15 y 16.
- No publicado / queda al usuario: push retenido (la punta va por delante de `origin/main`); la compuerta visual.
- Ejecución: celda C-INS; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:15 (ficha; activa 14); compactaciones de contexto 0.

## Registro por fase

### FASE -1: permisos ejercidos

Copiada de `<TRABAJO>/50_preregistro.txt` con sus `obtenido:`. **Excepción declarada:** la llamada del testigo, la de las rutas y el testigo de permisos se escribieron después de correr (`escrito después: arranque`), como manda §0.1; el resto de los `esperado:` se escribió en el pre-registro en una edición anterior y distinta de la llamada que lo mide.

lecturas previas: ninguna

Arranque (escrito después: arranque):
- llamada del testigo, envoltorio bash -c: bash -c 'B="$(basename "$(pwd -P)")"; if [ "$(cygpath -m "$(pwd -P)")" = "$(git rev-parse --show-toplevel)" ] && [ "$B" = slep_idps ]; then mkdir -p 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo && echo "$B"; else echo "detenido:$B"; fi'
esperado: slep_idps
obtenido: slep_idps
- llamada de las rutas: bash -c 'cygpath -m "$(pwd -P)"'
esperado: una ruta impresa a la terminal
obtenido: ruta impresa a la terminal (no se transcribe)
- testigo de permisos: <TRABAJO>/50_testigo.txt escrito con «testigo», leído y editado a «testigo editado»
esperado: escrito, leído y editado sin diálogo pendiente
obtenido: escrito, leído y editado sin diálogo pendiente

dato: inicio 2026-12-18T12:37:53-03:00

- Paso 1. Anexos: bash <TRABAJO>/50_fm1_anexos.sh > <TRABAJO>/50_fm1_anexos.txt (criterio)
esperado: las 9 líneas de §4bis, con sus md5 (d61ecdede7a7ab5109ce6ba82c9b62d4 50_0_entorno_esperado.txt / 0f6afacee35b06d1ef19f8529c82ddc3 50_10_alertas.R / 1d6574d84b322d2dc06da8de6ddbdfe2 50_35_generar_motor_html.R / 5aae2d10e357fb68d44026d8ab41eb25 50_35_motor_template.html / 222da17b5da987b21d3cacebe46a25e7 50_avisos.awk / f66b849830e021704d42064b136732b5 50_decision_avances_y_alertas.md / 088ea3580a753fb87dee2735816cf83d 50_f0_repo.sh / d67011f8548ef9c00f0dfdb86bc4d828 50_paso_alertas.js / 6c6d69f885cd9d5703a228577cecbf2a 50_test_alertas.R), ninguna otra línea
obtenido: 9 líneas, las 9 de §4bis con sus md5 iguales, ninguna otra línea (leído de <TRABAJO>/50_fm1_anexos.txt)

- F0. Modelo (dato): el modelo que la sesión declara para sí
esperado: claude-opus-5-5
obtenido: claude-opus-5-5 (declarado por la sesión; Opus 5.5)

- F1. Shell: bash -c 'uname -s | grep -c MINGW' (criterio)
esperado: 1
obtenido: 1

- F2. R en una línea y su versión: bash -c 'Rscript --no-init-file -e "cat(1 + 1, R.version[[\"minor\"]])" 2>/dev/null | tail -1' (criterio)
esperado: 2 5.2
obtenido: 2 5.2

- F3. medir.R en la estación (dato, las tres): Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/medir.R" --log=<TRABAJO>/50_fm1_medir_log.md --esperado='a-b' --comando='bash <TRABAJO>/50_fm1_medir.sh'; tail -3 del log de prueba; medir.R --revisar=<TRABAJO>/50_fm1_medir_log.md
esperado: rc 0 y coincide: si a la terminal; las tres últimas líneas del log de prueba medir:, esperado: a-b y obtenido: a-b; revisar esperado: 1 | medidos: 1 | sin_medir: 0 | escrito_despues: 0 | obtenido: 1
obtenido: rc 0 y coincide: si a la terminal; las tres últimas líneas del log de prueba (en bloque de código, con un espacio inicial):

```text
 medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_fm1_medir.sh`
 esperado: a-b
 obtenido: a-b
```

revisar: esperado: 1 \| medidos: 1 \| sin_medir: 0 \| escrito_despues: 0 \| obtenido: 1

- F4. Rscript con renv, la guarda y los paquetes: bash <TRABAJO>/50_fm1_rscript.sh (dato: H3 decide)
esperado: fm1_paquetes=14
obtenido: fm1_paquetes=14

- F5. Copia de instalación en seco: bash -c 'cp -- <EXP>/anexos/50_0_entorno_esperado.txt <TRABAJO>/50_fm1_cp.txt && md5sum <TRABAJO>/50_fm1_cp.txt | cut -d" " -f1' (criterio)
esperado: d61ecdede7a7ab5109ce6ba82c9b62d4
obtenido: d61ecdede7a7ab5109ce6ba82c9b62d4

- F6 (calibración). Gancho en seco, forma de calibración de §0.3 punto 7 con la salida a <TRABAJO>/50_fm1_prepush_calibracion.txt (dato)
esperado: 1
obtenido: 1

- F6 (punta). Gancho en seco, forma de la punta de §0.3 punto 7 con la salida a <TRABAJO>/50_fm1_prepush.txt (dato)
esperado: 0
obtenido: 0

- F7. Indexador en seco, sobre este encargo: bash <TRABAJO>/50_fm1_indexador.sh (dato)
esperado: 0
obtenido: 0

- F8. Red de git: bash -c 'set -o pipefail; GIT_TERMINAL_PROMPT=0 git ls-remote origin refs/heads/main | cut -c1-7; echo $?' (dato)
esperado: a2455d4 / 0
obtenido: a2455d4 / 0

- F9. Entorno: bash <TRABAJO>/50_fm1_entorno.sh (el comando de H4, salidas a <TRABAJO>/50_fm1_entorno.txt y _err.txt, lectura con tr '|' ',') (criterio en las claves de la regla 3)
esperado: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: (se registra) / comparadas: 10 , difieren: 0
obtenido: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / comparadas: 10 , difieren: 0

- F10. Los dos sed -i en seco: bash <TRABAJO>/50_fm1_sed.sh (criterio)
esperado: 0 / 1
obtenido: 0 / 1

- F11 (a). Node: bash <TRABAJO>/50_fm1_node.sh (criterio en node_ok; node_version dato)
esperado: node_ok=1 / node_version=(se registra)
obtenido: node_ok=1 / node_version=26.13.0

- F11 (b). Calibración de <PASO> sobre el motor publicado: medir.R --log=<TRABAJO>/50_fm1_medir_log.md --timeout=590 --comando='bash <TRABAJO>/50_fm1_paso.sh' (criterio, salvo navegador)
esperado: codigo_node=0 / navegador=(se registra) / pestana_existe=0 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0
obtenido: codigo_node=0 / navegador=chrome / pestana_existe=0 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0 (medir.R: rc 0, coincide: no solo por navegador=(se registra); las claves de criterio iguales)

dato: fin 2026-12-18T12:40:27-03:00

**Estado:** completada (todas las formas (criterio) en lo esperado; ninguna detención).
**Fricciones de entorno:** ninguna.
**Dudas:** ninguna.

### FASE 0: log, punto de retorno e hipótesis

dato: inicio 2026-12-18T12:40:37-03:00
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h0.sh`
esperado: rama=main / head=a2455d4 / origin_main=a2455d4 / head_es_descendiente=0 / adelante=0 / stash=0 / origin_reflog=(se registra)
obtenido: rama=main / head=a2455d4 / origin_main=a2455d4 / head_es_descendiente=0 / origin_reflog=5 / adelante=0 / stash=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h1.sh`
esperado: en_expediente=10 / fuera=0
obtenido: en_expediente=10 / fuera=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h2.sh`
esperado: medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=40840ec
obtenido: medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=40840ec
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h10.sh`
esperado: maquina: estacion_windows / sesion_abierta: true
obtenido: maquina: estacion_windows / sesion_abierta: true

Paso 2: H0 (criterio en las seis claves, todas iguales; `origin_reflog=5`, el previsto, base del 🔒1; el orden de impresión de `50_f0_repo.sh` pone `origin_reflog` después de `head_es_descendiente`, por eso `medir.R` dio `coincide: no`), H1, H2 (todo igual a lo previsto en §1) y H10 en lo esperado.

Paso 3: dato: encargo_md5 c005bd7dc334328229ca584bbf11c66e (`md5sum <EXP>/50_encargo.md | cut -d' ' -f1`), a la ficha; `auditoria_redaccion` desde el anexo de auditoría: nivel 3, puntaje 7, rondas 2, BLOQUEA 1 + 0 = 1, CORREGIR 16 + 5 = 21, MENOR 35 + 4 = 39, MENOR abiertos 6, completa «si».

Paso 4: commit `docs(encargo)`.
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_preparar.sh`
esperado: add=0 / 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_encargo.md
obtenido: add=0 / 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_encargo.md

- commit: git commit -m "docs(encargo): avances_y_alertas" -- <EXP>/50_encargo.md 2>/dev/null
esperado: [main <hash>] docs(encargo): avances_y_alertas
obtenido: [main 8c7ba23] docs(encargo): avances_y_alertas (escrito después: FASE 0)
dato: hash_inicial 8c7ba23 (`git rev-parse --short HEAD`), a la ficha

Paso 5: hipótesis.
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h3.sh`
esperado: r_una_linea=2 / r_version=(se registra) / paquetes_ok=1
obtenido: r_una_linea=2 / r_version=R version 4.5.2 (2025-10-31 ucrt) / paquetes_ok=1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h4.sh`
esperado: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: (se registra) / comparadas: 10 , difieren: 0
obtenido: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / comparadas: 10 , difieren: 0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h5.sh`
esperado: 30_procesamiento/35_motor_template.html 81fb4b42d276b440e9ad3f3410a0da10 81fb4b42d276b440e9ad3f3410a0da10 / 30_procesamiento/35_generar_motor_html.R d5945b11f47555b641d31783df7e83bb d5945b11f47555b641d31783df7e83bb / 40_salidas/motor_idps.html 9287ca3fae1be021ed774b018e3f3fe5 9287ca3fae1be021ed774b018e3f3fe5 / docs/index.html 9287ca3fae1be021ed774b018e3f3fe5 9287ca3fae1be021ed774b018e3f3fe5 / tests/verificar_motor.R d7123555cf0c996f8f6de1ce0b885dff d7123555cf0c996f8f6de1ce0b885dff / tests/verificar_motor_helpers.R b55bb2e30e0397735953c8e80714655c b55bb2e30e0397735953c8e80714655c / 10_utils/10_alertas.R existe=1 / tests/test_alertas.R existe=1 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md existe=1 / decisiones_dir=0
obtenido: 30_procesamiento/35_motor_template.html 81fb4b42d276b440e9ad3f3410a0da10 81fb4b42d276b440e9ad3f3410a0da10 / 30_procesamiento/35_generar_motor_html.R d5945b11f47555b641d31783df7e83bb d5945b11f47555b641d31783df7e83bb / 40_salidas/motor_idps.html 9287ca3fae1be021ed774b018e3f3fe5 9287ca3fae1be021ed774b018e3f3fe5 / docs/index.html 9287ca3fae1be021ed774b018e3f3fe5 9287ca3fae1be021ed774b018e3f3fe5 / tests/verificar_motor.R d7123555cf0c996f8f6de1ce0b885dff d7123555cf0c996f8f6de1ce0b885dff / tests/verificar_motor_helpers.R b55bb2e30e0397735953c8e80714655c b55bb2e30e0397735953c8e80714655c / 10_utils/10_alertas.R existe=1 / tests/test_alertas.R existe=1 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md existe=1 / decisiones_dir=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h6.sh`
esperado: babel indice=0 blob_arbol=8830ea360e6bc7ec272015f86b113cda88f2765d blob_head=8830ea360e6bc7ec272015f86b113cda88f2765d cr=0 / d3 indice=0 blob_arbol=33bb880268a5403d6aa21a12389470cebd66e512 blob_head=33bb880268a5403d6aa21a12389470cebd66e512 cr=0 / pako indice=0 blob_arbol=2535eafcc30cfc6bf138e8861723cdb8fd491a80 blob_head=2535eafcc30cfc6bf138e8861723cdb8fd491a80 cr=0 / react-dom indice=0 blob_arbol=fb4e099c05623afac0779278631c0712676e2b65 blob_head=fb4e099c05623afac0779278631c0712676e2b65 cr=0 / react indice=0 blob_arbol=9f467cace439d574903ae9d7aa6ef1068552c2f6 blob_head=9f467cace439d574903ae9d7aa6ef1068552c2f6 cr=0
obtenido: babel indice=0 blob_arbol=8830ea360e6bc7ec272015f86b113cda88f2765d blob_head=8830ea360e6bc7ec272015f86b113cda88f2765d cr=0 / d3 indice=0 blob_arbol=33bb880268a5403d6aa21a12389470cebd66e512 blob_head=33bb880268a5403d6aa21a12389470cebd66e512 cr=0 / pako indice=0 blob_arbol=2535eafcc30cfc6bf138e8861723cdb8fd491a80 blob_head=2535eafcc30cfc6bf138e8861723cdb8fd491a80 cr=0 / react-dom indice=0 blob_arbol=fb4e099c05623afac0779278631c0712676e2b65 blob_head=fb4e099c05623afac0779278631c0712676e2b65 cr=0 / react indice=0 blob_arbol=9f467cace439d574903ae9d7aa6ef1068552c2f6 blob_head=9f467cace439d574903ae9d7aa6ef1068552c2f6 cr=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h7.sh`
esperado: autocrlf=false
obtenido: autocrlf=false
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h8.sh`
esperado: datos_versionados=73
obtenido: datos_versionados=73
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h9.sh`
esperado: indexador=0 / gancho=0
obtenido: indexador=0 / gancho=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h12.sh`
esperado: a2455d4 / 0
obtenido: a2455d4 / 0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_f0_h13.sh`
esperado: codigo=0 / 0 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / verificar_motor: todo cuadra

dato: fin 2026-12-18T12:44:13-03:00

**Estado:** completada (H0, H1, H10, el commit `docs(encargo)` y las hipótesis de criterio H3, H4, H5, H6, H9 y H13 en lo esperado; H7 `autocrlf=false`, H8 `datos_versionados=73`, H12 `a2455d4` y `0`, H2 igual a lo previsto en §1).
**Commits:** `8c7ba23` docs(encargo): avances_y_alertas (hash_inicial).
**Cambios sustantivos:** ninguno (solo el log, el encargo commiteado y `<TRABAJO>`).
**Verificación:** las líneas `medir:` / `esperado:` / `obtenido:` de arriba. `coincide: no` de `medir.R` en H0 (orden de `origin_reflog` en la salida de `50_f0_repo.sh`), H3 (`r_version` dato) y H4 (`var.CLAUDE_CODE_SUBAGENT_MODEL` dato): en los tres, las claves de criterio son iguales a lo esperado.
**Alcance:** solo `<EXP>/50_encargo.md` (commit), `<EXP>/50_log.md` y `<TRABAJO>`.
**Regresión:** H13, verificador sobre `<PUB>`: `codigo=0`, `0` y `verificar_motor: todo cuadra` (línea base).
**Subagentes:** 0.
**Bugs:** ninguno.
**Decisiones autónomas:** el `esperado:` de H0 se escribió en el orden de §4 FASE 0 paso 2 con `origin_reflog` al final, porque el anexo `50_f0_repo.sh` no se abre (§0 INSUMOS); alternativa descartada: abrirlo para conocer su orden. Reversible (solo el orden del texto).
**Errores propios:** EP-01: antes de escribir H0, un `grep -n 'origin_reflog'` sobre el `50_encargo.md` de la plantilla de forma (ruta nombrada en §0 como fuente, no listada en INSUMOS) para conocer el orden de `50_f0_repo.sh`; no decidió nada.
**Defectos del encargo:** ninguno.
**Fricciones de entorno:** ninguna.
**Intervenciones humanas:** ninguna.
**Dudas:** ninguna.

### FASE T1: Instalación, motor, prueba de alertas y conducta en Chrome sin cabeza

dato: inicio 2026-12-18T12:44:53-03:00
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_instalar.sh`
esperado: 10_utils/10_alertas.R 0f6afacee35b06d1ef19f8529c82ddc3 / tests/test_alertas.R 6c6d69f885cd9d5703a228577cecbf2a / 30_procesamiento/35_generar_motor_html.R 1d6574d84b322d2dc06da8de6ddbdfe2 / 30_procesamiento/35_motor_template.html 5aae2d10e357fb68d44026d8ab41eb25 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md f66b849830e021704d42064b136732b5 / 19 2 30_procesamiento/35_generar_motor_html.R / 313 2 30_procesamiento/35_motor_template.html
obtenido: 10_utils/10_alertas.R 0f6afacee35b06d1ef19f8529c82ddc3 / tests/test_alertas.R 6c6d69f885cd9d5703a228577cecbf2a / 30_procesamiento/35_generar_motor_html.R 1d6574d84b322d2dc06da8de6ddbdfe2 / 30_procesamiento/35_motor_template.html 5aae2d10e357fb68d44026d8ab41eb25 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md f66b849830e021704d42064b136732b5 / 19 2 30_procesamiento/35_generar_motor_html.R / 313 2 30_procesamiento/35_motor_template.html
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso35.sh`
esperado: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=(se registra) / 0 / 32 / alertas Costa Central: 11 2 6 14 10 15
obtenido: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=1 / 0 / 32 / alertas Costa Central: 11 2 6 14 10 15
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_testigo.sh`
esperado: motor_alertas=1 / publicado_alertas=0
obtenido: motor_alertas=1 / publicado_alertas=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_verificar.sh`
esperado: codigo=0 / 0 / 1 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / 1 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_prueba.sh`
esperado: codigo=0 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS OK (21 comprobaciones) ===
obtenido: codigo=0 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS OK (21 comprobaciones) ===
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso.sh`
esperado: codigo_node=0
obtenido: codigo_node=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso_a.sh`
esperado: pestana_existe=1 / a0_pestana=1 / a0_clave=1 / a0_resumen_igual=1 / a0_parrafos=4 / a0_marcas_max=2 / a0_tarjetas=11,2,6,14,10,15 / a0_tarjetas_recuento=1 / a0_p4=1 / a0_filas=50 / a1_basica_resumen_igual=1 / a1_basica_tarjetas=9,2,4,13,10,11 / a1_basica_tarjetas_recuento=1 / a1_basica_p4=1 / a1_media_resumen_igual=1
obtenido: pestana_existe=1 / a0_pestana=1 / a0_clave=1 / a0_resumen_igual=1 / a0_parrafos=4 / a0_marcas_max=2 / a0_tarjetas=11,2,6,14,10,15 / a0_tarjetas_recuento=1 / a0_p4=1 / a0_filas=50 / a1_basica_resumen_igual=1 / a1_basica_tarjetas=9,2,4,13,10,11 / a1_basica_tarjetas_recuento=1 / a1_basica_p4=1 / a1_media_resumen_igual=1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso_b.sh`
esperado: a1_media_tarjetas=2,0,2,1,0,4 / a1_media_tarjetas_recuento=1 / a1_media_p4=1 / a2_filas_critica=14 / a2_solo_critica=1 / a2_boton_quitar=1 / a2_sin_filtro_filas=50 / a3_boton=1 / a3_filas=58 / a4_fuera_de_padre=0 / a4_marcas=8 / a4_marcas_30=8 / a4_columnas_alineadas=1 / a4_centros_por_fila=1 / a4_captura_estable=1
obtenido: a1_media_tarjetas=2,0,2,1,0,4 / a1_media_tarjetas_recuento=1 / a1_media_p4=1 / a2_filas_critica=14 / a2_solo_critica=1 / a2_boton_quitar=1 / a2_sin_filtro_filas=50 / a3_boton=1 / a3_filas=58 / a4_fuera_de_padre=0 / a4_marcas=8 / a4_marcas_30=8 / a4_columnas_alineadas=1 / a4_centros_por_fila=1 / a4_captura_estable=1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso_c.sh`
esperado: a5_bajo_barra=1 / a5_filas_entre=0 / a6_recuadro=1 / a7_fila_con_4b=1 / a7_ficha_mismo_ee=1 / a7_ficha_grado_fila=1 / a7_entrada_nueva=1 / a7_ficha_arriba=1 / a7_atras_alertas=1 / a8_comuna_elegido=1 / a8_comuna_resumen_igual=1 / a8_comuna_tarjetas_recuento=1 / a8_comuna_p4=1 / a8_region_elegido=1 / a8_region_resumen_igual=1
obtenido: a5_bajo_barra=1 / a5_filas_entre=0 / a6_recuadro=1 / a7_fila_con_4b=1 / a7_ficha_mismo_ee=1 / a7_ficha_grado_fila=1 / a7_entrada_nueva=1 / a7_ficha_arriba=1 / a7_atras_alertas=1 / a8_comuna_elegido=1 / a8_comuna_resumen_igual=1 / a8_comuna_tarjetas_recuento=1 / a8_comuna_p4=1 / a8_region_elegido=1 / a8_region_resumen_igual=1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_paso_d.sh`
esperado: a8_region_tarjetas_recuento=1 / a8_region_p4=1 / a8_nacional_elegido=1 / a8_nacional_resumen_igual=1 / a8_nacional_tarjetas_recuento=1 / a8_nacional_p4=1 / a8_panorama_mismo_territorio=1 / a9_nombre=1 / a9_bom=1 / a9_separadores_cabecera=13 / a9_filas=1 / m_desborde=0 / m_bloque_fijo=0 / m_fuera_de_padre=0 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0
obtenido: a8_region_tarjetas_recuento=1 / a8_region_p4=1 / a8_nacional_elegido=1 / a8_nacional_resumen_igual=1 / a8_nacional_tarjetas_recuento=1 / a8_nacional_p4=1 / a8_panorama_mismo_territorio=1 / a9_nombre=1 / a9_bom=1 / a9_separadores_cabecera=13 / a9_filas=1 / m_desborde=0 / m_bloque_fijo=0 / m_fuera_de_padre=0 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_alcance.sh`
esperado: encargo_md5=c005bd7dc334328229ca584bbf11c66e /  M 30_procesamiento/35_generar_motor_html.R /  M 30_procesamiento/35_motor_template.html /  M 40_salidas/motor_idps.html / ?? 10_utils/10_alertas.R / ?? 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / ?? tests/test_alertas.R
obtenido: encargo_md5=c005bd7dc334328229ca584bbf11c66e /  M 30_procesamiento/35_generar_motor_html.R /  M 30_procesamiento/35_motor_template.html /  M 40_salidas/motor_idps.html / ?? 10_utils/10_alertas.R / ?? 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / ?? tests/test_alertas.R
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_preparar.sh`
esperado: add=0 / add_u=0 / 10_utils/10_alertas.R / 30_procesamiento/35_generar_motor_html.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / tests/test_alertas.R
obtenido: add=0 / add_u=0 / 10_utils/10_alertas.R / 30_procesamiento/35_generar_motor_html.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / tests/test_alertas.R

dato: claves de dato de <PASO> en <TRABAJO>/50_t1_paso.txt (leídas con `tr -d '\r' < <TRABAJO>/50_t1_paso.txt | grep -E '^(navegador|a4_tinta_igual|a4_tinta_sup|a4_tinta_inf)='`): navegador=chrome, a4_tinta_igual=1, a4_tinta_sup=15, a4_tinta_inf=16 (previstos en el contenedor: 1, 16 y 16; `a4_tinta_sup` difiere en 1 px, dentro de la tolerancia del instrumento)

- commit: git commit -m "feat(alertas): pestana avances y alertas con reglas en R y su prueba" -- 10_utils/10_alertas.R tests/test_alertas.R 30_procesamiento/35_generar_motor_html.R 30_procesamiento/35_motor_template.html 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md 40_salidas/motor_idps.html 2>/dev/null
esperado: [main <hash>] feat(alertas): pestana avances y alertas con reglas en R y su prueba
obtenido: [main 5e37ee2] feat(alertas): pestana avances y alertas con reglas en R y su prueba (escrito después: FASE T1)
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_alcance_post.sh`
esperado: status_fuera=0 / 10_utils/10_alertas.R / 30_procesamiento/35_generar_motor_html.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / tests/test_alertas.R
obtenido: status_fuera=0 / 10_utils/10_alertas.R / 30_procesamiento/35_generar_motor_html.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / tests/test_alertas.R
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t1_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

dato: fin 2026-12-18T12:47:56-03:00

**Estado:** completada (5e37ee2).
**Commits:** `5e37ee2` feat(alertas): pestana avances y alertas con reglas en R y su prueba (las cinco rutas de `<INST>` y `<MOTOR>`).
**Cambios sustantivos:** instaladas por `cp` las cinco rutas de `<INST>` con md5 iguales a sus anexos (`<REGLAS>`, `<PRUEBA>` y `<DEC>` nuevas; `<GEN>` con `numstat` `19 2` y `<TPL>` con `313 2`); `<MOTOR>` regenerado por el paso 35, con el bloque de alertas en su propio marcador.
**Verificación:** (a) a (f) con `medir.R`, arriba, todas en lo esperado: (a) md5 y `numstat`; (b) paso 35 `codigo=0`, 0 errores, `avisos_no_entorno=0`, `avisos_built_under=1` (dato, el de `fs`), 0 líneas `RBD` con número y 32 `<omitido>`, `alertas Costa Central: 11 2 6 14 10 15`; (c) testigo `motor_alertas=1` y `publicado_alertas=0`; (d) verificador `codigo=0`, `0`, `1` `(= esperado)` y `verificar_motor: todo cuadra`; (e) `<PRUEBA>` `=== ALERTAS OK (21 comprobaciones) ===`; (f) `codigo_node=0` y las 63 líneas de criterio iguales en los cuatro tramos.
**Alcance:** chequeo previo y posterior en lo esperado (`status_fuera=0`; el commit trae exactamente las seis rutas de la tarea); `encargo_md5` igual (regla 12).
**Regresión:** verificador sobre `<MOTOR>` (T1 (d)) y A0 de `<PASO>` (dentro de T1 (f)) en lo esperado.
**Subagentes:** 0.
**Bugs:** ninguno.
**Decisiones autónomas:** ninguna.
**Errores propios:** ninguno.
**Defectos del encargo:** DE-01: `a4_tinta_sup` midió `15` en la estación, previsto `16` (contenedor); `a4_tinta_igual=1` (dentro de 1 px). Premisa de dato refutada sin efecto en los criterios.
**Fricciones de entorno:** ninguna.
**Intervenciones humanas:** ninguna.
**Dudas:** ninguna.

### FASE T2: Despliegue en docs/index.html

dato: inicio 2026-12-18T12:48:33-03:00
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_desplegar.sh`
esperado: iguales=0 / publicado_alertas=1
obtenido: iguales=0 / publicado_alertas=1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_verificar.sh`
esperado: codigo=0 / 0 / 2 / 1 / verificar_motor: todo cuadra / codigo=0 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS OK (21 comprobaciones) ===
obtenido: codigo=0 / 0 / 2 / 1 / verificar_motor: todo cuadra / codigo=0 / textos: 6 casos, 0 fallas / reglas: Costa Central 11 2 6 14 10 15 / motor: 1167 territorios, 10190 parrafos revisados, 6406 filas / === ALERTAS OK (21 comprobaciones) ===
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_paso.sh`
esperado: codigo_node=0
obtenido: codigo_node=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_paso_a.sh`
esperado: pestana_existe=1 / a0_pestana=1 / a0_clave=1 / a0_resumen_igual=1 / a0_parrafos=4 / a0_marcas_max=2 / a0_tarjetas=11,2,6,14,10,15 / a0_tarjetas_recuento=1 / a0_p4=1 / a0_filas=50 / a1_basica_resumen_igual=1 / a1_basica_tarjetas=9,2,4,13,10,11 / a1_basica_tarjetas_recuento=1 / a1_basica_p4=1 / a1_media_resumen_igual=1
obtenido: pestana_existe=1 / a0_pestana=1 / a0_clave=1 / a0_resumen_igual=1 / a0_parrafos=4 / a0_marcas_max=2 / a0_tarjetas=11,2,6,14,10,15 / a0_tarjetas_recuento=1 / a0_p4=1 / a0_filas=50 / a1_basica_resumen_igual=1 / a1_basica_tarjetas=9,2,4,13,10,11 / a1_basica_tarjetas_recuento=1 / a1_basica_p4=1 / a1_media_resumen_igual=1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_paso_b.sh`
esperado: a1_media_tarjetas=2,0,2,1,0,4 / a1_media_tarjetas_recuento=1 / a1_media_p4=1 / a2_filas_critica=14 / a2_solo_critica=1 / a2_boton_quitar=1 / a2_sin_filtro_filas=50 / a3_boton=1 / a3_filas=58 / a4_fuera_de_padre=0 / a4_marcas=8 / a4_marcas_30=8 / a4_columnas_alineadas=1 / a4_centros_por_fila=1 / a4_captura_estable=1
obtenido: a1_media_tarjetas=2,0,2,1,0,4 / a1_media_tarjetas_recuento=1 / a1_media_p4=1 / a2_filas_critica=14 / a2_solo_critica=1 / a2_boton_quitar=1 / a2_sin_filtro_filas=50 / a3_boton=1 / a3_filas=58 / a4_fuera_de_padre=0 / a4_marcas=8 / a4_marcas_30=8 / a4_columnas_alineadas=1 / a4_centros_por_fila=1 / a4_captura_estable=1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_paso_c.sh`
esperado: a5_bajo_barra=1 / a5_filas_entre=0 / a6_recuadro=1 / a7_fila_con_4b=1 / a7_ficha_mismo_ee=1 / a7_ficha_grado_fila=1 / a7_entrada_nueva=1 / a7_ficha_arriba=1 / a7_atras_alertas=1 / a8_comuna_elegido=1 / a8_comuna_resumen_igual=1 / a8_comuna_tarjetas_recuento=1 / a8_comuna_p4=1 / a8_region_elegido=1 / a8_region_resumen_igual=1
obtenido: a5_bajo_barra=1 / a5_filas_entre=0 / a6_recuadro=1 / a7_fila_con_4b=1 / a7_ficha_mismo_ee=1 / a7_ficha_grado_fila=1 / a7_entrada_nueva=1 / a7_ficha_arriba=1 / a7_atras_alertas=1 / a8_comuna_elegido=1 / a8_comuna_resumen_igual=1 / a8_comuna_tarjetas_recuento=1 / a8_comuna_p4=1 / a8_region_elegido=1 / a8_region_resumen_igual=1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_paso_d.sh`
esperado: a8_region_tarjetas_recuento=1 / a8_region_p4=1 / a8_nacional_elegido=1 / a8_nacional_resumen_igual=1 / a8_nacional_tarjetas_recuento=1 / a8_nacional_p4=1 / a8_panorama_mismo_territorio=1 / a9_nombre=1 / a9_bom=1 / a9_separadores_cabecera=13 / a9_filas=1 / m_desborde=0 / m_bloque_fijo=0 / m_fuera_de_padre=0 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0
obtenido: a8_region_tarjetas_recuento=1 / a8_region_p4=1 / a8_nacional_elegido=1 / a8_nacional_resumen_igual=1 / a8_nacional_tarjetas_recuento=1 / a8_nacional_p4=1 / a8_panorama_mismo_territorio=1 / a9_nombre=1 / a9_bom=1 / a9_separadores_cabecera=13 / a9_filas=1 / m_desborde=0 / m_bloque_fijo=0 / m_fuera_de_padre=0 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_alcance.sh`
esperado: encargo_md5=c005bd7dc334328229ca584bbf11c66e /  M docs/index.html
obtenido: encargo_md5=c005bd7dc334328229ca584bbf11c66e /  M docs/index.html
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_preparar.sh`
esperado: add=0 / docs/index.html
obtenido: add=0 / docs/index.html

dato: claves de dato de <PASO> en <TRABAJO>/50_t2_paso.txt (leídas con `tr -d '\r' < <TRABAJO>/50_t2_paso.txt | grep -E '^(navegador|a4_tinta_igual|a4_tinta_sup|a4_tinta_inf)='`): navegador=chrome, a4_tinta_igual=1, a4_tinta_sup=15, a4_tinta_inf=16 (iguales a T1 (f))

- commit: git commit -m "deploy(docs): pestana avances y alertas" -- docs/index.html 2>/dev/null
esperado: [main <hash>] deploy(docs): pestana avances y alertas
obtenido: [main 1732995] deploy(docs): pestana avances y alertas (escrito después: FASE T2)
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_alcance_post.sh`
esperado: status_fuera=0 / docs/index.html
obtenido: status_fuera=0 / docs/index.html
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_t2_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

dato: fin 2026-12-18T12:50:14-03:00

**Estado:** completada (1732995).
**Commits:** `1732995` deploy(docs): pestana avances y alertas (solo `<PUB>`).
**Cambios sustantivos:** `<PUB>` copiado de `<MOTOR>` con `cp --` (§0.3 punto 6).
**Verificación:** (a) `iguales=0` y `publicado_alertas=1`; (b) verificador sin argumentos sobre los dos motores `codigo=0`, `0`, `2` `(= esperado)`, `1` «el mismo archivo» y `verificar_motor: todo cuadra`; `<PRUEBA>` sobre `<PUB>` `codigo=0` y `=== ALERTAS OK (21 comprobaciones) ===` con las cifras de T1 (e); (c) `codigo_node=0` y las 63 líneas de criterio iguales a T1 (f) en los cuatro tramos.
**Alcance:** chequeo previo (`encargo_md5` igual, ` M docs/index.html`) y posterior (`status_fuera=0`, el commit trae solo `docs/index.html`) en lo esperado.
**Regresión:** verificador sobre `<MOTOR>` y `<PUB>` (T2 (b)) y A0 de `<PASO>` (dentro de T2 (c)) en lo esperado.
**Subagentes:** 0.
**Bugs:** ninguno.
**Decisiones autónomas:** ninguna.
**Errores propios:** EP-02: la edición del log con el `obtenido:` del commit de T2 y la medición `50_t2_alcance_post.sh` con `medir.R` fueron en la misma tanda de llamadas (§0.1 lo prohíbe); se ejecutaron en orden y el log quedó con el triplete después del `obtenido:` del commit (relectura posterior), sin efecto en lo medido.
**Defectos del encargo:** ninguno nuevo (`a4_tinta_sup=15`, el mismo de DE-01).
**Fricciones de entorno:** ninguna.
**Intervenciones humanas:** ninguna.
**Dudas:** ninguna.

### FASE R: auditoría y reparación

dato: inicio 2026-12-18T12:50:26-03:00

**Inventario de afirmaciones auditables** (derivado del log, antes de auditar):

- R-01 FASE -1 paso 1: los nueve anexos con los md5 de §4bis.
- R-02 F11 (b): `<PASO>` sobre el motor publicado de partida da `pestana_existe=0`, sin excepciones, errores ni red.
- R-03 H0 y H12: `origin/main` en `a2455d4`, `origin_reflog=5`, remoto `a2455d4`.
- R-04 FASE 0 paso 4: `hash_inicial` `8c7ba23` (`docs(encargo)`), con `8c7ba23~1` = `a2455d4`.
- R-05 H8: `datos_versionados=73`.
- R-06 H2: md5 y blobs de los instrumentos del kit, `kit_modificados_total=0`, `kit_head=40840ec`.
- R-07 H13: verificador sobre `<PUB>` de partida `todo cuadra`.
- R-08 T1 (a): las cinco rutas de `<INST>` con el md5 de su anexo.
- R-09 T1 (a): `numstat` `19 2` de `<GEN>` y `313 2` de `<TPL>`.
- R-10 T1 (b): paso 35 con 0 líneas de error y 32 `RBD <omitido>`.
- R-11 T1 (b) y T1 (e): `alertas Costa Central: 11 2 6 14 10 15` y `reglas: Costa Central 11 2 6 14 10 15`.
- R-12 T1 (c): testigo `motor_alertas=1` y `publicado_alertas=0` (motor de partida).
- R-13 T1 (d): verificador sobre `<MOTOR>` `todo cuadra` con `(= esperado)`.
- R-14 T1 (e): `<PRUEBA>` `=== ALERTAS OK (21 comprobaciones) ===`.
- R-15 T1 (f): las 63 líneas de criterio de `<PASO>` sobre `<MOTOR>`.
- R-16 T1: commit `5e37ee2` con las seis rutas de la tarea.
- R-17 T2 (a): `<PUB>` igual a `<MOTOR>` y testigo `publicado_alertas=1`.
- R-18 T2 (b): verificador sobre los dos motores (`2` `(= esperado)`) y `<PRUEBA>` sobre `<PUB>` OK.
- R-19 T2 (c): las 63 líneas de criterio de `<PASO>` sobre `<PUB>`.
- R-20 T2: commit `1732995` solo con `docs/index.html`.
- R-21 a R-28: 🔒1 a 🔒8 de §3.
- R-29 Alcance global: `git diff --name-only <hash_inicial> HEAD` con las siete rutas y el árbol sin nada fuera del expediente.
- R-30 `md5` del encargo igual a `encargo_md5`.
- R-31 Los `.R`, `.js` y `.sh` citados en el log existen.
- R-32 Control de privacidad de T1 y T2 (`0 / 0 / 0`).
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_t1_md5.sh`
esperado: t1=5e37ee2 / 10_utils/10_alertas.R 0f6afacee35b06d1ef19f8529c82ddc3 / tests/test_alertas.R 6c6d69f885cd9d5703a228577cecbf2a / 30_procesamiento/35_generar_motor_html.R 1d6574d84b322d2dc06da8de6ddbdfe2 / 30_procesamiento/35_motor_template.html 5aae2d10e357fb68d44026d8ab41eb25 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md f66b849830e021704d42064b136732b5 / testigo_t1=1 / testigo_inicial=0
obtenido: t1=5e37ee2 / 10_utils/10_alertas.R 0f6afacee35b06d1ef19f8529c82ddc3 / tests/test_alertas.R 6c6d69f885cd9d5703a228577cecbf2a / 30_procesamiento/35_generar_motor_html.R 1d6574d84b322d2dc06da8de6ddbdfe2 / 30_procesamiento/35_motor_template.html 5aae2d10e357fb68d44026d8ab41eb25 / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md f66b849830e021704d42064b136732b5 / testigo_t1=1 / testigo_inicial=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_t1_numstat.sh`
esperado: 520 0 10_utils/10_alertas.R / 19 2 30_procesamiento/35_generar_motor_html.R / 313 2 30_procesamiento/35_motor_template.html / (se registra) 40_salidas/motor_idps.html / 61 0 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / 236 0 tests/test_alertas.R
obtenido: 520 0 10_utils/10_alertas.R / 19 2 30_procesamiento/35_generar_motor_html.R / 313 2 30_procesamiento/35_motor_template.html / 771 65 40_salidas/motor_idps.html / 61 0 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / 236 0 tests/test_alertas.R
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_t1_paso35.sh`
esperado: 32 / 0 / alertas Costa Central: 11 2 6 14 10 15 / reglas: Costa Central 11 2 6 14 10 15
obtenido: 32 / 0 / alertas Costa Central: 11 2 6 14 10 15 / reglas: Costa Central 11 2 6 14 10 15
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_t2.sh`
esperado: pub_head_igual_motor=1 / testigo_pub_head=1
obtenido: pub_head_igual_motor=1 / testigo_pub_head=1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_verificar.sh`
esperado: codigo=0 / 0 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_invariantes_a.sh`
esperado: == candado1 / a2455d4 / 5 / a2455d4 / 0 / == candado2 / 0 / 0 / == candado3 / 2 / 0 / == candado4 / 73
obtenido: == candado1 / a2455d4 / 5 / a2455d4 / 0 / == candado2 / 0 / 0 / == candado3 / 2 / 0 / == candado4 / 73
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_invariantes_b.sh`
esperado: == candado5 / medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=40840ec / == candado6 / 0 / 0 / 0 / 0 / == candado7 / anexos_iguales=0 / == candado8 / 0 / 0 / 0
obtenido: == candado5 / medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=40840ec / == candado6 / 0 / 0 / 0 / 0 / == candado7 / anexos_iguales=0 / == candado8 / 0 / 0 / 0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_alcance.sh`
esperado: 10_utils/10_alertas.R / 30_procesamiento/35_generar_motor_html.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / docs/index.html / tests/test_alertas.R / status_fuera=0 / encargo_md5=c005bd7dc334328229ca584bbf11c66e
obtenido: 10_utils/10_alertas.R / 30_procesamiento/35_generar_motor_html.R / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md / docs/index.html / tests/test_alertas.R / status_fuera=0 / encargo_md5=c005bd7dc334328229ca584bbf11c66e
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_scripts_citados.sh`
esperado: citados=(se registra) / faltantes=0
obtenido: citados=56 / faltantes=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_prepush.sh`
esperado: 0
obtenido: 0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_calibracion.sh`
esperado: 1
obtenido: 1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_plantado.sh`
esperado: 1 / 1
obtenido: 1 / 1
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_r_vaciar.sh`
esperado: lineas=1
obtenido: lineas=1

**Control positivo de la propia auditoría:** gancho `pre-push` en seco, punta `0` (`50_r_prepush.sh`) y calibración con un `.parquet` plantado `1` (`50_r_calibracion.sh`), la misma conducta de F6; calibración de `<PASO>` de F11 sobre el motor de partida, citada del log: `pestana_existe=0` (dispara en el caso malo) frente a `pestana_existe=1` y las 63 líneas en T1 (f) y T2 (c); testigo `0` de `8c7ba23:docs/index.html` y `1` del motor de T1 (`50_r_t1_md5.sh`); 🔒8 sobre un caso plantado (`50_r_plantado.sh`): RUT `1` y ruta `1`, y el archivo vaciado (`50_r_vaciar.sh`, `lineas=1`) antes del veredicto; los casos plantados de `<PASO>` y de `<PRUEBA>` del anexo de auditoría del encargo se citan como dato de la sesión redactora (no se vuelven a correr, paso 9).

**Tabla de auditoría:**

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | anexos con los md5 de §4bis | 🔒7, `50_r_anexos.sh` (cmp contra `50_fm1_anexos.txt`) | anexos_iguales=0 | anexos_iguales=0 | ninguna | ninguna | no aplica | no aplica |
| R-02 | F11: sin pestaña en el motor de partida | citado del log (F11 (b)) y testigo de `8c7ba23:docs/index.html` en `50_r_t1_md5.sh` | pestana_existe=0; testigo_inicial=0 | pestana_existe=0; testigo_inicial=0 | ninguna | ninguna | no aplica | no aplica |
| R-03 | remoto en a2455d4, reflog 5 | 🔒1 en `50_r_invariantes.sh` | a2455d4 / 5 / a2455d4 / 0 | a2455d4 / 5 / a2455d4 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-04 | hash_inicial 8c7ba23 sobre a2455d4 | 🔒2 con `8c7ba23~1` en `50_r_invariantes.sh` | 0 / 0 | 0 / 0 | ninguna | ninguna | 8c7ba23 | no aplica |
| R-05 | 73 datos versionados | 🔒4 en `50_r_invariantes.sh` | 73 | 73 | ninguna | ninguna | no aplica | no aplica |
| R-06 | kit sin cambios | 🔒5, `50_f0_h2.sh` otra vez | igual a H2 | igual a H2 | ninguna | ninguna | no aplica | no aplica |
| R-07 | línea base del verificador | citada de H13; el verificador sin argumentos (`50_r_verificar.sh`) cubre el motor nuevo | todo cuadra | todo cuadra | ninguna | ninguna | no aplica | no aplica |
| R-08 | cinco instalaciones con el md5 del anexo | `git show 5e37ee2:<ruta>` con md5sum (`50_r_t1_md5.sh`) | los cinco md5 de §4bis | los cinco iguales | ninguna | ninguna | 5e37ee2 | no aplica |
| R-09 | numstat 19 2 y 313 2 | `git show --numstat` de T1 (`50_r_t1_numstat.sh`) | 520 0, 19 2, 313 2, dato, 61 0, 236 0 | 520 0, 19 2, 313 2, 771 65, 61 0, 236 0 | ninguna | ninguna | 5e37ee2 | no aplica |
| R-10 | paso 35: 0 errores, 32 omitidos | awk sobre `50_t1_paso35.txt` (`50_r_t1_paso35.sh`) | 32 / 0 | 32 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-11 | Costa Central 11 2 6 14 10 15 | cruce paso 35 con la línea `reglas:` de `<PRUEBA>` (`50_r_t1_paso35.sh`) | las mismas seis cifras | las mismas seis cifras | ninguna | ninguna | no aplica | no aplica |
| R-12 | testigo 1 en el motor nuevo, 0 en el de partida | `git show` de los dos commits (`50_r_t1_md5.sh`) | 1 / 0 | 1 / 0 | ninguna | ninguna | 5e37ee2 | no aplica |
| R-13 | verificador sobre el motor nuevo | verificador sin argumentos (`50_r_verificar.sh`) y 🔒3 | codigo=0, 0, todo cuadra; 2 (= esperado) | codigo=0, 0, todo cuadra; 2 | ninguna | ninguna | no aplica | no aplica |
| R-14 | `<PRUEBA>` OK en T1 | citada de T1 (e) y T2 (b) (no se corre otra vez, paso 9) | ALERTAS OK (21) | ALERTAS OK (21) en las dos | ninguna | ninguna | no aplica | no aplica |
| R-15 | 63 líneas de `<PASO>` en T1 | citadas de T1 (f) frente a T2 (c) (no se corre otra vez) | iguales | iguales en las dos | ninguna | ninguna | no aplica | no aplica |
| R-16 | commit de T1 con seis rutas | `git diff --name-only 8c7ba23 HEAD` (`50_r_alcance.sh`) y numstat | seis rutas de T1 | seis rutas de T1 | ninguna | ninguna | 5e37ee2 | no aplica |
| R-17 | `<PUB>` igual a `<MOTOR>` | md5 de `HEAD:docs/index.html` frente a `<MOTOR>` (`50_r_t2.sh`) | 1 / 1 | 1 / 1 | ninguna | ninguna | 1732995 | no aplica |
| R-18 | verificador sobre los dos motores | 🔒3 sobre `50_t2_verificar.txt` | 2 | 2 | ninguna | ninguna | no aplica | no aplica |
| R-19 | 63 líneas de `<PASO>` en T2 | citadas de T2 (c) | iguales a T1 (f) | iguales | ninguna | ninguna | no aplica | no aplica |
| R-20 | commit de T2 solo con `<PUB>` | `git diff --name-only 8c7ba23 HEAD` (`50_r_alcance.sh`) | docs/index.html entre las siete | docs/index.html entre las siete | ninguna | ninguna | 1732995 | no aplica |
| R-21 | 🔒1 sin push ni fetch | `50_r_invariantes.sh` | a2455d4 / 5 / a2455d4 / 0 | a2455d4 / 5 / a2455d4 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-22 | 🔒2 solo cambian las rutas del encargo | `50_r_invariantes.sh` | 0 / 0 | 0 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-23 | 🔒3 payload de siempre | `50_r_invariantes.sh` | 2 / 0 | 2 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-24 | 🔒4 datos versionados | `50_r_invariantes.sh` | 73 | 73 | ninguna | ninguna | no aplica | no aplica |
| R-25 | 🔒5 kit | `50_r_invariantes.sh` | igual a H2 | igual a H2 | ninguna | ninguna | no aplica | no aplica |
| R-26 | 🔒6 sin atribución | `50_r_invariantes.sh` | 0 / 0 / 0 / 0 | 0 / 0 / 0 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-27 | 🔒7 anexos | `50_r_invariantes.sh` | anexos_iguales=0 | anexos_iguales=0 | ninguna | ninguna | no aplica | no aplica |
| R-28 | 🔒8 privacidad | `50_r_invariantes.sh`; calibrado con `50_r_plantado.sh` | 0 / 0 / 0; plantado 1 / 1 | 0 / 0 / 0; plantado 1 / 1 | ninguna | ninguna | no aplica | no aplica |
| R-29 | alcance global | `50_r_alcance.sh` | siete rutas; status_fuera=0 | siete rutas; status_fuera=0 | ninguna | ninguna | no aplica | no aplica |
| R-30 | md5 del encargo | `50_r_alcance.sh` | c005bd7dc334328229ca584bbf11c66e | c005bd7dc334328229ca584bbf11c66e | ninguna | ninguna | no aplica | no aplica |
| R-31 | scripts citados existen | `50_r_scripts_citados.sh` | faltantes=0 | citados=56, faltantes=0 | ninguna | ninguna | no aplica | no aplica |
| R-32 | privacidad de T1 y T2 | 🔒8 en `50_r_invariantes.sh` | 0 / 0 / 0 | 0 / 0 / 0 | ninguna | ninguna | no aplica | no aplica |
| A-01 | tinta de la leyenda (dato, D-S36-5) | lectura de `50_t1_paso.txt` y `50_t2_paso.txt` | previsto 1, 16 y 16 | 1, 15 y 16 en los dos | ADVIERTE | registrada (DE-01); la compuerta visual la cubre | no aplica | no aplica |
| A-02 | edición del log en la tanda de un `medir.R` (EP-02) | relectura del log tras la tanda | triplete después del `obtenido:` del commit | en ese orden | ADVIERTE | registrada; sin efecto en lo medido | no aplica | no aplica |

**Hallazgos:** BLOQUEA 0, REPARA 0, ADVIERTE 2 (A-01, A-02); reparados 0; abiertos 2 (A-01, A-02, ambos sin acción posible en esta sesión).

**Veredicto global:** APROBADO CON ADVERTENCIAS.

**Estado:** completada.
**Subagentes:** 0.
**Bugs:** ninguno.
**Decisiones autónomas:** el chequeo de alcance de FASE R paso 4 imprime `status_fuera=<n>` (conteo) en lugar de la lista vacía, para que la medición tenga una línea; alternativa descartada: imprimir la lista (una salida vacía). Reversible.
**Errores propios:** ninguno nuevo.
**Defectos del encargo:** ninguno nuevo.
**Fricciones de entorno:** ninguna.
**Intervenciones humanas:** ninguna.
**Dudas:** ninguna.

dato: fin 2026-12-18T12:53:39-03:00
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_arbol.sh`
esperado: status_fuera=0
obtenido: status_fuera=0

## Cierre

1. Resumen de la sesión

FASE -1 ejerció todas las formas sin diálogos ni denegaciones (Chrome sin cabeza abrió el motor publicado y no encontró la pestaña). FASE 0 confirmó el punto de retorno `a2455d4`, el kit sin cambios y la línea base del verificador, y commiteó el encargo (`8c7ba23`). T1 instaló los cinco archivos con md5 iguales a sus anexos, regeneró el motor con el paso 35 (Costa Central 11 2 6 14 10 15), y el verificador (`(= esperado)`), `<PRUEBA>` (21 comprobaciones) y `<PASO>` (63 líneas) dieron lo esperado; commit `5e37ee2`. T2 desplegó el motor en `<PUB>`, idéntico byte a byte, y repitió las tres mediciones con el mismo resultado; commit `1732995`. FASE R: 8 de 8 invariantes PASA, 0 BLOQUEA, 0 REPARA, 2 ADVIERTE; APROBADO CON ADVERTENCIAS. Sin push.

2. Inventario de commits (`git log 8c7ba23~1..HEAD --oneline`, antes de `docs(log)`)

- FASE 0: `8c7ba23` docs(encargo): avances_y_alertas
- FASE T1: `5e37ee2` feat(alertas): pestana avances y alertas con reglas en R y su prueba
- FASE T2: `1732995` deploy(docs): pestana avances y alertas
- FASE L: `docs(log): avances_y_alertas` (su hash va al reporte)

3. Tabla de auditoría (FASE R) y veredicto

La tabla está en la sección de FASE R (R-01 a R-32, A-01 y A-02). Veredicto: APROBADO CON ADVERTENCIAS (BLOQUEA 0, REPARA 0, ADVIERTE 2).

4. Verificación de invariantes

- 🔒1 Sin push ni fetch: PASA (`a2455d4`, `5`, `a2455d4`, `0`; iguales a H0 y H12).
- 🔒2 Solo cambian los archivos del encargo: PASA (`0` y `0`).
- 🔒3 El payload de siempre no cambia: PASA (`2` líneas `(= esperado)` en T2 (b) y `0` cambios en verificador, ayudas, configuración, intermedios e insumos).
- 🔒4 Datos versionados: PASA (`73`, el de H8).
- 🔒5 Instrumentos del kit: PASA (md5 y blobs iguales a H2; `kit_modificados_total=0`; `kit_head=40840ec`; gancho `c5b4842573081e2bf409cc78be72e5c7`).
- 🔒6 Sin atribución, una línea, sin cuatro dígitos: PASA (`0`, `0`, `0`, `0`).
- 🔒7 Anexos depositados sin cambios: PASA (`anexos_iguales=0`).
- 🔒8 Expediente sin rutas absolutas, RUT ni identidad: PASA (`0`, `0`, `0`; calibrado con el caso plantado `1` y `1`).

5. Decisiones del usuario registradas

Ninguna (ninguna prevista).

6. Estado de cifras y datos críticos

- md5 en `HEAD` (`1732995`): `10_utils/10_alertas.R` `0f6afacee35b06d1ef19f8529c82ddc3`; `tests/test_alertas.R` `6c6d69f885cd9d5703a228577cecbf2a`; `30_procesamiento/35_generar_motor_html.R` `1d6574d84b322d2dc06da8de6ddbdfe2`; `30_procesamiento/35_motor_template.html` `5aae2d10e357fb68d44026d8ab41eb25`; `50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md` `f66b849830e021704d42064b136732b5`; `40_salidas/motor_idps.html` `8bf5b27e2d793b166daed646c1c052f0`; `docs/index.html` `8bf5b27e2d793b166daed646c1c052f0` (de `git show HEAD:<ruta> | md5sum`; los cinco de `<INST>` iguales a sus anexos).
- Testigo `ALERTAS_B64 = "`: antes `0` (`8c7ba23:docs/index.html`), después `1` en `<MOTOR>` y en `<PUB>`.
- Verificador: T1 (d) `1` línea `(= esperado)` sobre `<MOTOR>`; T2 (b) `2` líneas `(= esperado)` sobre los dos motores; `verificar_motor: todo cuadra` en H13, T1 (d), T2 (b) y FASE R.
- Paso 35: `alertas Costa Central: 11 2 6 14 10 15`.
- `<PRUEBA>` en T1 (e) y T2 (b): `textos: 6 casos, 0 fallas`, `reglas: Costa Central 11 2 6 14 10 15`, `motor: 1167 territorios, 10190 parrafos revisados, 6406 filas`, `=== ALERTAS OK (21 comprobaciones) ===`.
- `<PASO>`: F11 `codigo_node=0`, `navegador=chrome`, `pestana_existe=0`, `excepciones=0`, `errores_pagina=0`, `peticiones_red=0`, `codigo=0`; T1 (f) y T2 (c) `codigo_node=0` y las 63 líneas de criterio iguales a lo esperado; dato en los dos: `navegador=chrome`, `a4_tinta_igual=1`, `a4_tinta_sup=15`, `a4_tinta_inf=16`.

7. Dudas y pendientes consolidados

- pendiente: compuerta visual del titular sobre `docs/index.html` en su navegador y su equipo (resumen en Costa Central, una comuna y el país; tarjetas y filtro; leyenda y bloque fijo al bajar; recuadro de una marca; enlace a la ficha y Atrás; panel «Cómo usar esta lista»; descarga en Excel), y después el push, con su OK.
- pendiente: probar la pestaña en Safari de iPhone (exclusión de §11).
- pendiente: llevar la pestaña y la leyenda a los motores hermanos, cada uno con su encargo (§11).
- pendiente: actualizar `ESTADO.md`, el backlog y el traspaso en el `/cierre` (§11).

8. Registro de errores

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | otro | FASE 0 | §0 INSUMOS; §0.1 búsquedas | un `grep -n` sobre el encargo de la plantilla de forma para conocer el orden de impresión de `50_f0_repo.sh` | escribir el esperado de H0 en el orden de §4 sin la lectura | llamadas_extra 1 | no_aplica | otro | orden de claves desconocido de un anexo que no se abre | ninguna |
| EP-02 | ejecucion | medicion_en_tanda | FASE T2 | §0.1 «medir.R y el log» | la edición del `obtenido:` del commit de T2 y un `medir.R` en la misma tanda | una tanda para la edición y otra para la medición | ninguno | no_aplica | otro | dos pasos seguidos sin dependencia aparente | ninguna |
| DE-01 | encargo | premisa_refutada | FASE T1 | §5 T1 (f) «previstos 1, 16 y 16» | `a4_tinta_sup=15` en la estación (T1 (f) y T2 (c)); `a4_tinta_igual=1` | previsto 15 o 16 en la estación (rasterizado distinto del contenedor) | ninguno | no_detectable | otro | rasterizado de letras entre sistemas | ninguna |
| DP-01 | protocolo | costo_desproporcionado | todas | §0.1 «dato: inicio y dato: fin en su propia llamada» | 9 llamadas `date -Iseconds` aparte de las ediciones; ninguna evitó un riesgo real en esta corrida | la hora puede tomarla el mismo `.sh` o la medición que abre la fase | llamadas_extra 9 | no_aplica | otro | regla de forma | permitir la hora en la salida de la primera medición de la fase |
| DP-02 | protocolo | costo_desproporcionado | FASE -1 | §0.1 «un esperado por edición» | 14 ediciones del pre-registro, una por esperado; ninguna evitó un riesgo real (todas las formas dieron lo esperado) | un solo pre-registro con todos los esperados antes de la primera medición | llamadas_extra 13 | no_aplica | otro | regla de forma | pre-registrar FASE -1 en una edición |

9. Notas para el revisor

- El triplete de FASE L paso 1 (`50_l_arbol.sh`, `status_fuera=0`) quedó al final de la sección de FASE R, antes de `## Cierre`.
- `coincide: no` de `medir.R` en F11 (b), H0, H3, H4 y R (numstat y scripts citados) se debe a valores `(se registra)` o al orden de `origin_reflog`; las claves de criterio son iguales en todas.
- Los chequeos de alcance de FASE R paso 4 y FASE L paso 1 imprimen `status_fuera=<n>` en lugar de la lista vacía.
- `<PRUEBA>` y `<PASO>` no se volvieron a correr en FASE R (paso 9): se citan de T1 y T2.
- Qué verificar por sí mismo: la compuerta visual; que `<PASO>` midió en Chrome sin cabeza a 1280 × 900 y a 390 px; que los textos de los demás territorios los revisó `<PRUEBA>` por reglas; la tinta de la leyenda (dato).

10. Estado de cierre

T1 y T2 completadas y commiteadas en `main` local (`5e37ee2`, `1732995`), más `docs(encargo)` y el `docs(log)` de FASE L. Nada publicado: sin push; la punta queda por delante de `origin/main` (`a2455d4`). Queda al titular la compuerta visual y el push.

11. Calidad del encargo

Ver la fila DE-01 del punto 8.

12. Fricciones de entorno

Ninguna (sin filas `entorno` en el punto 8).

13. Intervenciones y tiempos

- intervencion: sesión en modo automático de permisos, sin el titular presente (conteo de diálogos no observable)
- inicio de la ficha 2026-12-18T12:40:37-03:00; FASE -1 abrió a las 12:37:53.
- suma de las duraciones de las fases: FASE -1 2,6 min; FASE 0 3,6 min; FASE T1 3,1 min; FASE T2 1,7 min; FASE R 3,2 min; total 14,1 min (14).
- compactaciones de contexto: ninguna.
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_indexador_existe.sh`
esperado: indexador=0
obtenido: indexador=0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_validar.sh`
esperado: 0
obtenido: 0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_rbd.sh`
esperado: 0 / 0
obtenido: 0 / 0
- fin de la ficha 2026-12-18T12:55:27-03:00; duración 15 min (fin menos inicio); duración activa 14 min (suma de las fases); espera humana no_medible.
- dato: FASE L paso 5, indexador presente (`indexador=0`) y `--validar` con código `0` (escrito después: FASE L)
- dato: FASE L paso 6, privacidad sobre el expediente `0 / 0 / 0` en `<TRABAJO>/50_l_privacidad.txt`; `grep -c 'RBD [0-9]'` sobre el log `0` y sobre `<TRABAJO>/50_t1_paso35.txt` `0`; ningún reemplazo de privacidad hecho (escrito después: FASE L)
- dato: FASE L paso 7, `ls -ln` del log `-rw-r--r-- 61444` bytes y `wc -l` 585 líneas, medidos antes de esta edición; primera línea `---`; termina en salto de línea; `grep -c '^### FASE'` 5; `^esperado:` 78, `^- faltante: esperado de` 0, `^obtenido:` 78; `^## J` 1 con el bloque relleno (escrito después: FASE L)
- dato: `medir.R --revisar` sobre el log: esperado 78, medidos 57, sin_medir 21, escrito_despues 4, obtenido 78; los 21 sin `medir.R` son las excepciones declaradas (FASE -1 copiada del pre-registro y los tres commits) (escrito después: FASE L)
medir: `bash 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/trabajo/50_l_validar_paso7.sh`
esperado: 0
obtenido: 0
