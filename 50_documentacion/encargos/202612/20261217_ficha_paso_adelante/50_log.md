---
expediente: 50_documentacion/encargos/202612/20261217_ficha_paso_adelante
repo: slep_idps
protocolo: "v1.16"
encargo_md5: "cb0fdc023b15b4a7ace6786a83c1c291"
origen: ninguno
inicio: 2026-12-17T11:15:11-03:00
fin: 2026-12-17T11:26:07-03:00
hash_inicial: "f70d69f"
hash_final: "34e17bc"
auditoria_redaccion: {nivel: 3, puntaje: 5, rondas: 2, bloquea: 0, corregir: 11, menor: 39, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO", bloquea: 0, repara: 0, advierte: 0, reparados: 0}
invariantes: {pasa: 8, total: 8}
errores_por_origen: {ejecucion: 0, encargo: 2, protocolo: 2, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 1
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-COD, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: no_medible, duracion_min: 11, espera_humana_min: no_medible, duracion_activa_min: 12, desvio_estimacion: no_medible}
push: "no"
---

# Log · Cambiar de establecimiento dentro de la ficha es un paso hacia adelante

- **Meta:** que cambiar de establecimiento con los buscadores de la ficha sea un paso hacia adelante en el historial (entrada nueva, ficha arriba; Atrás vuelve al anterior en su posición), sin cambiar el payload ni la navegación de s34b; sin push.
- **Fecha:** 2026-12-17
- **Repo y rama:** slep_idps, main
- **EXPEDIENTE:** 50_documentacion/encargos/202612/20261217_ficha_paso_adelante · **ORIGEN:** ninguno
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** sin base (n < 5)
- **Orquestación real:** modelo claude-opus-5-5 (F0); esfuerzo high, el declarado en EJECUCIÓN:, no medible en la sesión (lanzamiento con herdr, D-16); orquestación secuencial; subagentes usados: 0, por contrato.
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C3, C4, C8; según puntaje)
- **Grafo:** T1 independiente; T2 requiere T1.
- **Plan de concurrencia:** sin subagentes (0, por contrato).
- **ENTORNO:** Claude Code en la estación Windows del titular, lanzado desde PowerShell con el directorio en <REPO>; shell Git Bash; modo de permisos auto; red solo git ls-remote; sin instalaciones; R 4.5.2 antepuesto al PATH en el lanzamiento; node con puppeteer-core leído de la carpeta de otro repositorio y Chrome sin cabeza.
- **Topes de esfuerzo:** 3 intentos por bug; 2 ciclos de reparación en FASE R; 1 reintento por comando que falla por causa transitoria (bloqueo, tiempo).

## J. Juicio

- Meta y resultado: que cambiar de establecimiento con los buscadores de la ficha sea un paso hacia adelante en el historial, sin cambiar el payload ni la navegación de s34b → cumplida.
- Estado por tarea: T1 completada (576f886) · T2 completada (34e17bc).
- Commits: 2 en f70d69f..34e17bc (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO; hallazgos B/R/A = 0/0/0; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 5); rondas 2; BLOQUEA/CORREGIR/MENOR = 0/11/39; MENOR abiertos 0.
- Invariantes: 8/8 PASA; FALLA: ninguno.
- Cifras críticas: intactas (evidencia: el verificador da todo cuadra con el hash §8.2 (= esperado) en <MOTOR> y <PUB>; 🔒3 2 / 0; datos versionados 73).
- Decisiones autónomas de mayor riesgo: (1) T2 (a) imprime además los md5 de los dos motores, como pide §0.3 punto 6, con un esperado de marcador (alternativa descartada: omitirlos y seguir solo §5); (2) las mediciones (dato) llevan esperado (se registra) (alternativa descartada: transcribir el previsto); (3) R-09 re-derivado con awk sobre la salida guardada del paso 35 (alternativa descartada: dejarlo solo citado). Todas reversibles.
- Desviaciones respecto del encargo: T2 (a) con las líneas de md5 de §0.3 punto 6 (DE-02); ninguna otra.
- Calidad del encargo: 2 defectos (premisa_refutada, ambiguedad_interpretada); escapo_a: no_detectable (DE-01), conformidad (DE-02).
- Dudas abiertas: 0.
- Errores propios: 0 registrados (4.1); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: (1) la compuerta visual de la ficha en el navegador y el equipo del titular: cambiar de establecimiento con el buscador, con otro nivel y la vista histórica, Atrás y Adelante, y recargar en #ficha (abre arriba y sin selección), que <PASO> no reemplaza; (2) que <PASO> midió en Chrome sin cabeza a 1280 × 900, no en Safari de iPhone ni en otro navegador.
- No publicado / queda al usuario: push retenido (main por delante de origin/main con docs(encargo), T1, T2 y docs(log)); la compuerta visual.
- Ejecución: celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:11 (ficha; activa 12); compactaciones de contexto 0.

## Registro por fase

### FASE -1: permisos ejercidos

lecturas previas: ninguna

Excepción declarada (§0.1): la llamada del testigo, la de las rutas y el testigo de permisos se registran después de correrlos (escrito después: arranque). La llamada del testigo usó el envoltorio `bash -c` (diferencia (24)). Lo que sigue se copia de `<TRABAJO>/50_preregistro.txt`, donde cada `esperado:` se escribió en una edición distinta y anterior a la llamada que lo midió.

dato: inicio 2026-12-17T11:12:44-03:00

testigo: `bash -c 'B="$(basename "$(pwd -P)")"; if [ "$(cygpath -m "$(pwd -P)")" = "$(git rev-parse --show-toplevel)" ] && [ "$B" = slep_idps ]; then mkdir -p 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo && echo "$B"; else echo "detenido:$B"; fi'` (escrito después: arranque)
esperado: slep_idps
obtenido: slep_idps (escrito después: arranque)

rutas: `bash -c 'cygpath -m "$(pwd -P)"'` (escrito después: arranque)
esperado: una ruta impresa a la terminal
obtenido: ruta impresa a la terminal (no se transcribe) (escrito después: arranque)

testigo de permisos: `<TRABAJO>/50_testigo.txt` escrito con la línea `testigo`, leído y editado a `testigo editado` (escrito después: arranque)
esperado: escrito, leído y editado sin diálogo pendiente
obtenido: escrito, leído y editado sin diálogo pendiente (escrito después: arranque)

paso 1, anexos: `bash <TRABAJO>/50_fm1_anexos.sh > <TRABAJO>/50_fm1_anexos.txt` (leído con la herramienta de lectura)
esperado: las 5 líneas de §4bis con sus md5 (d61ecded… 50_0_entorno_esperado.txt, 81fb4b42… 50_35_motor_template.html, 222da17b… 50_avisos.awk, 646a9c84… 50_f0_repo.sh, 2c3ee8b5… 50_paso_ficha.js), ninguna otra línea
obtenido: las 5 líneas de §4bis, md5 iguales (d61ecdede7a7ab5109ce6ba82c9b62d4, 81fb4b42d276b440e9ad3f3410a0da10, 222da17b5da987b21d3cacebe46a25e7, 646a9c845607379fa6f0799bf513764a, 2c3ee8b5ec409a47776696a514314a4c), ninguna otra línea

F0, modelo (dato): el modelo que la sesión declara para sí
esperado: claude-opus-5-5
obtenido: claude-opus-5-5

F1, shell (criterio): `bash -c 'uname -s | grep -c MINGW'`
esperado: 1
obtenido: 1

F2, R en una línea y su versión (criterio): `bash -c 'Rscript --no-init-file -e "cat(1 + 1, R.version[[\"minor\"]])" 2>/dev/null | tail -1'`
esperado: 2 5.2
obtenido: 2 5.2

F3, medir.R en la estación (dato, las tres): `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/medir.R" --log=<TRABAJO>/50_fm1_medir_log.md --esperado='a-b' --comando='bash <TRABAJO>/50_fm1_medir.sh'`; las tres últimas líneas del log de prueba; `medir.R --revisar=<TRABAJO>/50_fm1_medir_log.md`
esperado: rc 0 y coincide: si a la terminal / medir:, esperado: a-b y obtenido: a-b / esperado: 1 | medidos: 1 | sin_medir: 0 | escrito_despues: 0 | obtenido: 1
obtenido: rc 0 y coincide: si / las tres líneas del log de prueba (bloque de abajo) / esperado: 1 | medidos: 1 | sin_medir: 0 | escrito_despues: 0 | obtenido: 1

```text
 medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_fm1_medir.sh`
 esperado: a-b
 obtenido: a-b
```

F4, Rscript con renv, la guarda y los paquetes (dato): `bash <TRABAJO>/50_fm1_rscript.sh`
esperado: fm1_paquetes=14
obtenido: fm1_paquetes=14

F5, copia de instalación en seco (criterio): `bash -c 'cp -- <EXP>/anexos/50_0_entorno_esperado.txt <TRABAJO>/50_fm1_cp.txt && md5sum <TRABAJO>/50_fm1_cp.txt | cut -d" " -f1'`
esperado: d61ecdede7a7ab5109ce6ba82c9b62d4
obtenido: d61ecdede7a7ab5109ce6ba82c9b62d4

F6a, gancho en seco, calibración (dato): forma de calibración de §0.3 punto 7 con la salida a `<TRABAJO>/50_fm1_prepush_calibracion.txt`
esperado: 1
obtenido: 1

F6b, gancho en seco, punta (dato): forma de la punta de §0.3 punto 7 con la salida a `<TRABAJO>/50_fm1_prepush.txt`
esperado: 0
obtenido: 0

F7, indexador en seco sobre este encargo (dato): `bash <TRABAJO>/50_fm1_indexador.sh`
esperado: 0
obtenido: 0

F8, red de git (dato): `bash -c 'set -o pipefail; GIT_TERMINAL_PROMPT=0 git ls-remote origin refs/heads/main | cut -c1-7; echo $?'`
esperado: 09c3e27 / 0
obtenido: 09c3e27 / 0

F9, entorno (criterio en las claves de la regla 3): `bash <TRABAJO>/50_fm1_entorno.sh` (sonda_entorno.R con el comando de H4, salidas a `<TRABAJO>/50_fm1_entorno.txt` y `_err.txt`, lectura con `tr '|' ','`)
esperado: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: (se registra) / comparadas: 10 , difieren: 0
obtenido: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / comparadas: 10 , difieren: 0

F10, los dos sed -i en seco (criterio): `bash <TRABAJO>/50_fm1_sed.sh`
esperado: 0 / 1
obtenido: 0 / 1

F11a, node (criterio en node_ok; node_version dato): `bash <TRABAJO>/50_fm1_node.sh`
esperado: node_ok=1 / node_version=(se registra)
obtenido: node_ok=1 / node_version=26.13.0 (previsto 26.5.0 en §1: premisa refutada, dato; no detiene)

F11b, calibración de `<PASO>` sobre el motor publicado (criterio, salvo navegador): `medir.R` sobre el log de prueba con `--timeout=590` y `--comando='bash <TRABAJO>/50_fm1_paso.sh'`
esperado: codigo_node=0 / navegador=(se registra) / r0_ficha_arriba=1 / r0_atras_panorama_en_su_posicion=1 / r1_eligio=1 / r1_cambio_ee=1 / r1_entradas_nuevas=0 / r1_estado_con_ee=0 / r1_atras_vuelve_ee1=0 / r2_eligio=1 / r2_entradas_nuevas=0 / r4_nivel_repuesto=0 / r4_vista_repuesta=0 / peticiones_red=0 / codigo=0
obtenido: codigo_node=0 / navegador=chrome / r0_ficha_arriba=1 / r0_atras_panorama_en_su_posicion=1 / r1_eligio=1 / r1_cambio_ee=1 / r1_entradas_nuevas=0 / r1_estado_con_ee=0 / r1_atras_vuelve_ee1=0 / r2_eligio=1 / r2_entradas_nuevas=0 / r4_nivel_repuesto=0 / r4_vista_repuesta=0 / peticiones_red=0 / codigo=0 (medir.R: rc 0, coincide: no solo por navegador, que es dato; las demás claves iguales)

**Estado:** completada (todas las formas (criterio) en lo esperado).
**Fricciones de entorno:** ninguna.
**Dudas:** ninguna (node_version 26.13.0 frente al previsto 26.5.0 va al registro como fila encargo de tipo premisa_refutada).

dato: fin 2026-12-17T11:15:08-03:00

### FASE 0: log, punto de retorno e hipótesis

dato: inicio 2026-12-17T11:15:11-03:00
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h0.sh`
esperado: rama=main / head=09c3e27 / origin_main=09c3e27 / head_es_descendiente=0 / origin_reflog=(se registra) / adelante=0 / stash=0
obtenido: rama=main / head=09c3e27 / origin_main=09c3e27 / head_es_descendiente=0 / origin_reflog=3 / adelante=0 / stash=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h1.sh`
esperado: en_expediente=6 / fuera=0
obtenido: en_expediente=6 / fuera=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h2.sh`
esperado: (se registra)
obtenido: medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=e1a42bf
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h10.sh`
esperado: maquina: estacion_windows / sesion_abierta: true
obtenido: maquina: estacion_windows / sesion_abierta: true
dato: encargo_md5 cb0fdc023b15b4a7ace6786a83c1c291 (md5sum de <EXP>/50_encargo.md, paso 3); auditoria_redaccion del anexo: nivel 3, puntaje 5, rondas 2, BLOQUEA 0+0, CORREGIR 9+2=11, MENOR 34+5=39, MENOR abiertos 0, completa si.
commit docs(encargo): git add -- <EXP>/50_encargo.md; git diff --cached --name-only igual a esa ruta; git commit -m "docs(encargo): ficha_paso_adelante" -- <EXP>/50_encargo.md
esperado: [main <hash>] docs(encargo): ficha_paso_adelante
obtenido: [main f70d69f] docs(encargo): ficha_paso_adelante (add=0; git diff --cached --name-only = <EXP>/50_encargo.md; commit=0) (escrito después: FASE 0)
dato: hash_inicial f70d69f (git rev-parse --short HEAD). Desde aquí corre desatendido.
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h3.sh`
esperado: r_una_linea=2 / r_version=(se registra) / paquetes_ok=1
obtenido: r_una_linea=2 / r_version=R version 4.5.2 (2025-10-31 ucrt) / paquetes_ok=1
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h4.sh`
esperado: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: (se registra) / comparadas: 10 , difieren: 0
obtenido: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / comparadas: 10 , difieren: 0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h5.sh`
esperado: 30_procesamiento/35_motor_template.html bd89c57fc5f02febf96c4bd35dcb7dde bd89c57fc5f02febf96c4bd35dcb7dde / 40_salidas/motor_idps.html ed282e6908a8a5c35d029f61a89a339e ed282e6908a8a5c35d029f61a89a339e / docs/index.html ed282e6908a8a5c35d029f61a89a339e ed282e6908a8a5c35d029f61a89a339e / tests/verificar_motor.R d7123555cf0c996f8f6de1ce0b885dff d7123555cf0c996f8f6de1ce0b885dff / 30_procesamiento/35_generar_motor_html.R d5945b11f47555b641d31783df7e83bb d5945b11f47555b641d31783df7e83bb
obtenido: 30_procesamiento/35_motor_template.html bd89c57fc5f02febf96c4bd35dcb7dde bd89c57fc5f02febf96c4bd35dcb7dde / 40_salidas/motor_idps.html ed282e6908a8a5c35d029f61a89a339e ed282e6908a8a5c35d029f61a89a339e / docs/index.html ed282e6908a8a5c35d029f61a89a339e ed282e6908a8a5c35d029f61a89a339e / tests/verificar_motor.R d7123555cf0c996f8f6de1ce0b885dff d7123555cf0c996f8f6de1ce0b885dff / 30_procesamiento/35_generar_motor_html.R d5945b11f47555b641d31783df7e83bb d5945b11f47555b641d31783df7e83bb
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h6.sh`
esperado: babel indice=0 blob_arbol=8830ea360e6bc7ec272015f86b113cda88f2765d blob_head=8830ea360e6bc7ec272015f86b113cda88f2765d cr=0 / d3 indice=0 blob_arbol=33bb880268a5403d6aa21a12389470cebd66e512 blob_head=33bb880268a5403d6aa21a12389470cebd66e512 cr=0 / pako indice=0 blob_arbol=2535eafcc30cfc6bf138e8861723cdb8fd491a80 blob_head=2535eafcc30cfc6bf138e8861723cdb8fd491a80 cr=0 / react-dom indice=0 blob_arbol=fb4e099c05623afac0779278631c0712676e2b65 blob_head=fb4e099c05623afac0779278631c0712676e2b65 cr=0 / react indice=0 blob_arbol=9f467cace439d574903ae9d7aa6ef1068552c2f6 blob_head=9f467cace439d574903ae9d7aa6ef1068552c2f6 cr=0
obtenido: babel indice=0 blob_arbol=8830ea360e6bc7ec272015f86b113cda88f2765d blob_head=8830ea360e6bc7ec272015f86b113cda88f2765d cr=0 / d3 indice=0 blob_arbol=33bb880268a5403d6aa21a12389470cebd66e512 blob_head=33bb880268a5403d6aa21a12389470cebd66e512 cr=0 / pako indice=0 blob_arbol=2535eafcc30cfc6bf138e8861723cdb8fd491a80 blob_head=2535eafcc30cfc6bf138e8861723cdb8fd491a80 cr=0 / react-dom indice=0 blob_arbol=fb4e099c05623afac0779278631c0712676e2b65 blob_head=fb4e099c05623afac0779278631c0712676e2b65 cr=0 / react indice=0 blob_arbol=9f467cace439d574903ae9d7aa6ef1068552c2f6 blob_head=9f467cace439d574903ae9d7aa6ef1068552c2f6 cr=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h7.sh`
esperado: (se registra)
obtenido: autocrlf=false
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h8.sh`
esperado: datos_versionados=73
obtenido: datos_versionados=73
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h9.sh`
esperado: indexador=0 / gancho=0
obtenido: indexador=0 / gancho=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h12.sh`
esperado: 09c3e27 / 0
obtenido: 09c3e27 / 0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_f0_h13.sh`
esperado: codigo=0 / 0 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / verificar_motor: todo cuadra

**Estado:** completada. H0 a H13 en lo esperado; H2 igual a los valores previstos de §1 (kit_head=e1a42bf, kit_modificados_total=0); H7 autocrlf=false (dato, como el previsto); origin_reflog=3 (dato, como el previsto).
**Commits:** docs(encargo): ficha_paso_adelante (f70d69f).
**Cambios sustantivos:** ninguno (el log creado y el encargo commiteado).
**Alcance:** <EXP>/50_log.md, <TRABAJO>/50_f0_* y el commit del encargo.
**Regresión:** H13, línea base del verificador sobre <PUB>: todo cuadra.
**Subagentes:** 0.
**Bugs:** ninguno.
**Decisiones autónomas:** el esperado de H2 y H7 se escribió como (se registra), la forma de §0.1 para una medición (dato); alternativa descartada: transcribir los previstos de §1 como esperado; reversible.
**Errores propios:** ninguno.
**Defectos del encargo:** ninguno.
**Fricciones de entorno:** ninguna.
**Intervenciones humanas:** ninguna.
**Dudas:** ninguna.

dato: fin 2026-12-17T11:18:17-03:00

### FASE T1: Plantilla nueva, motor y conducta en Chrome sin cabeza

dato: inicio 2026-12-17T11:18:26-03:00
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_instalar.sh`
esperado: 81fb4b42d276b440e9ad3f3410a0da10 / 36 7 30_procesamiento/35_motor_template.html
obtenido: 81fb4b42d276b440e9ad3f3410a0da10 / 36 7 30_procesamiento/35_motor_template.html
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_paso35.sh`
esperado: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=(se registra) / 0 / 32
obtenido: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=1 / 0 / 32
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_testigo.sh`
esperado: motor_fichaRbd=10 / publicado_fichaRbd=0
obtenido: motor_fichaRbd=10 / publicado_fichaRbd=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_verificar.sh`
esperado: codigo=0 / 0 / 1 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / 1 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_paso.sh`
esperado: codigo_node=0
obtenido: codigo_node=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_paso_a.sh`
esperado: r0_ficha_arriba=1 / r0_atras_panorama_en_su_posicion=1 / r1_eligio=1 / r1_cambio_ee=1 / r1_entradas_nuevas=1 / r1_hash=#ficha / r1_y_tras_elegir=0 / r1_estado_con_ee=1 / r1_atras_vuelve_ee1=1 / r1_atras_y_repuesta=1 / r1_atras_hash=#ficha / r1_adelante_vuelve_ee2=1 / r1_adelante_y=0 / r1_panorama_al_final=1 / r2_eligio=1
obtenido: r0_ficha_arriba=1 / r0_atras_panorama_en_su_posicion=1 / r1_eligio=1 / r1_cambio_ee=1 / r1_entradas_nuevas=1 / r1_hash=#ficha / r1_y_tras_elegir=0 / r1_estado_con_ee=1 / r1_atras_vuelve_ee1=1 / r1_atras_y_repuesta=1 / r1_atras_hash=#ficha / r1_adelante_vuelve_ee2=1 / r1_adelante_y=0 / r1_panorama_al_final=1 / r2_eligio=1
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_paso_b.sh`
esperado: r2_ficha_abierta=1 / r2_entradas_nuevas=1 / r2_atras_invitacion=1 / r3_eligio=1 / r3_entradas_nuevas=0 / r4_otro_nivel=1 / r4_eligio=1 / r4_atras_vuelve_ee=1 / r4_nivel_repuesto=1 / r4_vista_repuesta=1 / r4_elegido_en_otra_vista=1 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0
obtenido: r2_ficha_abierta=1 / r2_entradas_nuevas=1 / r2_atras_invitacion=1 / r3_eligio=1 / r3_entradas_nuevas=0 / r4_otro_nivel=1 / r4_eligio=1 / r4_atras_vuelve_ee=1 / r4_nivel_repuesto=1 / r4_vista_repuesta=1 / r4_elegido_en_otra_vista=1 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_alcance.sh`
esperado: encargo_md5=cb0fdc023b15b4a7ace6786a83c1c291 /  M 30_procesamiento/35_motor_template.html /  M 40_salidas/motor_idps.html
obtenido: encargo_md5=cb0fdc023b15b4a7ace6786a83c1c291 /  M 30_procesamiento/35_motor_template.html /  M 40_salidas/motor_idps.html
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_preparar.sh`
esperado: add=0 / add_u=0 / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html
obtenido: add=0 / add_u=0 / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html
commit T1: git commit -m "feat(motor): cambiar de establecimiento en la ficha es un paso hacia adelante" -- 30_procesamiento/35_motor_template.html 40_salidas/motor_idps.html 2>/dev/null
esperado: [main <hash>] feat(motor): cambiar de establecimiento en la ficha es un paso hacia adelante
obtenido: [main 576f886] feat(motor): cambiar de establecimiento en la ficha es un paso hacia adelante (2 files changed, 148 insertions(+), 41 deletions(-); commit=0) (escrito después: FASE T1)
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_alcance_post.sh`
esperado: status_fuera=0 / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html
obtenido: status_fuera=0 / 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t1_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

**Estado:** completada (576f886).
**Commits:** feat(motor): cambiar de establecimiento en la ficha es un paso hacia adelante (576f886), con 30_procesamiento/35_motor_template.html y 40_salidas/motor_idps.html.
**Cambios sustantivos:** <TPL> instalada desde el anexo (md5 81fb4b42d276b440e9ad3f3410a0da10, numstat 36 7); <MOTOR> regenerado por el paso 35 (testigo fichaRbd 10 en <MOTOR>, 0 en <PUB>).
**Verificación:** (a) a (e) arriba, todas en lo esperado; (b) avisos_built_under=1 (dato, el previsto); r1_y_dejada y navegador quedan en <TRABAJO>/50_t1_paso.txt (FASE L las cita en el punto 6 de Cierre).
**Alcance:** encargo_md5 igual (regla 11); antes del commit solo ` M` de <TPL> y <MOTOR>; después, status_fuera=0 y el commit con esas dos rutas.
**Regresión:** el verificador sobre <MOTOR> da todo cuadra con 1 (= esperado); R0 de <PASO> (r0_ficha_arriba=1, r0_atras_panorama_en_su_posicion=1).
**Subagentes:** 0.
**Bugs:** ninguno.
**Decisiones autónomas:** el esperado de avisos_built_under se escribió como (se registra) (dato con previsto 1); alternativa descartada: escribir 1; reversible.
**Errores propios:** ninguno.
**Defectos del encargo:** ninguno.
**Fricciones de entorno:** ninguna.
**Intervenciones humanas:** ninguna.
**Dudas:** ninguna.

dato: fin 2026-12-17T11:20:36-03:00

### FASE T2: Despliegue en `docs/index.html`

dato: inicio 2026-12-17T11:20:44-03:00
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_desplegar.sh`
esperado: (md5 se registra)  40_salidas/motor_idps.html / (el mismo md5)  docs/index.html / iguales=0 / publicado_fichaRbd=10
obtenido: 9287ca3fae1be021ed774b018e3f3fe5  40_salidas/motor_idps.html / 9287ca3fae1be021ed774b018e3f3fe5  docs/index.html / iguales=0 / publicado_fichaRbd=10
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_verificar.sh`
esperado: codigo=0 / 0 / 2 / 1 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / 2 / 1 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_paso.sh`
esperado: codigo_node=0
obtenido: codigo_node=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_paso_a.sh`
esperado: r0_ficha_arriba=1 / r0_atras_panorama_en_su_posicion=1 / r1_eligio=1 / r1_cambio_ee=1 / r1_entradas_nuevas=1 / r1_hash=#ficha / r1_y_tras_elegir=0 / r1_estado_con_ee=1 / r1_atras_vuelve_ee1=1 / r1_atras_y_repuesta=1 / r1_atras_hash=#ficha / r1_adelante_vuelve_ee2=1 / r1_adelante_y=0 / r1_panorama_al_final=1 / r2_eligio=1
obtenido: r0_ficha_arriba=1 / r0_atras_panorama_en_su_posicion=1 / r1_eligio=1 / r1_cambio_ee=1 / r1_entradas_nuevas=1 / r1_hash=#ficha / r1_y_tras_elegir=0 / r1_estado_con_ee=1 / r1_atras_vuelve_ee1=1 / r1_atras_y_repuesta=1 / r1_atras_hash=#ficha / r1_adelante_vuelve_ee2=1 / r1_adelante_y=0 / r1_panorama_al_final=1 / r2_eligio=1
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_paso_b.sh`
esperado: r2_ficha_abierta=1 / r2_entradas_nuevas=1 / r2_atras_invitacion=1 / r3_eligio=1 / r3_entradas_nuevas=0 / r4_otro_nivel=1 / r4_eligio=1 / r4_atras_vuelve_ee=1 / r4_nivel_repuesto=1 / r4_vista_repuesta=1 / r4_elegido_en_otra_vista=1 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0
obtenido: r2_ficha_abierta=1 / r2_entradas_nuevas=1 / r2_atras_invitacion=1 / r3_eligio=1 / r3_entradas_nuevas=0 / r4_otro_nivel=1 / r4_eligio=1 / r4_atras_vuelve_ee=1 / r4_nivel_repuesto=1 / r4_vista_repuesta=1 / r4_elegido_en_otra_vista=1 / excepciones=0 / errores_pagina=0 / peticiones_red=0 / codigo=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_alcance.sh`
esperado: encargo_md5=cb0fdc023b15b4a7ace6786a83c1c291 /  M docs/index.html
obtenido: encargo_md5=cb0fdc023b15b4a7ace6786a83c1c291 /  M docs/index.html
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_preparar.sh`
esperado: add=0 / docs/index.html
obtenido: add=0 / docs/index.html
commit T2: git commit -m "deploy(docs): cambiar de establecimiento en la ficha es un paso hacia adelante" -- docs/index.html 2>/dev/null
esperado: [main <hash>] deploy(docs): cambiar de establecimiento en la ficha es un paso hacia adelante
obtenido: [main 34e17bc] deploy(docs): cambiar de establecimiento en la ficha es un paso hacia adelante (1 file changed, 112 insertions(+), 34 deletions(-); commit=0) (escrito después: FASE T2)
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_alcance_post.sh`
esperado: status_fuera=0 / docs/index.html
obtenido: status_fuera=0 / docs/index.html
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_t2_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

**Estado:** completada (34e17bc).
**Commits:** deploy(docs): cambiar de establecimiento en la ficha es un paso hacia adelante (34e17bc), solo docs/index.html.
**Cambios sustantivos:** <PUB> copiado de <MOTOR> (md5 9287ca3fae1be021ed774b018e3f3fe5 en los dos; testigo fichaRbd 10).
**Verificación:** (a) iguales=0 y publicado_fichaRbd=10; (b) codigo=0, 0 [FALLA], 2 (= esperado), 1 el mismo archivo, todo cuadra; (c) codigo_node=0 y las 30 líneas de T1 (e) iguales, en el mismo orden.
**Alcance:** encargo_md5 igual (regla 11); antes del commit solo ` M docs/index.html`; después, status_fuera=0 y el commit con docs/index.html.
**Regresión:** el verificador sin argumentos sobre los dos motores (todo cuadra); R0 de <PASO> sobre <PUB> (r0_ficha_arriba=1, r0_atras_panorama_en_su_posicion=1).
**Subagentes:** 0.
**Bugs:** ninguno.
**Decisiones autónomas:** 50_t2_desplegar.sh imprime además los md5 de los dos motores después de la copia (§0.3 punto 6 lo pide; §5 T2 (a) no lo nombra), con su esperado como (md5 se registra) / (el mismo md5); alternativa descartada: omitir los md5 y seguir solo §5; reversible (el criterio sigue siendo iguales=0 y publicado_fichaRbd=10).
**Errores propios:** ninguno.
**Defectos del encargo:** DE-02 (ambiguedad_interpretada): §0.3 punto 6 pide imprimir el md5 de los dos motores y §5 T2 (a) no lo incluye en el .sh ni en el criterio; se siguió §0.3.
**Fricciones de entorno:** ninguna.
**Intervenciones humanas:** ninguna.
**Dudas:** ninguna.

dato: fin 2026-12-17T11:22:19-03:00

### FASE R: auditoría y reparación

dato: inicio 2026-12-17T11:22:29-03:00

**Inventario de afirmaciones auditables** (derivado del log, antes de auditar):

- R-01 T1 (a): <TPL> instalada con el md5 del anexo, 81fb4b42d276b440e9ad3f3410a0da10.
- R-02 T1 (a): numstat de <TPL> 36 7.
- R-03 T1 (c): testigo fichaRbd 10 en <MOTOR> del commit de T1.
- R-04 T1 (c): testigo fichaRbd 0 en <PUB> de hash_inicial (el motor de antes).
- R-05 T2 (a): <PUB> en HEAD igual a <MOTOR> (md5 9287ca3fae1be021ed774b018e3f3fe5).
- R-06 T2 (a): testigo fichaRbd 10 en <PUB> de HEAD.
- R-07 T1 (d) y T2 (b): el verificador da todo cuadra y el hash §8.2 (= esperado) (el payload no cambió).
- R-08 T1 (e) y T2 (c): las 30 líneas de <PASO> en lo esperado sobre el motor nuevo (se citan, no se corre otra vez).
- R-09 T1 (b): paso 35 con codigo=0, 0 errores, avisos_no_entorno=0, 0 líneas RBD con número y 32 RBD <omitido>.
- R-10 🔒1 sin push ni fetch.
- R-11 🔒2 solo cambian los archivos de <CAMBIAN>.
- R-12 🔒3 el payload no cambia.
- R-13 🔒4 datos versionados 73.
- R-14 🔒5 los instrumentos del kit no cambian.
- R-15 🔒6 sin atribución; una línea por commit; sin cuatro dígitos en el asunto.
- R-16 🔒7 los anexos depositados no cambian.
- R-17 🔒8 el expediente sin rutas absolutas, RUT ni identidad.
- R-18 Alcance global: git diff hash_inicial..HEAD con las tres rutas; árbol sin otra cosa que el log y los anexos; encargo_md5 igual.
- R-19 Scripts citados en el log existen (faltantes=0).
- R-20 Control positivo: gancho (punta 0, calibración 1), calibración de <PASO> en F11 (criterios nuevos en 0 sobre el motor de antes), testigo 0 de R-04 y 🔒8 sobre un caso plantado (1 y 1).
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_t1.sh`
esperado: t1=576f886 / tpl_md5=81fb4b42d276b440e9ad3f3410a0da10 / 36 7 30_procesamiento/35_motor_template.html / (se registra) 40_salidas/motor_idps.html / motor_t1_fichaRbd=10 / inicial_publicado_fichaRbd=0
obtenido: t1=576f886 / tpl_md5=81fb4b42d276b440e9ad3f3410a0da10 / 36 7 30_procesamiento/35_motor_template.html / 112 34 40_salidas/motor_idps.html / motor_t1_fichaRbd=10 / inicial_publicado_fichaRbd=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_t2.sh`
esperado: pub_head_igual_motor=1 / pub_head_fichaRbd=10
obtenido: pub_head_igual_motor=1 / pub_head_fichaRbd=10
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_verificar.sh`
esperado: codigo=0 / 0 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_invariantes_a.sh`
esperado: == candado1 / 09c3e27 / 3 / 09c3e27 / 0 / == candado2 / 0 / 0 / == candado3 / 2 / 0 / == candado4 / 73 / == candado5 / medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654
obtenido: == candado1 / 09c3e27 / 3 / 09c3e27 / 0 / == candado2 / 0 / 0 / == candado3 / 2 / 0 / == candado4 / 73 / == candado5 / medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_invariantes_b.sh`
esperado: 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=e1a42bf / == candado6 / 0 / 0 / 0 / 0 / == candado7 / anexos_iguales=0 / == candado8 / 0 / 0 / 0
obtenido: 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / 10_locale.R dc900c1b0d2d252c9e5730875be5d632 fef0ed3ca3006d3a46386e68a053693e5743d20e / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=e1a42bf / == candado6 / 0 / 0 / 0 / 0 / == candado7 / anexos_iguales=0 / == candado8 / 0 / 0 / 0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_alcance.sh`
esperado: 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / docs/index.html / status_resto=0 / encargo_md5=cb0fdc023b15b4a7ace6786a83c1c291
obtenido: 30_procesamiento/35_motor_template.html / 40_salidas/motor_idps.html / docs/index.html / status_resto=0 / encargo_md5=cb0fdc023b15b4a7ace6786a83c1c291
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_scripts_citados.sh`
esperado: citados=(se registra) / faltantes=0
obtenido: citados=48 / faltantes=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_prepush.sh`
esperado: 0 / 1
obtenido: 0 / 1
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_plantado.sh`
esperado: 1 / 1
obtenido: 1 / 1
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_vaciar.sh`
esperado: vaciado
obtenido: vaciado
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_r_paso35.sh`
esperado: omitidos=32 / rbd_numero=0 / errores=0
obtenido: omitidos=32 / rbd_numero=0 / errores=0

**Tabla de auditoría:**

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | <TPL> con el md5 del anexo | 50_r_t1.sh: git show <hash de T1>:<TPL> \| md5sum | 81fb4b42d276b440e9ad3f3410a0da10 | 81fb4b42d276b440e9ad3f3410a0da10 | ninguna | ninguna | 576f886 | no aplica |
| R-02 | numstat de <TPL> 36 7 | 50_r_t1.sh: git show --numstat --format= <hash de T1> | 36 7 | 36 7 (y 112 34 de <MOTOR>, dato) | ninguna | ninguna | 576f886 | no aplica |
| R-03 | testigo 10 en <MOTOR> de T1 | 50_r_t1.sh: git show <hash de T1>:<MOTOR> \| grep -o fichaRbd \| wc -l | 10 | 10 | ninguna | ninguna | 576f886 | no aplica |
| R-04 | testigo 0 en <PUB> de hash_inicial | 50_r_t1.sh: git show f70d69f:<PUB> \| grep -o fichaRbd \| wc -l | 0 | 0 | ninguna | ninguna | f70d69f | no aplica |
| R-05 | <PUB> en HEAD igual a <MOTOR> | 50_r_t2.sh: md5 de git show HEAD:<PUB> frente a md5 de <MOTOR> | pub_head_igual_motor=1 | pub_head_igual_motor=1 | ninguna | ninguna | 34e17bc | no aplica |
| R-06 | testigo 10 en <PUB> de HEAD | 50_r_t2.sh: git show HEAD:<PUB> \| grep -o fichaRbd \| wc -l | 10 | 10 | ninguna | ninguna | 34e17bc | no aplica |
| R-07 | el payload no cambió (verificador) | 50_r_verificar.sh: Rscript tests/verificar_motor.R sin argumentos | codigo=0 / 0 / todo cuadra | codigo=0 / 0 / todo cuadra | ninguna | ninguna | 34e17bc | no aplica |
| R-08 | las 30 líneas de <PASO> en T1 (e) y T2 (c) | citado de T1 (e) y T2 (c): FASE R no corre <PASO> (§6 pasos 2 y 9) | las 30 líneas | las 30 líneas, dos veces | ninguna | citado | 576f886, 34e17bc | no aplica |
| R-09 | paso 35 sin errores ni RBD con número | 50_r_paso35.sh: awk sobre 50_t1_paso35.txt | omitidos=32 / rbd_numero=0 / errores=0 | omitidos=32 / rbd_numero=0 / errores=0 | ninguna | ninguna | 576f886 | no aplica |
| R-10 | 🔒1 | 50_r_invariantes.sh, candado1 | 09c3e27 / 3 / 09c3e27 / 0 | 09c3e27 / 3 / 09c3e27 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-11 | 🔒2 | 50_r_invariantes.sh, candado2 | 0 / 0 | 0 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-12 | 🔒3 | 50_r_invariantes.sh, candado3 | 2 / 0 | 2 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-13 | 🔒4 | 50_r_invariantes.sh, candado4 | 73 | 73 | ninguna | ninguna | no aplica | no aplica |
| R-14 | 🔒5 | 50_r_invariantes.sh, candado5 (50_f0_h2.sh) | los 7 valores de H2 | iguales a H2 | ninguna | ninguna | no aplica | no aplica |
| R-15 | 🔒6 | 50_r_invariantes.sh, candado6 | 0 / 0 / 0 / 0 | 0 / 0 / 0 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-16 | 🔒7 | 50_r_invariantes.sh, candado7 (50_r_anexos.sh) | anexos_iguales=0 | anexos_iguales=0 | ninguna | ninguna | no aplica | no aplica |
| R-17 | 🔒8 | 50_r_invariantes.sh, candado8 (50_r_privacidad.sh) | 0 / 0 / 0 | 0 / 0 / 0 | ninguna | ninguna | no aplica | no aplica |
| R-18 | alcance global | 50_r_alcance.sh | las tres rutas / status_resto=0 / encargo_md5 igual | las tres rutas / status_resto=0 / encargo_md5 igual | ninguna | ninguna | no aplica | no aplica |
| R-19 | scripts citados existen | 50_r_scripts_citados.sh | faltantes=0 | citados=48 / faltantes=0 | ninguna | ninguna | no aplica | no aplica |
| R-20 | control positivo | 50_r_prepush.sh; 50_r_plantado.sh; 50_r_vaciar.sh; F11 y R-04 citados | 0 / 1; 1 / 1; vaciado | 0 / 1; 1 / 1; vaciado | ninguna | ninguna | no aplica | no aplica |

**Control positivo:** el gancho pre-push da 0 en la punta y 1 con un .parquet plantado (calibración); la calibración de <PASO> en F11 dio en 0 los criterios nuevos (r1_entradas_nuevas, r1_estado_con_ee, r1_atras_vuelve_ee1, r2_entradas_nuevas, r4_nivel_repuesto, r4_vista_repuesta) sobre el motor de antes, y en 1 sobre el nuevo (T1 (e), T2 (c)); el testigo fichaRbd da 0 en <PUB> de hash_inicial (R-04) y 10 en el nuevo; el 🔒8 dispara 1 y 1 sobre el caso plantado, y el archivo quedó vaciado antes del paso 7. Con eso se declara: 0 hallazgos.

**Veredicto global:** APROBADO.

**Estado:** completada.
**Commits:** ninguno.
**Subagentes:** 0.
**Bugs:** ninguno.
**Decisiones autónomas:** R-09 (paso 35) se re-derivó con awk sobre la salida guardada, no con otra corrida del paso 35 (prohibida, §6 paso 9); alternativa descartada: dejarlo solo citado; reversible.
**Errores propios:** ninguno.
**Defectos del encargo:** ninguno.
**Fricciones de entorno:** ninguna.
**Intervenciones humanas:** ninguna.
**Dudas:** ninguna.

dato: fin 2026-12-17T11:25:10-03:00
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_arbol.sh`
esperado: status_resto=0 / hash_final=34e17bc
obtenido: status_resto=0 / hash_final=34e17bc

## Cierre

1. Resumen de la sesión

T1 instaló la plantilla nueva del anexo (md5 81fb4b42d276b440e9ad3f3410a0da10, numstat 36 7), regeneró <MOTOR> con el paso 35 (codigo=0, sin errores, avisos_no_entorno=0, 32 RBD <omitido>), y <PASO> en Chrome sin cabeza dio las 30 líneas esperadas: cambiar de establecimiento en la ficha crea una entrada nueva con #ficha y sube a y=0; Atrás repone el establecimiento anterior con su nivel, su vista y su posición; Adelante vuelve al elegido; elegir el mismo no crea entrada; R0 (s34b) sigue igual. El verificador dio todo cuadra con el hash §8.2 (= esperado): el payload no cambió. T2 desplegó <MOTOR> en <PUB> (md5 iguales) y repitió el verificador sobre los dos motores y <PASO> sobre <PUB>, con los mismos resultados. FASE R: 20 afirmaciones re-derivadas, 8/8 invariantes PASA, 0 hallazgos, APROBADO. Sin push.

2. Inventario de commits

- FASE 0: f70d69f docs(encargo): ficha_paso_adelante
- FASE T1: 576f886 feat(motor): cambiar de establecimiento en la ficha es un paso hacia adelante
- FASE T2: 34e17bc deploy(docs): cambiar de establecimiento en la ficha es un paso hacia adelante
- FASE L: docs(log): ficha_paso_adelante (su hash va al reporte)

3. Tabla de auditoría (FASE R) y veredicto

La tabla está en la sección de FASE R (R-01 a R-20, todas con severidad ninguna). Veredicto: APROBADO; hallazgos B/R/A = 0/0/0.

4. Verificación de invariantes

- 🔒1 Sin push ni fetch: PASA (09c3e27 / 3 / 09c3e27 / 0, iguales a H0 y H12).
- 🔒2 Solo cambian los archivos de <CAMBIAN>: PASA (0 / 0).
- 🔒3 El payload no cambia: PASA (2 líneas (= esperado) en 50_t2_verificar.txt / 0 rutas de tests/, 40_salidas/intermedios/ y 20_insumos/).
- 🔒4 Datos versionados: PASA (73, igual a H8).
- 🔒5 Instrumentos del kit: PASA (md5 y blobs de medir.R, sonda_entorno.R, 98_indexar_encargos.R y 10_locale.R, md5 del gancho, kit_modificados_total=0 y kit_head=e1a42bf, iguales a H2).
- 🔒6 Sin atribución: PASA (0 / 0 / 0 / 0).
- 🔒7 Anexos depositados: PASA (anexos_iguales=0).
- 🔒8 Expediente sin rutas absolutas, RUT ni identidad: PASA (0 / 0 / 0; calibración 1 / 1 sobre el caso plantado).

5. Decisiones del usuario registradas

Ninguna (ninguna prevista).

6. Estado de cifras y datos críticos

- md5 en HEAD: <TPL> 81fb4b42d276b440e9ad3f3410a0da10; <MOTOR> 9287ca3fae1be021ed774b018e3f3fe5; <PUB> 9287ca3fae1be021ed774b018e3f3fe5.
- Testigo fichaRbd: antes 0 en <PUB> (hash_inicial), después 10 en <MOTOR> y en <PUB>.
- Verificador: la línea del hash §8.2 con (= esperado) 1 vez en T1 (sobre <MOTOR>) y 2 veces en T2 (sobre los dos), todo cuadra en los dos.
- <PASO>: F11 sobre el motor de antes, los criterios nuevos en 0 y R0 en 1 (codigo=0, peticiones_red=0); T1 (e) sobre <MOTOR> y T2 (c) sobre <PUB>, las 30 líneas esperadas (excepciones=0, errores_pagina=0, peticiones_red=0, codigo=0). Datos que no mide medir.R (de 50_t1_paso.txt y 50_t2_paso.txt): navegador=chrome y r1_y_dejada=800 en las dos corridas (previsto 800).

7. Dudas y pendientes consolidados

- pendiente: compuerta visual del titular: abrir docs/index.html en su navegador y equipo, cambiar de establecimiento con el buscador de la ficha (también con otro nivel y la vista histórica), probar Atrás y Adelante, y recargar en #ficha (abre arriba y sin selección).
- pendiente: push del titular después de la compuerta visual (main queda por delante de origin/main).
- pendiente: prueba en Safari de iPhone (exclusión de §11; próximo paso de ESTADO.md).

8. Registro de errores

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| DE-01 | encargo | premisa_refutada | FASE -1 | §1 Node y Chrome: node 26.5.0 fijado en el repositorio vecino, versión del PATH como hipótesis | node_version midió 26.13.0 (node_ok=1) | que la versión del PATH de Git Bash puede diferir de la fijada en el repositorio vecino | ninguno | no_detectable | otro | F11 (a) | ninguna |
| DE-02 | encargo | ambiguedad_interpretada | FASE T2 | §0.3 punto 6: el .sh imprime después el md5 de los dos | §5 T2 (a) no nombra los md5 en el .sh ni en su criterio; se siguió §0.3 con un esperado de marcador para los md5 | T2 (a) con las líneas de md5 y su esperado | ninguno | conformidad | otro | T2 (a) | que §5 transcriba completa la forma de §0.3 |
| DP-01 | protocolo | costo_desproporcionado | FASE -1 | §0.1: cada esperado del pre-registro en una edición distinta y anterior | 18 ediciones del pre-registro en tandas separadas; ningún valor de criterio distinto de lo esperado en esta corrida (la regla no evitó un riesgo real esta vez) | no aplica | llamadas_extra 16 | no_aplica | otro | pre-registro de FASE -1 | agrupar en una edición los esperados de formas (dato) contiguas |
| DP-02 | protocolo | costo_desproporcionado | FASE 0 a FASE R | §0.1: medir.R escribe el obtenido solo en el log | medir.R imprime a la terminal solo rc y coincide; para leer el obtenido de las mediciones (dato) o con marcador hizo falta una lectura extra del log cada vez | no aplica | llamadas_extra 9 | no_aplica | otro | coincide: no en una medición (dato) | que medir.R imprima también el obtenido a la terminal |

9. Notas para el revisor

- La medición de FASE L paso 1 (50_l_arbol.sh) quedó justo antes de este encabezado, porque medir.R agrega al final del log.
- <PASO> corrió dos veces sobre motores distintos (T1 (e) sobre <MOTOR>, T2 (c) sobre <PUB>) y una vez en F11 sobre el motor de antes; ninguna corrida se repitió.
- Los esperados (se registra) de H2, H7, T1 (b) y R-02 son mediciones (dato); sus valores coinciden con los previstos de §1 y §5.

10. Estado de cierre

T1 y T2 completadas y commiteadas (576f886 y 34e17bc) sobre docs(encargo) f70d69f; el log y <EXP>/anexos/ viajan en docs(log). Nada publicado: sin push; la punta queda por delante de origin/main. Queda al titular: la compuerta visual y el push.

11. Calidad del encargo

Ver las filas de origen encargo del punto 8 (DE-01, DE-02).

12. Fricciones de entorno

Ninguna fila de origen entorno en el punto 8.

13. Intervenciones y tiempos

- intervencion: sesión en modo auto; diálogos de permisos de FASE -1, si los hubo, atendidos por el titular (conteo no observable)
- inicio 2026-12-17T11:15:11-03:00; fin 2026-12-17T11:26:07-03:00; duración de la ficha 11 min.
- Suma de las duraciones de las fases: FASE -1 2,4 min; FASE 0 3,1 min; FASE T1 2,2 min; FASE T2 1,6 min; FASE R 2,7 min; total 11,9 min (12).
- Compactaciones de contexto: ninguna.
dato: reemplazos de privacidad (§0.3 punto 10): ninguno (escrito después: FASE L)
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_indexador_existe.sh`
esperado: indexador=0
obtenido: indexador=0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_validar.sh`
esperado: 0
obtenido: 0
medir: `bash 50_documentacion/encargos/202612/20261217_ficha_paso_adelante/anexos/trabajo/50_l_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0
dato: ls -ln <EXP>/50_log.md && wc -l <EXP>/50_log.md (antes de esta edición): -rw-r--r-- 1 197609 197121 46364 Dec 17 11:27 y 517 líneas (escrito después: FASE L)
dato: 50_l_archivo.sh: primera=--- / termina_en_salto=1 / fases=5 / esperados=69 / faltantes_esperado=0 / obtenidos=69 / bloque_j=1 / j_sin_rellenar=0 (escrito después: FASE L)
dato: medir.R --revisar sobre el log: esperado: 69 \| medidos: 48 \| sin_medir: 21 \| escrito_despues: 11 \| obtenido: 69 (código 1 por sin_medir); los 21 sin medir son las 18 formas de FASE -1 copiadas del pre-registro y los 3 commits, las excepciones que este encargo declara: ninguna fila ejecucion (escrito después: FASE L)
dato: segunda validación de la ficha en <TRABAJO>/50_l_indexar_validar_paso7.txt, su código va al reporte (escrito después: FASE L)
