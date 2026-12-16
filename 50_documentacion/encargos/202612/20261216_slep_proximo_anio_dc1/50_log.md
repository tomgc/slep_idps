---
expediente: 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1
repo: slep_idps
protocolo: "v1.16"
encargo_md5: "85ebf805a6b52a0353d47ba92ffc0bff"
origen: 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro
inicio: 2026-12-16T13:52:07-03:00
fin: 2026-12-16T14:06:07-03:00
hash_inicial: "b9eac0a"
hash_final: "8d75fa5"
auditoria_redaccion: {nivel: 3, puntaje: 7, rondas: 3, bloquea: 3, corregir: 14, menor: 35, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 3, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO", bloquea: 0, repara: 0, advierte: 0, reparados: 0}
invariantes: {pasa: 9, total: 9}
errores_por_origen: {ejecucion: 3, encargo: 0, protocolo: 2, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 1
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: C-COD, modelo: claude-opus-5-5, esfuerzo: high, orquestacion: secuencial}
tiempos: {estimacion_min: no_medible, duracion_min: 14, espera_humana_min: no_medible, duracion_activa_min: 15, desvio_estimacion: no_medible}
push: "no"
---

# Log · SLEP que asumen el año siguiente en el filtro SLEP del motor

- **Meta:** relanzar con la regla de cartera D-C1 (año de agno_mes_traspaso_educ) el filtro SLEP del motor IDPS para que muestre, con sus comunas, a los 9 SLEP que asumen en 2027, con el directorio de SLEP por comuna como fuente y las cifras publicadas idénticas; sin push.
- **Fecha:** 2026-12-16
- **Repo y rama:** slep_idps, main
- **EXPEDIENTE:** 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1
- **ORIGEN:** 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** sin base (n < 5)
- **Orquestación real:** modelo claude-opus-5-5 (F0); esfuerzo high, el declarado en EJECUCIÓN, no medible en la sesión porque el titular lanza con herdr (D-16); subagentes usados: 0, por contrato.
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 7: C1, C2, C4, C8)
- **Grafo:** T1 independiente; T2 requiere T1; T3 requiere T2.
- **Plan de concurrencia:** sin subagentes (0, por contrato).
- **ENTORNO:** Claude Code en la estación Windows del titular, lanzado desde PowerShell con el directorio en <REPO>; shell Git Bash; modo de permisos auto; red solo git ls-remote; sin instalaciones; R 4.5.2 antepuesto al PATH en el lanzamiento.
- **Topes de esfuerzo:** 3 intentos por bug; 2 ciclos de reparación en FASE R; 1 reintento por comando que falla por causa transitoria.

## J. Juicio

- Meta y resultado: SLEP que asumen en 2027 en el filtro SLEP del motor con la regla de cartera D-C1, el directorio de SLEP por comuna como fuente y las cifras publicadas idénticas, sin push → cumplida.
- Estado por tarea: T1 completada (sin commit) · T2 completada (d3670fa) · T3 completada (8d75fa5).
- Commits: 2 en b9eac0a..8d75fa5 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO; hallazgos B/R/A = 0/0/0; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 7); rondas 3; BLOQUEA/CORREGIR/MENOR = 3/14/35; MENOR abiertos 0.
- Invariantes: 9/9 PASA; FALLA: ninguno.
- Cifras críticas: intactas (evidencia: `<CMP_PAY>` de T2 (g) con `otras_claves_distintas=0`, `meta_igual_sin_fecha=1`, `estab_columnas_sin_slep_identicas=1`, `estab_slep_previo_cambiado=0` y `sleps_previos_intactos=1`; tres intermedios con los md5 de `HEAD` de partida).
- Decisiones autónomas de mayor riesgo: (1) el `esperado:` de T3 (a) escrito con el md5 del motor medido antes en la terminal, alternativa descartada un `.sh` que imprimiera solo `iguales=1`; (2) el chequeo de alcance con `encargo_md5=` primero, alternativa descartada la salida de `git status` primero, que empieza con espacio.
- Desviaciones respecto del encargo: en la copia de F3 al log, las dos líneas del bloque de código van con un espacio inicial; el alcance de T1, T2 y T3 imprime `encargo_md5=` antes del estado, y `50_t2_alcance_post.sh` y `50_t3_alcance_post.sh` imprimen además `status_fuera=`.
- Calidad del encargo: 0 defectos; escapo_a: ninguno.
- Dudas abiertas: 0.
- Errores propios: 3 registrados (4.1); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: (1) la compuerta visual del filtro SLEP (los SLEP de 2027 con sus comunas, y los actuales iguales), que ninguna medición de este encargo reemplaza; (2) que los esperados del payload los fijó una corrida del contenedor de la sesión redactora con un sustituto de `arrow` (la estación los reprodujo con `arrow` real).
- No publicado / queda al usuario: push retenido hasta la compuerta visual; borrar el listado del disco; alinear `slep_categoria_desempeno` a D-C1 antes de publicar.
- Ejecución: celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:14 (ficha; activa 15); compactaciones de contexto 0.

## Registro por fase

### FASE -1: permisos ejercidos

lecturas previas: ninguna

Excepción declarada: la llamada del testigo, la de las rutas y el testigo de permisos se registran después de correrlos (escrito después: arranque), como fija §0.1 del encargo.

testigo (escrito después: arranque): `bash -c 'B="$(basename "$(pwd -P)")"; if [ "$(cygpath -m "$(pwd -P)")" = "$(git rev-parse --show-toplevel)" ] && [ "$B" = slep_idps ]; then mkdir -p 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo && echo "$B"; else echo "detenido:$B"; fi'` (con el envoltorio `bash -c`)
esperado: slep_idps
obtenido: slep_idps

rutas (escrito después: arranque): `bash -c 'cygpath -m "$(pwd -P)"'`
esperado: una ruta impresa a la terminal
obtenido: ruta impresa a la terminal (no se transcribe)

testigo de permisos (escrito después: arranque): `<TRABAJO>/50_testigo.txt` escrito con `testigo`, leído y editado a `testigo editado`
esperado: escrito, leído y editado sin diálogo pendiente
obtenido: escrito, leído y editado sin diálogo pendiente

Copia de `<TRABAJO>/50_preregistro.txt`:

dato: inicio 2026-12-16T13:49:21-03:00

paso 1, anexos: `bash <TRABAJO>/50_fm1_anexos.sh` a `<TRABAJO>/50_fm1_anexos.txt`, leído con la herramienta de lectura
esperado: las 9 lineas de 4bis con sus md5, ninguna otra linea
obtenido: 9 lineas en 50_fm1_anexos.txt, las 9 de 4bis con sus md5, ninguna otra linea

F0, modelo (dato): modelo que la sesión declara para sí
esperado: claude-opus-5-5
obtenido: claude-opus-5-5 (declarado por la sesion en su contexto de sistema)

F1, shell (criterio): `bash -c 'uname -s | grep -c MINGW'`
esperado: 1
obtenido: 1

F2, R en una línea y su versión (criterio): `bash -c 'Rscript --no-init-file -e "cat(1 + 1, R.version[[\"minor\"]])" 2>/dev/null | tail -1'`
esperado: 2 5.2
obtenido: 2 5.2

F3, `medir.R` en la estación (dato, tres mediciones): `medir.R` con el log de prueba `<TRABAJO>/50_fm1_medir_log.md`; las tres últimas líneas del log de prueba; `medir.R --revisar`
esperado: rc 0 y coincide: si a la terminal; medir: / esperado: a-b / obtenido: a-b; esperado: 1 | medidos: 1 | sin_medir: 0 | escrito_despues: 0 | obtenido: 1
obtenido: rc 0 y coincide: si; las tres ultimas lineas del log de prueba (leidas con la herramienta de lectura) en el bloque siguiente; revisar: esperado: 1 | medidos: 1 | sin_medir: 0 | escrito_despues: 0 | obtenido: 1

```text
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_fm1_medir.sh`
 esperado: a-b
 obtenido: a-b
```

(En el bloque, las dos últimas líneas van con un espacio inicial para que no se cuenten como líneas del log; en el log de prueba empiezan en la columna 1.)

F4, `Rscript` con `renv`, la guarda y los paquetes (dato): `bash <TRABAJO>/50_fm1_rscript.sh`
esperado: fm1_paquetes=14
obtenido: fm1_paquetes=14

F5, copia de instalación en seco (criterio): `cp --` del anexo `50_0_entorno_esperado.txt` a `<TRABAJO>/50_fm1_cp.txt` y su md5
esperado: d61ecdede7a7ab5109ce6ba82c9b62d4
obtenido: d61ecdede7a7ab5109ce6ba82c9b62d4

F6, `checkout --` sin efecto (criterio): `touch` y `git -c core.autocrlf=false checkout --` sobre `30_procesamiento/35_generar_motor_html.R`, con su md5 igual al de `HEAD`
esperado: fm1_checkout=0 md5_despues=d5945b11f47555b641d31783df7e83bb
obtenido: fm1_checkout=0 md5_despues=d5945b11f47555b641d31783df7e83bb

F7a, gancho en seco, calibración con un `.parquet` plantado (dato), salida a `<TRABAJO>/50_fm1_prepush_calibracion.txt`
esperado: 1
obtenido: 1

F7b, gancho en seco, punta (dato), salida a `<TRABAJO>/50_fm1_prepush.txt`
esperado: 0
obtenido: 0

F8, indexador en seco sobre este encargo (dato): `bash <TRABAJO>/50_fm1_indexador.sh`
esperado: 0
obtenido: 0

F9, red de git (dato): `bash -c 'set -o pipefail; GIT_TERMINAL_PROMPT=0 git ls-remote origin refs/heads/main | cut -c1-7; echo $?'`
esperado: 731b793 / 0
obtenido: 731b793 / 0

F10, entorno (criterio en las claves de la regla 3): `bash <TRABAJO>/50_fm1_entorno.sh`
esperado: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: (se registra) / comparadas: 10 , difieren: 0
obtenido: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / comparadas: 10 , difieren: 0

F11, los dos `sed -i` en seco (criterio): `bash <TRABAJO>/50_fm1_sed.sh`
esperado: 0 / 1
obtenido: 0 / 1

dato: fin 2026-12-16T13:52:01-03:00

Estado: completada (todas las formas en lo esperado; ninguna detención)
Fricciones de entorno: ninguna
Dudas: ninguna

### FASE 0: log, punto de retorno e hipótesis

dato: inicio 2026-12-16T13:52:07-03:00
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h0.sh`
esperado: rama=main / head=75017f7 / origin_main=731b793 / head_es_descendiente=0 / origin_reflog=(se registra) / adelante=2 / stash=0
obtenido: rama=main / head=75017f7 / origin_main=731b793 / head_es_descendiente=0 / origin_reflog=2 / adelante=2 / stash=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h1.sh`
esperado: en_expediente=10 /  M 30_procesamiento/33_construir_catalogos.R /  M 40_salidas/intermedios/catalogo_idps.parquet /  M 40_salidas/intermedios/comunas_chile.parquet /  M 40_salidas/intermedios/establecimientos_chile.parquet /  M 40_salidas/intermedios/sleps_chile.parquet /  M 50_documentacion/suite/documentar.R /  M tests/verificar_motor.R / ?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_evaluacion.md
obtenido: en_expediente=10 /  M 30_procesamiento/33_construir_catalogos.R /  M 40_salidas/intermedios/catalogo_idps.parquet /  M 40_salidas/intermedios/comunas_chile.parquet /  M 40_salidas/intermedios/establecimientos_chile.parquet /  M 40_salidas/intermedios/sleps_chile.parquet /  M 50_documentacion/suite/documentar.R /  M tests/verificar_motor.R / ?? 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_evaluacion.md
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h2.sh`
esperado: medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / pre-push (se registra) / kit_modificados_total=0 / kit_head=70c054e
obtenido: medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=70c054e
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h10.sh`
esperado: maquina: estacion_windows / sesion_abierta: true
obtenido: maquina: estacion_windows / sesion_abierta: true

dato: encargo_md5 85ebf805a6b52a0353d47ba92ffc0bff (paso 3; a la ficha, con auditoria_redaccion del anexo: rondas 3, BLOQUEA/CORREGIR/MENOR = 3/14/35 sumando las tres rondas, MENOR abiertos 0)

Commit `docs(evaluacion)` (paso 4): `git add -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_evaluacion.md`, `git diff --cached --name-only` y `git commit -m "docs(evaluacion): slep_proximo_anio_filtro" -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_filtro/50_evaluacion.md`
esperado: [main <hash>] docs(evaluacion): slep_proximo_anio_filtro
obtenido: [main ce9e90a] docs(evaluacion): slep_proximo_anio_filtro (escrito después: FASE 0; código 0, hash de git rev-parse --short HEAD)

Commit `docs(encargo)` (paso 4): `git add -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_encargo.md`, `git diff --cached --name-only` y `git commit -m "docs(encargo): slep_proximo_anio_dc1" -- 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/50_encargo.md`
esperado: [main <hash>] docs(encargo): slep_proximo_anio_dc1
obtenido: [main b9eac0a] docs(encargo): slep_proximo_anio_dc1 (escrito después: FASE 0; código 0, hash de git rev-parse --short HEAD)

dato: hash_inicial b9eac0a
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h3.sh`
esperado: r_una_linea=2 / r_version=(se registra) / paquetes_ok=1
obtenido: r_una_linea=2 / r_version=R version 4.5.2 (2025-10-31 ucrt) / paquetes_ok=1
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h4.sh`
esperado: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: (se registra) / comparadas: 10 , difieren: 0
obtenido: codigo=0 / var.HERRAMIENTAS_DEV_PATH: valida / var.CLAUDE_CODE_EFFORT_LEVEL: ausente / var.CLAUDE_CODE_SUBAGENT_MODEL: ausente / comparadas: 10 , difieren: 0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h5.sh`
esperado: 30_procesamiento/33_construir_catalogos.R 6f2451fbf357475efe557500716e301d 98a090d451865a0d7aae9dae4bf82cac / tests/verificar_motor.R e236ee855df60da08de79297d65aee82 acc14004a1b65329b964c182a5281ea4 / 50_documentacion/suite/documentar.R 44f5f86ca34216930865d8c97fb9fde4 1bc88ed0d670e32a95fd6e73986a0a15 / 20_insumos/auxiliares/listado_slep_2026.xlsx daf94e503d32a5e7f9cd361c9e0f1cc7 daf94e503d32a5e7f9cd361c9e0f1cc7 / 40_salidas/intermedios/sleps_chile.parquet 03114a3f90be6a0fe54722a7c32f1c78 6576a3c2cde4c10920b3a3e7d8114350 / 40_salidas/intermedios/comunas_chile.parquet addd251f2e2e6ee2fd9c1360cf73d4bc e365873904a205a1499447521fb4ee03 / 40_salidas/intermedios/establecimientos_chile.parquet 582320ff7b86ce7b944a9527fdde67c9 84e476337e56cc7423ded97e7de2a948 / 40_salidas/intermedios/catalogo_idps.parquet 08efce089dead7752369c598b3491c55 75d3d256bf6406c5ddea794bebc72437 / 40_salidas/motor_idps.html c1cd87cb6afb8fd92289e02839479170 c1cd87cb6afb8fd92289e02839479170 / docs/index.html c1cd87cb6afb8fd92289e02839479170 c1cd87cb6afb8fd92289e02839479170 / xlsx_md5=52602cd9bc9b5acddeffe8c02589e6f7 / xlsx_versionado=1 / xlsx_ignorado=0
obtenido: 30_procesamiento/33_construir_catalogos.R 6f2451fbf357475efe557500716e301d 98a090d451865a0d7aae9dae4bf82cac / tests/verificar_motor.R e236ee855df60da08de79297d65aee82 acc14004a1b65329b964c182a5281ea4 / 50_documentacion/suite/documentar.R 44f5f86ca34216930865d8c97fb9fde4 1bc88ed0d670e32a95fd6e73986a0a15 / 20_insumos/auxiliares/listado_slep_2026.xlsx daf94e503d32a5e7f9cd361c9e0f1cc7 daf94e503d32a5e7f9cd361c9e0f1cc7 / 40_salidas/intermedios/sleps_chile.parquet 03114a3f90be6a0fe54722a7c32f1c78 6576a3c2cde4c10920b3a3e7d8114350 / 40_salidas/intermedios/comunas_chile.parquet addd251f2e2e6ee2fd9c1360cf73d4bc e365873904a205a1499447521fb4ee03 / 40_salidas/intermedios/establecimientos_chile.parquet 582320ff7b86ce7b944a9527fdde67c9 84e476337e56cc7423ded97e7de2a948 / 40_salidas/intermedios/catalogo_idps.parquet 08efce089dead7752369c598b3491c55 75d3d256bf6406c5ddea794bebc72437 / 40_salidas/motor_idps.html c1cd87cb6afb8fd92289e02839479170 c1cd87cb6afb8fd92289e02839479170 / docs/index.html c1cd87cb6afb8fd92289e02839479170 c1cd87cb6afb8fd92289e02839479170 / xlsx_md5=52602cd9bc9b5acddeffe8c02589e6f7 / xlsx_versionado=1 / xlsx_ignorado=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h6.sh`
esperado: babel indice=0 blob_arbol=8830ea360e6bc7ec272015f86b113cda88f2765d blob_head=8830ea360e6bc7ec272015f86b113cda88f2765d cr=0 / d3 indice=0 blob_arbol=33bb880268a5403d6aa21a12389470cebd66e512 blob_head=33bb880268a5403d6aa21a12389470cebd66e512 cr=0 / pako indice=0 blob_arbol=2535eafcc30cfc6bf138e8861723cdb8fd491a80 blob_head=2535eafcc30cfc6bf138e8861723cdb8fd491a80 cr=0 / react-dom indice=0 blob_arbol=fb4e099c05623afac0779278631c0712676e2b65 blob_head=fb4e099c05623afac0779278631c0712676e2b65 cr=0 / react indice=0 blob_arbol=9f467cace439d574903ae9d7aa6ef1068552c2f6 blob_head=9f467cace439d574903ae9d7aa6ef1068552c2f6 cr=0
obtenido: babel indice=0 blob_arbol=8830ea360e6bc7ec272015f86b113cda88f2765d blob_head=8830ea360e6bc7ec272015f86b113cda88f2765d cr=0 / d3 indice=0 blob_arbol=33bb880268a5403d6aa21a12389470cebd66e512 blob_head=33bb880268a5403d6aa21a12389470cebd66e512 cr=0 / pako indice=0 blob_arbol=2535eafcc30cfc6bf138e8861723cdb8fd491a80 blob_head=2535eafcc30cfc6bf138e8861723cdb8fd491a80 cr=0 / react-dom indice=0 blob_arbol=fb4e099c05623afac0779278631c0712676e2b65 blob_head=fb4e099c05623afac0779278631c0712676e2b65 cr=0 / react indice=0 blob_arbol=9f467cace439d574903ae9d7aa6ef1068552c2f6 blob_head=9f467cace439d574903ae9d7aa6ef1068552c2f6 cr=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h7.sh`
esperado: autocrlf=(se registra)
obtenido: autocrlf=false
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h8.sh`
esperado: datos_versionados=73
obtenido: datos_versionados=73
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h9.sh`
esperado: indexador=0 / gancho=0
obtenido: indexador=0 / gancho=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h11.sh`
esperado: control_dispara=1 / control_gemelo_en_falso=0 / hojas=1 / celdas_leidas=8746 / rut_celdas=0 / codigo=0
obtenido: control_dispara=1 / control_gemelo_en_falso=0 / hojas=1 / celdas_leidas=8746 / rut_celdas=0 / codigo=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h12.sh`
esperado: 731b793 / 0
obtenido: 731b793 / 0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h14.sh`
esperado: anio_sistema=2026
obtenido: anio_sistema=2026
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_f0_h13.sh`
esperado: codigo=0 / 0 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / verificar_motor: todo cuadra

Estado: completada (H0 a H14 en lo esperado; `medir.R` dice `coincide: no` solo en las mediciones con una clave `(se registra)`: H0 `origin_reflog=2`, el previsto; H2 gancho `c5b4842573081e2bf409cc78be72e5c7`; H3 `r_version=R version 4.5.2 (2025-10-31 ucrt)`; H4 `var.CLAUDE_CODE_SUBAGENT_MODEL: ausente`; H7 `autocrlf=false`, el previsto en §1)
Commits: `ce9e90a` docs(evaluacion): slep_proximo_anio_filtro; `b9eac0a` docs(encargo): slep_proximo_anio_dc1 (hash_inicial)
Cambios sustantivos: ninguno (solo mediciones y los dos commits del patrón)
Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de arriba
Alcance: solo `<EXP>/50_log.md` y `<TRABAJO>`, más los dos commits del patrón
Regresión: línea base H13 `verificar_motor: todo cuadra` (verificador de `HEAD` sobre `docs/index.html`)
Subagentes: 0
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios:
  - EP-01: en FASE -1 (F8), la escritura de `50_fm1_indexador.sh` y la edición del pre-registro con su `esperado:` fueron en el mismo mensaje, contra «cada llamada de FASE -1 va sola en su mensaje»; el `esperado:` quedó antes de la medición; sin efecto.
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna

dato: fin 2026-12-16T13:55:55-03:00

### FASE T1: Comprobación del fin de línea de las dependencias JavaScript

dato: inicio 2026-12-16T13:56:07-03:00
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t1_eol.sh`
esperado: iguales=5 / cr_total=0 / status_js=0
obtenido: iguales=5 / cr_total=0 / status_js=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t1_alcance.sh`
esperado: encargo_md5=85ebf805a6b52a0353d47ba92ffc0bff /  M 30_procesamiento/33_construir_catalogos.R /  M 40_salidas/intermedios/catalogo_idps.parquet /  M 40_salidas/intermedios/comunas_chile.parquet /  M 40_salidas/intermedios/establecimientos_chile.parquet /  M 40_salidas/intermedios/sleps_chile.parquet /  M 50_documentacion/suite/documentar.R /  M tests/verificar_motor.R
obtenido: encargo_md5=85ebf805a6b52a0353d47ba92ffc0bff /  M 30_procesamiento/33_construir_catalogos.R /  M 40_salidas/intermedios/catalogo_idps.parquet /  M 40_salidas/intermedios/comunas_chile.parquet /  M 40_salidas/intermedios/establecimientos_chile.parquet /  M 40_salidas/intermedios/sleps_chile.parquet /  M 50_documentacion/suite/documentar.R /  M tests/verificar_motor.R
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t1_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

Estado: completada (sin commit)
Commits: ninguno (solo mediciones; nada versionado cambia)
Cambios sustantivos: ninguno
Verificación: `50_t1_eol.sh` (criterio `iguales=5 / cr_total=0 / status_js=0`), `50_t1_alcance.sh` (las siete ` M` de H1 y el md5 del encargo) y `50_t1_privacidad.sh`, arriba con `medir:`, `esperado:` y `obtenido:`
Alcance: solo `<TRABAJO>/50_t1_*`; el árbol fuera del expediente trae solo el residuo declarado del origen (siete ` M`)
Regresión: no tocó código (lo sustituye la igualdad de blobs, `iguales=5`)
Subagentes: 0
Bugs: ninguno
Decisiones autónomas:
  - el chequeo de alcance imprime primero `encargo_md5=` y después las líneas de `git status`, para que la primera línea de la salida no empiece con espacio; reversible, no cambia ningún criterio.
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna

dato: fin 2026-12-16T13:56:38-03:00

### FASE T2: Insumo, regla nueva, catálogos y motor

dato: inicio 2026-12-16T13:56:49-03:00
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_instalar.sh`
esperado: 6f77bc90866652b12b69aa9c17529e70 / d7123555cf0c996f8f6de1ce0b885dff / 44f5f86ca34216930865d8c97fb9fde4 / 38 12 30_procesamiento/33_construir_catalogos.R / 1 1 50_documentacion/suite/documentar.R / 1 1 tests/verificar_motor.R
obtenido: 6f77bc90866652b12b69aa9c17529e70 / d7123555cf0c996f8f6de1ce0b885dff / 44f5f86ca34216930865d8c97fb9fde4 / 38 12 30_procesamiento/33_construir_catalogos.R / 1 1 50_documentacion/suite/documentar.R / 1 1 tests/verificar_motor.R
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_paso33.sh`
esperado: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=(se registra) / 0 / OK: 45 SLEPs, 3057 establecimientos
obtenido: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=1 / 0 / OK: 45 SLEPs, 3057 establecimientos
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_intermedios.sh`
esperado: comunas_chile_filas=345 / comunas_chile_contenido_igual=1 / comunas_chile_md5_igual=(se registra) / establecimientos_chile_filas=10945 / establecimientos_chile_contenido_igual=1 / establecimientos_chile_md5_igual=(se registra) / catalogo_idps_filas=30 / catalogo_idps_contenido_igual=1 / catalogo_idps_md5_igual=(se registra) / sleps_columnas_iguales=1 / sleps_filas_head=2337 / sleps_filas_arbol=3057 / sleps_filas_head_intactas=1 / sleps_filas_nuevas=720 / sleps_slep_nuevos=9 / sleps_comunas_nuevas=48 / sleps_anios_nuevos=2027 / sleps_con_dos_anios=0 / codigo=0
obtenido: comunas_chile_filas=345 / comunas_chile_contenido_igual=1 / comunas_chile_md5_igual=0 / establecimientos_chile_filas=10945 / establecimientos_chile_contenido_igual=1 / establecimientos_chile_md5_igual=0 / catalogo_idps_filas=30 / catalogo_idps_contenido_igual=1 / catalogo_idps_md5_igual=0 / sleps_columnas_iguales=1 / sleps_filas_head=2337 / sleps_filas_arbol=3057 / sleps_filas_head_intactas=1 / sleps_filas_nuevas=720 / sleps_slep_nuevos=9 / sleps_comunas_nuevas=48 / sleps_anios_nuevos=2027 / sleps_con_dos_anios=0 / codigo=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_restituir.sh`
esperado: e365873904a205a1499447521fb4ee03 / 84e476337e56cc7423ded97e7de2a948 / 75d3d256bf6406c5ddea794bebc72437
obtenido: e365873904a205a1499447521fb4ee03 / 84e476337e56cc7423ded97e7de2a948 / 75d3d256bf6406c5ddea794bebc72437
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_paso35.sh`
esperado: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=(se registra) / 0 / 32
obtenido: codigo=0 / 0 / avisos_no_entorno=0 / avisos_built_under=1 / 0 / 32
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_verificar.sh`
esperado: codigo=0 / 0 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload.sh`
esperado: codigo=0
obtenido: codigo=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload_a.sh`
esperado: claves_iguales=1 / otras_claves=9 / otras_claves_distintas=0 / meta_igual_sin_fecha=1 / estab_filas_antes=9136 / estab_filas_despues=9136 / estab_mismas_filas_y_orden=1 / estab_columnas_sin_slep_identicas=1 / estab_con_slep_antes=2175 / estab_con_slep_despues=2846 / estab_slep_previo_cambiado=0 / estab_slep_asignado_nuevo=671
obtenido: claves_iguales=1 / otras_claves=9 / otras_claves_distintas=0 / meta_igual_sin_fecha=1 / estab_filas_antes=9136 / estab_filas_despues=9136 / estab_mismas_filas_y_orden=1 / estab_columnas_sin_slep_identicas=1 / estab_con_slep_antes=2175 / estab_con_slep_despues=2846 / estab_slep_previo_cambiado=0 / estab_slep_asignado_nuevo=671
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload_b.sh`
esperado: estab_nuevo_fuera_de_rama=0 / comunas_con_slep_nuevo=48 / sleps_antes=36 / sleps_despues=45 / sleps_previos_intactos=1 / sleps_nuevos=9 / sleps_nuevos_codigos_distintos=9 / sleps_nuevos_anio=2027 / sleps_nuevos_fuera_de_rama=0 / sleps_nuevos_md5=af0f5c2f0c6c7f2f3552cdde8e851c97 / sleps_con_dos_anios=0 / codigo=0
obtenido: estab_nuevo_fuera_de_rama=0 / comunas_con_slep_nuevo=48 / sleps_antes=36 / sleps_despues=45 / sleps_previos_intactos=1 / sleps_nuevos=9 / sleps_nuevos_codigos_distintos=9 / sleps_nuevos_anio=2027 / sleps_nuevos_fuera_de_rama=0 / sleps_nuevos_md5=af0f5c2f0c6c7f2f3552cdde8e851c97 / sleps_con_dos_anios=0 / codigo=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload_invertido.sh`
esperado: otras_claves_distintas=0 / estab_slep_previo_cambiado=671 / sleps_previos_intactos=0
obtenido: otras_claves_distintas=0 / estab_slep_previo_cambiado=671 / sleps_previos_intactos=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_payload_rama.sh`
esperado: estab_nuevo_fuera_de_rama=671 / sleps_nuevos_fuera_de_rama=9
obtenido: estab_nuevo_fuera_de_rama=671 / sleps_nuevos_fuera_de_rama=9
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_indice.sh`
esperado: rm_cached=0 / add_f=0 / listado_en_disco=0 /  M 30_procesamiento/33_construir_catalogos.R /  M 40_salidas/intermedios/sleps_chile.parquet /  M 40_salidas/motor_idps.html /  M 50_documentacion/suite/documentar.R /  M tests/verificar_motor.R / A  20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / D  20_insumos/auxiliares/listado_slep_2026.xlsx
obtenido: rm_cached=0 / add_f=0 / listado_en_disco=0 /  M 30_procesamiento/33_construir_catalogos.R /  M 40_salidas/intermedios/sleps_chile.parquet /  M 40_salidas/motor_idps.html /  M 50_documentacion/suite/documentar.R /  M tests/verificar_motor.R / A  20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / D  20_insumos/auxiliares/listado_slep_2026.xlsx
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_alcance.sh`
esperado: encargo_md5=85ebf805a6b52a0353d47ba92ffc0bff /  M 30_procesamiento/33_construir_catalogos.R /  M 40_salidas/intermedios/sleps_chile.parquet /  M 40_salidas/motor_idps.html /  M 50_documentacion/suite/documentar.R /  M tests/verificar_motor.R / A  20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / D  20_insumos/auxiliares/listado_slep_2026.xlsx
obtenido: encargo_md5=85ebf805a6b52a0353d47ba92ffc0bff /  M 30_procesamiento/33_construir_catalogos.R /  M 40_salidas/intermedios/sleps_chile.parquet /  M 40_salidas/motor_idps.html /  M 50_documentacion/suite/documentar.R /  M tests/verificar_motor.R / A  20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / D  20_insumos/auxiliares/listado_slep_2026.xlsx
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_preparar.sh`
esperado: add=0 / add_u=0 / 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / 20_insumos/auxiliares/listado_slep_2026.xlsx / 30_procesamiento/33_construir_catalogos.R / 40_salidas/intermedios/sleps_chile.parquet / 40_salidas/motor_idps.html / 50_documentacion/suite/documentar.R / tests/verificar_motor.R
obtenido: add=0 / add_u=0 / 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / 20_insumos/auxiliares/listado_slep_2026.xlsx / 30_procesamiento/33_construir_catalogos.R / 40_salidas/intermedios/sleps_chile.parquet / 40_salidas/motor_idps.html / 50_documentacion/suite/documentar.R / tests/verificar_motor.R

Commit de T2, sin rutas (§0.3 punto 11): `git commit -m "feat(catalogos): slep que asumen el proximo anio con la regla de cartera y directorio de slep por comuna"`
esperado: [main <hash>] feat(catalogos): slep que asumen el proximo anio con la regla de cartera y directorio de slep por comuna
obtenido: [main d3670fa] feat(catalogos): slep que asumen el proximo anio con la regla de cartera y directorio de slep por comuna (escrito después: FASE T2; código 0, hash de git rev-parse --short HEAD)
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_alcance_post.sh`
esperado: status_fuera=0 / 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / 20_insumos/auxiliares/listado_slep_2026.xlsx / 30_procesamiento/33_construir_catalogos.R / 40_salidas/intermedios/sleps_chile.parquet / 40_salidas/motor_idps.html / 50_documentacion/suite/documentar.R / tests/verificar_motor.R / A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / D 20_insumos/auxiliares/listado_slep_2026.xlsx / M 30_procesamiento/33_construir_catalogos.R / M 40_salidas/intermedios/sleps_chile.parquet / M 40_salidas/motor_idps.html / M 50_documentacion/suite/documentar.R / M tests/verificar_motor.R
obtenido: status_fuera=0 / 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / 20_insumos/auxiliares/listado_slep_2026.xlsx / 30_procesamiento/33_construir_catalogos.R / 40_salidas/intermedios/sleps_chile.parquet / 40_salidas/motor_idps.html / 50_documentacion/suite/documentar.R / tests/verificar_motor.R / A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / D 20_insumos/auxiliares/listado_slep_2026.xlsx / M 30_procesamiento/33_construir_catalogos.R / M 40_salidas/intermedios/sleps_chile.parquet / M 40_salidas/motor_idps.html / M 50_documentacion/suite/documentar.R / M tests/verificar_motor.R
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t2_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

Estado: completada (d3670fa)
Commits: `d3670fa` feat(catalogos): slep que asumen el proximo anio con la regla de cartera y directorio de slep por comuna (sin rutas; `A` del directorio, `D` del listado y `M` de los cinco)
Cambios sustantivos:
  - (a) instalación de los tres anexos con `cp --`: md5 iguales a los anexos y `numstat` `38 12`, `1 1`, `1 1`, el de §4bis.
  - (b) paso 33 corrido una vez: `OK: 45 SLEPs, 3057 establecimientos`; `avisos_built_under=1` (dato, el aviso de carga de `fs`, S35-7), `avisos_no_entorno=0`.
  - (d) restitución de los bytes de `HEAD` en `comunas_chile`, `establecimientos_chile` y `catalogo_idps` (los tres con `_contenido_igual=1` y `_md5_igual=0` en (c)).
  - (e) paso 35 corrido una vez: motor regenerado; 32 líneas `RBD` reemplazadas por `<omitido>` en `<TRABAJO>/50_t2_paso35.txt` antes de leerlo.
  - (h) `<LISTADO>` fuera del índice (queda en el disco, ignorado) y `<XLSX>` versionado con `git add -f`.
Verificación: (a) a (h), el alcance antes y después del commit, la preparación y la privacidad, arriba con `medir:`, `esperado:` y `obtenido:`; además, en la terminal, la línea del hash del verificador de (f) contiene `= esperado` (conteo `1`, sin transcribir el hash).
Alcance: antes del commit, exactamente las siete líneas de (h); después, `status_fuera=0` y el commit trae las siete rutas.
Regresión: (f) `tests/verificar_motor.R` instalado sobre `40_salidas/motor_idps.html`: `codigo=0`, `0` fallas, `verificar_motor: todo cuadra`.
Subagentes: 0
Bugs: ninguno
Decisiones autónomas:
  - el chequeo de alcance imprime primero `encargo_md5=` y después las líneas de `git status` (como en T1); `50_t2_alcance_post.sh` imprime además `status_fuera=<n>` antes de las líneas de estado (vacías), para que la salida vacía quede visible; reversibles, no cambian ningún criterio.
Errores propios:
  - EP-02: la hora de `dato: inicio` de T1 y la de T2 se transcribieron primero con un valor distinto del medido por `date -Iseconds` (13:56:28 por 13:56:07 y 13:57:09 por 13:56:49); se corrigieron en la edición siguiente, antes de cualquier otra llamada.
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna

dato: fin 2026-12-16T14:00:45-03:00

### FASE T3: Despliegue en `docs/index.html`

dato: inicio 2026-12-16T14:00:58-03:00
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t3_desplegar.sh`
esperado: ed282e6908a8a5c35d029f61a89a339e / ed282e6908a8a5c35d029f61a89a339e
obtenido: ed282e6908a8a5c35d029f61a89a339e / ed282e6908a8a5c35d029f61a89a339e
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t3_verificar.sh`
esperado: codigo=0 / 0 / 1 / verificar_motor: todo cuadra
obtenido: codigo=0 / 0 / 1 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t3_payload.sh`
esperado: otras_claves_distintas=0 / estab_slep_previo_cambiado=0 / estab_slep_asignado_nuevo=0 / sleps_previos_intactos=1 / sleps_nuevos=0
obtenido: otras_claves_distintas=0 / estab_slep_previo_cambiado=0 / estab_slep_asignado_nuevo=0 / sleps_previos_intactos=1 / sleps_nuevos=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t3_alcance.sh`
esperado: encargo_md5=85ebf805a6b52a0353d47ba92ffc0bff /  M docs/index.html
obtenido: encargo_md5=85ebf805a6b52a0353d47ba92ffc0bff /  M docs/index.html

Commit de T3: `git add -- docs/index.html`, `git diff --cached --name-only` igual a esa ruta y `git commit -m "deploy(docs): slep que asumen el proximo anio en el filtro slep" -- docs/index.html`
esperado: [main <hash>] deploy(docs): slep que asumen el proximo anio en el filtro slep
obtenido: [main 8d75fa5] deploy(docs): slep que asumen el proximo anio en el filtro slep (escrito después: FASE T3; código 0, hash de git rev-parse --short HEAD)
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t3_alcance_post.sh`
esperado: status_fuera=0 / docs/index.html
obtenido: status_fuera=0 / docs/index.html
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_t3_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

Estado: completada (8d75fa5)
Commits: `8d75fa5` deploy(docs): slep que asumen el proximo anio en el filtro slep (solo `docs/index.html`)
Cambios sustantivos: `docs/index.html` reemplazado por el motor regenerado de T2 (md5 `ed282e6908a8a5c35d029f61a89a339e` en los dos archivos)
Verificación: (a), (b) y (c), el alcance antes y después del commit y la privacidad, arriba con `medir:`, `esperado:` y `obtenido:`
Alcance: antes del commit, exactamente ` M docs/index.html`; después, `status_fuera=0` y el commit trae solo `docs/index.html`
Regresión: (b) `tests/verificar_motor.R` sin argumentos (los dos motores): `codigo=0`, `0` fallas, `1` línea «el mismo archivo», `verificar_motor: todo cuadra`
Subagentes: 0
Bugs: ninguno
Decisiones autónomas:
  - el `esperado:` de (a) se escribió con el md5 de `40_salidas/motor_idps.html` medido antes en la terminal (`md5sum`, solo lectura), porque el criterio es «los dos md5 iguales entre sí» y `medir.R` compara literales; reversible, no cambia el criterio.
Errores propios: ninguno
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna

dato: fin 2026-12-16T14:02:19-03:00

### FASE R: auditoría y reparación

dato: inicio 2026-12-16T14:02:47-03:00

**Inventario de afirmaciones auditables** (derivado del log antes de auditar):

- R-01: T1, las cinco `<JS>` con el blob de `HEAD` y sin retornos de carro (`iguales=5`, `cr_total=0`, `status_js=0`).
- R-02: T2 (a), md5 de los tres instalados iguales a sus anexos.
- R-03: T2 (a), `numstat` `38 12`, `1 1` y `1 1` contra `HEAD` de partida.
- R-04: T2 (b), paso 33 con `codigo=0`, `0` errores, `avisos_no_entorno=0`, `avisos_built_under=1` (dato), `0` líneas `ANIO_EN_CURSO` y `OK: 45 SLEPs, 3057 establecimientos`.
- R-05: T2 (c), `<CMP_INT>`: 720 filas nuevas de 9 SLEP y 48 comunas, todas de 2027, y las 2337 previas intactas; tres intermedios con el mismo contenido.
- R-06: T2 (d), los tres intermedios restituidos a los md5 de `HEAD` de §1.
- R-07: T2 (e), paso 35 con `codigo=0`, `0` errores, `avisos_no_entorno=0`, `0` líneas `RBD` con número y `32` `RBD <omitido>`.
- R-08: T2 (f), verificador instalado sobre `40_salidas/motor_idps.html`: `todo cuadra`.
- R-09: T2 (g), las 24 claves de `<CMP_PAY>`, con `sleps_nuevos_md5=af0f5c2f0c6c7f2f3552cdde8e851c97`.
- R-10: T2 (g2) y (g3), el comparador dispara sobre los motores invertidos y sobre la rama `2025 2025`.
- R-11: T2 (h) y commit `d3670fa`: `A` del directorio, `D` del listado y `M` de los cinco.
- R-12: T3 (a), `docs/index.html` igual a `40_salidas/motor_idps.html`.
- R-13: T3 (b), verificador sobre los dos motores: `todo cuadra`.
- R-14: T3 (c), el gemelo del comparador no dispara.
- R-15: 🔒1 sin push ni fetch.
- R-16: 🔒2 solo cambian los archivos de `<CAMBIAN>`.
- R-17: 🔒3 cifras publicadas de comunas, regiones, país y SLEP actuales sin cambio.
- R-18: 🔒4 datos versionados y RUT del insumo nuevo.
- R-19: 🔒5 tres intermedios con los bytes de `HEAD` de partida.
- R-20: 🔒6 instrumentos del kit sin cambios.
- R-21: 🔒7 sin atribución, mensajes de una línea, sin cuatro dígitos en el asunto.
- R-22: 🔒8 anexos depositados sin cambios.
- R-23: 🔒9 expediente sin rutas absolutas, RUT ni identidad.
- R-24: alcance global, `git diff --name-only <hash_inicial> HEAD` igual a las ocho rutas de las tareas.
- R-25: árbol sin cambios fuera del log y de `<EXP>/anexos/`.
- R-26: md5 del encargo igual a `encargo_md5`.
- R-27: los `.R` y `.sh` citados en el log existen (`faltantes=0`).
- R-28: regresión completa (verificador sobre los dos motores).
- R-29: control de privacidad de T1, T2 y T3 en `0 / 0 / 0`.
- R-30: control positivo de la auditoría (gancho, calibraciones del comparador, 🔒9 plantado).
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_t1_eol.sh`
esperado: w_lf=5
obtenido: w_lf=5
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_t2.sh`
esperado: hash_t2=d3670fa / 33_construir_catalogos_head_igual_anexo=1 / verificar_motor_head_igual_anexo=1 / documentar_head_igual_anexo=1 / 38 12 30_procesamiento/33_construir_catalogos.R / 1 1 50_documentacion/suite/documentar.R / 1 1 tests/verificar_motor.R / A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / D 20_insumos/auxiliares/listado_slep_2026.xlsx / M 30_procesamiento/33_construir_catalogos.R / M 40_salidas/intermedios/sleps_chile.parquet / M 40_salidas/motor_idps.html / M 50_documentacion/suite/documentar.R / M tests/verificar_motor.R
obtenido: hash_t2=d3670fa / 33_construir_catalogos_head_igual_anexo=1 / verificar_motor_head_igual_anexo=1 / documentar_head_igual_anexo=1 / 38 12 30_procesamiento/33_construir_catalogos.R / 1 1 50_documentacion/suite/documentar.R / 1 1 tests/verificar_motor.R / A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / D 20_insumos/auxiliares/listado_slep_2026.xlsx / M 30_procesamiento/33_construir_catalogos.R / M 40_salidas/intermedios/sleps_chile.parquet / M 40_salidas/motor_idps.html / M 50_documentacion/suite/documentar.R / M tests/verificar_motor.R
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_intermedios.sh`
esperado: comunas_chile_filas=345 / comunas_chile_contenido_igual=1 / comunas_chile_md5_igual=1 / establecimientos_chile_filas=10945 / establecimientos_chile_contenido_igual=1 / establecimientos_chile_md5_igual=1 / catalogo_idps_filas=30 / catalogo_idps_contenido_igual=1 / catalogo_idps_md5_igual=1 / sleps_columnas_iguales=1 / sleps_filas_head=3057 / sleps_filas_arbol=3057 / sleps_filas_head_intactas=1 / sleps_filas_nuevas=0 / sleps_slep_nuevos=0 / sleps_comunas_nuevas=0 / sleps_anios_nuevos= / sleps_con_dos_anios=0 / codigo=0
obtenido: comunas_chile_filas=345 / comunas_chile_contenido_igual=1 / comunas_chile_md5_igual=1 / establecimientos_chile_filas=10945 / establecimientos_chile_contenido_igual=1 / establecimientos_chile_md5_igual=1 / catalogo_idps_filas=30 / catalogo_idps_contenido_igual=1 / catalogo_idps_md5_igual=1 / sleps_columnas_iguales=1 / sleps_filas_head=3057 / sleps_filas_arbol=3057 / sleps_filas_head_intactas=1 / sleps_filas_nuevas=0 / sleps_slep_nuevos=0 / sleps_comunas_nuevas=0 / sleps_anios_nuevos= / sleps_con_dos_anios=0 / codigo=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_t3.sh`
esperado: docs_head_igual_motor=1 / codigo=0 / 0 / verificar_motor: todo cuadra
obtenido: docs_head_igual_motor=1 / codigo=0 / 0 / verificar_motor: todo cuadra
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_invariantes_a.sh`
esperado: == candado1 / 731b793 / 2 / 731b793 / 0 / == candado2 / 0 / 0 / == candado3 / otras_claves_distintas=0 / meta_igual_sin_fecha=1 / estab_columnas_sin_slep_identicas=1 / estab_slep_previo_cambiado=0 / sleps_previos_intactos=1 / == candado4 / 73 / rut_celdas=0 / == candado5 / e365873904a205a1499447521fb4ee03 / 84e476337e56cc7423ded97e7de2a948
obtenido: == candado1 / 731b793 / 2 / 731b793 / 0 / == candado2 / 0 / 0 / == candado3 / otras_claves_distintas=0 / meta_igual_sin_fecha=1 / estab_columnas_sin_slep_identicas=1 / estab_slep_previo_cambiado=0 / sleps_previos_intactos=1 / == candado4 / 73 / rut_celdas=0 / == candado5 / e365873904a205a1499447521fb4ee03 / 84e476337e56cc7423ded97e7de2a948
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_invariantes_b.sh`
esperado: 75d3d256bf6406c5ddea794bebc72437 / 1 / == candado6 / medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=70c054e / == candado7 / 0 / 0 / 0 / 0 / == candado8 / anexos_iguales=0 / == candado9 / 0 / 0 / 0
obtenido: 75d3d256bf6406c5ddea794bebc72437 / 1 / == candado6 / medir.R c3431ee70224259d46c344a2629862ab 59c159066a5089c8710d45c25c9e32cc61829b46 / sonda_entorno.R 3155b83480cb30983b1edef1dbd0d30f 076855cea5d65a8dab3434c60018ac0ed9d79654 / 98_indexar_encargos.R d9733df0ad5a3223cb56ceb6c807925b dc4ac165c37b72e80615df1b5916c15cb096a398 / pre-push c5b4842573081e2bf409cc78be72e5c7 / kit_modificados_total=0 / kit_head=70c054e / == candado7 / 0 / 0 / 0 / 0 / == candado8 / anexos_iguales=0 / == candado9 / 0 / 0 / 0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_alcance.sh`
esperado: 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / 20_insumos/auxiliares/listado_slep_2026.xlsx / 30_procesamiento/33_construir_catalogos.R / 40_salidas/intermedios/sleps_chile.parquet / 40_salidas/motor_idps.html / 50_documentacion/suite/documentar.R / docs/index.html / tests/verificar_motor.R / status_fuera=0 / encargo_md5=85ebf805a6b52a0353d47ba92ffc0bff
obtenido: 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx / 20_insumos/auxiliares/listado_slep_2026.xlsx / 30_procesamiento/33_construir_catalogos.R / 40_salidas/intermedios/sleps_chile.parquet / 40_salidas/motor_idps.html / 50_documentacion/suite/documentar.R / docs/index.html / tests/verificar_motor.R / status_fuera=0 / encargo_md5=85ebf805a6b52a0353d47ba92ffc0bff
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_scripts_citados.sh`
esperado: citados=(se registra) / faltantes=0
obtenido: citados=54 / faltantes=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_prepush.sh`
esperado: 0 / 1
obtenido: 0 / 1
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_plantado.sh`
esperado: 1
obtenido: 1
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_r_vaciar.sh`
esperado: 0
obtenido: 0

**Control positivo de la auditoría (paso 6):** gancho `pre-push` en seco, punta `0` y calibración con un `.parquet` plantado `1` (`50_r_prepush.sh`); calibración de `<CMP_PAY>` de T2 (g2), `otras_claves_distintas=0 / estab_slep_previo_cambiado=671 / sleps_previos_intactos=0`, y (g3), `estab_nuevo_fuera_de_rama=671 / sleps_nuevos_fuera_de_rama=9`, y su gemelo de T3 (c), que no dispara (citados de las secciones de T2 y T3); 🔒9 sobre un caso plantado, `1`, y vaciado, `0` (`50_r_plantado.sh` y `50_r_vaciar.sh`).

**Tabla de auditoría:**

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | T1: las cinco `<JS>` con LF y el blob de `HEAD` | `50_r_t1_eol.sh` (`git ls-files --eol`) | `w_lf=5` | `w_lf=5` | ninguna | ninguna | ninguno | no aplica |
| R-02 | T2 (a): instalados iguales a sus anexos | `50_r_t2.sh` (`git show HEAD:<ruta> \| md5sum` frente al anexo) | `_head_igual_anexo=1` en los tres | `1`, `1`, `1` | ninguna | ninguna | d3670fa | no aplica |
| R-03 | T2 (a): `numstat` | `50_r_t2.sh` (`git show --numstat` de `d3670fa`) | `38 12`, `1 1`, `1 1` | `38 12`, `1 1`, `1 1` | ninguna | ninguna | d3670fa | no aplica |
| R-04 | T2 (b): paso 33 | lectura de `50_t2_paso33.txt` por `50_t2_paso33.sh`; contraste: `50_r_intermedios.sh` (3057 filas en `sleps_chile` de `HEAD`) | `codigo=0`, `0`, `avisos_no_entorno=0`, `0`, `OK: 45 SLEPs, 3057 establecimientos` | igual; `avisos_built_under=1` (dato) | ninguna | ninguna | d3670fa | no aplica |
| R-05 | T2 (c): intermedios | `50_r_intermedios.sh` (`<CMP_INT>` contra el `HEAD` con T2) | las 19 líneas de §6 paso 2 | las 19 líneas | ninguna | ninguna | d3670fa | no aplica |
| R-06 | T2 (d): restitución | `50_r_intermedios.sh` (`_md5_igual=1` en los tres) y 🔒5 | md5 de `HEAD` de §1 | `e365873904a205a1499447521fb4ee03`, `84e476337e56cc7423ded97e7de2a948`, `75d3d256bf6406c5ddea794bebc72437` | ninguna | ninguna | ninguno | no aplica |
| R-07 | T2 (e): paso 35 | `50_r_t3.sh` (verificador sobre el motor que el paso 35 escribió) y 🔒9 | `todo cuadra`; `0 / 0 / 0` | `todo cuadra`; `0 / 0 / 0` | ninguna | ninguna | d3670fa | no aplica |
| R-08 | T2 (f): verificador sobre el motor | `50_r_t3.sh` (sin argumentos, los dos motores) | `codigo=0 / 0 / verificar_motor: todo cuadra` | igual | ninguna | ninguna | d3670fa | no aplica |
| R-09 | T2 (g): payload | 🔒3 en `50_r_invariantes.sh` (relectura de `50_t2_payload.txt`) y T3 (c) | `0`, `1`, `1`, `0`, `1` | `0`, `1`, `1`, `0`, `1` | ninguna | ninguna | d3670fa | no aplica |
| R-10 | T2 (g2) y (g3): calibraciones | citadas del log de T2 | `671`/`0` y `671`/`9` | `671`/`0` y `671`/`9` | ninguna | ninguna | ninguno | no aplica |
| R-11 | T2 (h) y commit | `50_r_t2.sh` (`git show --name-status` de `d3670fa`) | `A` del directorio, `D` del listado, `M` de los cinco | igual | ninguna | ninguna | d3670fa | no aplica |
| R-12 | T3 (a): despliegue | `50_r_t3.sh` (`git show HEAD:docs/index.html \| md5sum`) | `docs_head_igual_motor=1` | `1` | ninguna | ninguna | 8d75fa5 | no aplica |
| R-13 | T3 (b): verificador | `50_r_t3.sh` a `50_r_verificar.txt` | `todo cuadra` | `todo cuadra` | ninguna | ninguna | 8d75fa5 | no aplica |
| R-14 | T3 (c): gemelo | citado del log de T3 | `0`, `0`, `0`, `1`, `0` | igual | ninguna | ninguna | 8d75fa5 | no aplica |
| R-15 | 🔒1 | `50_r_invariantes.sh`, bloque `candado1` | `731b793`, `2`, `731b793`, `0` | igual | ninguna | ninguna | ninguno | no aplica |
| R-16 | 🔒2 | ídem, `candado2` | `0` y `0` | `0` y `0` | ninguna | ninguna | ninguno | no aplica |
| R-17 | 🔒3 | ídem, `candado3` | `0`, `1`, `1`, `0`, `1` | igual | ninguna | ninguna | ninguno | no aplica |
| R-18 | 🔒4 | ídem, `candado4` | `73` y `rut_celdas=0` | igual | ninguna | ninguna | ninguno | no aplica |
| R-19 | 🔒5 | ídem, `candado5` | los tres md5 de `HEAD` de §1 y `1` | igual | ninguna | ninguna | ninguno | no aplica |
| R-20 | 🔒6 | ídem, `candado6` (`50_f0_h2.sh`) | md5 y blobs de H2, `kit_modificados_total=0`, `kit_head=70c054e` | igual | ninguna | ninguna | ninguno | no aplica |
| R-21 | 🔒7 | ídem, `candado7` | `0`, `0`, `0`, `0` | igual | ninguna | ninguna | ninguno | no aplica |
| R-22 | 🔒8 | ídem, `candado8` (`50_r_anexos.sh`) | `anexos_iguales=0` | igual | ninguna | ninguna | ninguno | no aplica |
| R-23 | 🔒9 | ídem, `candado9` (`50_r_privacidad.sh`) | `0`, `0`, `0` | igual | ninguna | ninguna | ninguno | no aplica |
| R-24 | alcance global | `50_r_alcance.sh` (`git diff --name-only <hash_inicial> HEAD`) | las ocho rutas de las tareas | las ocho | ninguna | ninguna | ninguno | no aplica |
| R-25 | árbol limpio | `50_r_alcance.sh` | `status_fuera=0` | `status_fuera=0` | ninguna | ninguna | ninguno | no aplica |
| R-26 | md5 del encargo | `50_r_alcance.sh` | `encargo_md5=85ebf805a6b52a0353d47ba92ffc0bff` | igual | ninguna | ninguna | ninguno | no aplica |
| R-27 | scripts citados | `50_r_scripts_citados.sh` | `faltantes=0` | `citados=54 / faltantes=0` | ninguna | ninguna | ninguno | no aplica |
| R-28 | regresión completa | `50_r_t3.sh` | `codigo=0`, `verificar_motor: todo cuadra` | igual | ninguna | ninguna | ninguno | no aplica |
| R-29 | privacidad por tarea | 🔒9 (`candado9`) | `0 / 0 / 0` | `0 / 0 / 0` | ninguna | ninguna | ninguno | no aplica |
| R-30 | control positivo | `50_r_prepush.sh`, `50_r_plantado.sh`, `50_r_vaciar.sh` | `0 / 1`, `1`, `0` | igual | ninguna | ninguna | ninguno | no aplica |

**Veredicto global:** APROBADO. Hallazgos B/R/A = 0/0/0; reparados 0; «0 hallazgos» se declara con el control positivo del paso 6 (gancho, calibraciones del comparador y 🔒9 plantado, todos disparan donde deben).

Estado: completada (APROBADO)
Commits: ninguno
Cambios sustantivos: ninguno (solo mediciones)
Verificación: las líneas `medir:`, `esperado:` y `obtenido:` de esta sección
Alcance: solo `<TRABAJO>/50_r_*` y el log
Regresión: `50_r_t3.sh`, `verificar_motor: todo cuadra` sobre los dos motores
Subagentes: 0
Bugs: ninguno
Decisiones autónomas: ninguna
Errores propios:
  - EP-03: causa raíz de EP-02 y de la hora de inicio de esta sección (escrita primero 14:02:45, medida 14:02:47, corregida en la edición siguiente): la llamada `date -Iseconds` y la edición que la anota fueron en la misma tanda, así que la hora se escribió antes de leer su salida; desde entonces la hora va en su propia llamada.
Defectos del encargo: ninguno
Fricciones de entorno: ninguna
Intervenciones humanas: ninguna
Dudas: ninguna

dato: fin 2026-12-16T14:05:28-03:00

## Cierre

dato: estado del árbol antes de tocar el log (paso 1, `50_l_arbol.sh` a `<TRABAJO>/50_l_arbol.txt`): `status_fuera=0`, `hash_final=8d75fa5` (escrito después: FASE L)

1. Resumen de la sesión

T1 comprobó que las cinco dependencias JavaScript siguen con LF y los blobs de `HEAD`. T2 instaló la regla D-C1 (año de `agno_mes_traspaso_educ`) y el directorio de SLEP por comuna, regeneró catálogos y motor (paso 33: `OK: 45 SLEPs, 3057 establecimientos`; 9 SLEP y 48 comunas nuevos, todos de 2027), restituyó los bytes de tres intermedios sin cambio de contenido y verificó el payload contra el motor publicado (las cifras previas idénticas; `sleps_nuevos_md5` igual al de `slep_simce_adecuado`). T3 desplegó el motor en `docs/index.html`. FASE R: APROBADO, 9/9 invariantes. Sin push.

2. Inventario de commits

`git log <hash_inicial>~2..HEAD --oneline`:
- FASE 0: `ce9e90a` docs(evaluacion): slep_proximo_anio_filtro
- FASE 0: `b9eac0a` docs(encargo): slep_proximo_anio_dc1 (hash_inicial)
- T2: `d3670fa` feat(catalogos): slep que asumen el proximo anio con la regla de cartera y directorio de slep por comuna
- T3: `8d75fa5` deploy(docs): slep que asumen el proximo anio en el filtro slep

3. Tabla de auditoría (FASE R) y veredicto

La tabla está en la sección de FASE R (R-01 a R-30, todas con severidad `ninguna`). Veredicto: APROBADO; B/R/A = 0/0/0; reparados 0.

4. Verificación de invariantes

- 🔒1 sin push ni fetch: PASA (`731b793`, `2`, `731b793`, `0`)
- 🔒2 solo cambian los archivos de `<CAMBIAN>`: PASA (`0` y `0`)
- 🔒3 cifras publicadas sin cambio: PASA (`otras_claves_distintas=0`, `meta_igual_sin_fecha=1`, `estab_columnas_sin_slep_identicas=1`, `estab_slep_previo_cambiado=0`, `sleps_previos_intactos=1`)
- 🔒4 datos versionados y RUT: PASA (`73` y `rut_celdas=0`)
- 🔒5 tres intermedios con los bytes de `HEAD` de partida: PASA (`e365873904a205a1499447521fb4ee03`, `84e476337e56cc7423ded97e7de2a948`, `75d3d256bf6406c5ddea794bebc72437` y `1`)
- 🔒6 instrumentos del kit sin cambios: PASA (md5 y blobs de H2, `kit_modificados_total=0`, `kit_head=70c054e`)
- 🔒7 sin atribución, una línea, sin cuatro dígitos: PASA (`0`, `0`, `0`, `0`)
- 🔒8 anexos depositados sin cambios: PASA (`anexos_iguales=0`)
- 🔒9 expediente sin rutas absolutas, RUT ni identidad: PASA (`0`, `0`, `0`; calibración plantada `1`)

5. Decisiones del usuario registradas

Ninguna en esta sesión (las de la sesión redactora están en §2 del encargo: D-C1, S35-7 y S35-8 entre ellas).

6. Estado de cifras y datos críticos

- md5 en `HEAD` de los destinos: `30_procesamiento/33_construir_catalogos.R` `6f77bc90866652b12b69aa9c17529e70`, `tests/verificar_motor.R` `d7123555cf0c996f8f6de1ce0b885dff`, `50_documentacion/suite/documentar.R` `44f5f86ca34216930865d8c97fb9fde4`, `<XLSX>` `52602cd9bc9b5acddeffe8c02589e6f7`, `40_salidas/intermedios/sleps_chile.parquet` `d750db61bace9d27d256155d3007ba40`, `40_salidas/motor_idps.html` y `docs/index.html` `ed282e6908a8a5c35d029f61a89a339e` (antes `c1cd87cb6afb8fd92289e02839479170`).
- Hash §8.2 del payload: antes, el publicado (empieza con `eb4e00b3784452eb`); después, el que exige el verificador instalado (empieza con `36b14fa161b10dd3`), con la línea `= esperado` en T2 (f) y `todo cuadra` en T2 (f), T3 (b) y FASE R.
- `<CMP_PAY>` de T2 (g): `estab_slep_asignado_nuevo=671`, `comunas_con_slep_nuevo=48`, `sleps_antes=36`, `sleps_despues=45`, `sleps_nuevos=9`, `sleps_nuevos_anio=2027`, `sleps_nuevos_md5=af0f5c2f0c6c7f2f3552cdde8e851c97`; las otras nueve claves y `meta` sin la fecha idénticas.
- `<CMP_INT>` de T2 (c): `sleps_filas_nuevas=720`, `sleps_slep_nuevos=9`, `sleps_comunas_nuevas=48`, `sleps_anios_nuevos=2027`, `sleps_filas_head_intactas=1`; en FASE R, contra el `HEAD` con T2, las 19 líneas esperadas.

7. Dudas y pendientes consolidados

- pendiente: compuerta visual del titular: abrir `docs/index.html` en un navegador y revisar el filtro SLEP (los 9 SLEP de 2027 con sus comunas, y los actuales iguales); después, el push (la punta queda cuatro commits por delante de `origin/main`, más `docs(log)`).
- pendiente: borrar `20_insumos/auxiliares/listado_slep_2026.xlsx` del disco (fuera del índice desde `d3670fa`; queda ignorado).
- pendiente: alinear `slep_categoria_desempeno` a D-C1 antes de publicar cualquiera de los tres productos (§11; regla de cartera: ninguno publica hasta que los tres den el mismo conjunto de 9 SLEP).
- pendiente: revisar `slep_ficha_establecimiento` (marca «referencial» con `agno_traspaso_educ`) en su sesión (§11).
- pendiente: normalizar el fin de línea del resto del árbol y agregar un `.gitattributes` (§11).
- pendiente: la línea `!` de `<XLSX>` en el bloque local del `.gitignore` (§11, bloque 6 de la ordenación).
- pendiente: el inventario de versionado que no se midió en la apertura (§11, sesión BIBLIOTECA).

8. Registro de errores

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | otro | FASE -1 | §0.1, «cada llamada de FASE -1 va sola en su mensaje» | la escritura de `50_fm1_indexador.sh` y la edición del pre-registro con su `esperado:` fueron en el mismo mensaje | dos mensajes | ninguno | no_aplica | otro | dos llamadas independientes en la misma tanda | ninguna |
| EP-02 | ejecucion | cifra_sin_medir | FASE T1 y FASE T2 | §0.1, la hora se mide con `date -Iseconds` en su propia llamada | `dato: inicio` de T1 y de T2 escritos con una hora distinta de la medida; corregidos en la edición siguiente | la hora leída de la salida de `date` | llamadas_extra 2 | no_aplica | otro | `date` y la edición en la misma tanda | ninguna |
| EP-03 | ejecucion | cifra_sin_medir | FASE R | ídem | `dato: inicio` de FASE R escrito 14:02:45 y medido 14:02:47; corregido en la edición siguiente | ídem | llamadas_extra 1 | no_aplica | otro | ídem | ninguna |
| DP-01 | protocolo | costo_desproporcionado | todas | §0.1, «antes de cada edición del log, la herramienta de lectura lo vuelve a leer» | unas 20 lecturas del final del log antes de editar; ninguna evitó un ancla equivocada (la única ancla repetida se resolvió por la línea `medir:`, no por la lectura) | sondeo: no evitó un riesgo real en esta corrida | llamadas_extra 20 | no_aplica | otro | toda edición del log | ninguna |
| DP-02 | protocolo | costo_desproporcionado | FASE -1 | §0.1, una llamada por mensaje y un `esperado:` por edición del pre-registro | unas 40 llamadas para doce formas; no hubo diálogos de permisos que atender | sondeo: no evitó un riesgo real en esta corrida | llamadas_extra 20 | no_aplica | otro | FASE -1 en modo auto | ninguna |

9. Notas para el revisor

- La compuerta visual del filtro SLEP no la reemplaza ninguna medición de este encargo.
- Los esperados del payload (T2 (g)) y del paso 33 los fijó una corrida del contenedor de la sesión redactora con un sustituto de `arrow`; la estación los reprodujo todos con `arrow` real.
- El aviso `package 'fs' was built under R version 4.5.3` apareció en los pasos 33 y 35 (`avisos_built_under=1` en los dos) y quedó fuera del conteo por `50_avisos.awk` (S35-7).
- Los `coincide: no` de `medir.R` corresponden todos a claves `(se registra)`; ningún criterio difirió.

10. Estado de cierre

Commiteado: `ce9e90a`, `b9eac0a`, `d3670fa` y `8d75fa5`, más `docs(log)` (su hash va al reporte). No publicado: todo (sin push; la punta queda por delante de `origin/main` `731b793`). Queda al titular: la compuerta visual y el push, el borrado del listado del disco y los pendientes del punto 7.

11. Calidad del encargo

Sin filas de origen `encargo` en el punto 8.

12. Fricciones de entorno

Sin filas de origen `entorno` en el punto 8.

13. Intervenciones y tiempos

- intervencion: sesión en modo auto; diálogos de permisos de FASE -1, si los hubo, atendidos por el titular (conteo no observable)
dato: inicio de la ficha 2026-12-16T13:52:07-03:00; fin 2026-12-16T14:06:07-03:00; duración 14 min (escrito después: FASE L)
dato: suma de las duraciones de las fases: FASE -1 2:40, FASE 0 3:48, T1 0:31, T2 3:56, T3 1:21, FASE R 2:41; total 897 s, 15 min redondeado (FASE -1 empieza antes del inicio de la ficha) (escrito después: FASE L)
dato: compactaciones de contexto: ninguna durante este encargo (escrito después: FASE L)
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_l_indexador_presente.sh`
esperado: indexador=0
obtenido: indexador=0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_l_validar.sh`
esperado: 0
obtenido: 0
medir: `bash 50_documentacion/encargos/202612/20261216_slep_proximo_anio_dc1/anexos/trabajo/50_l_privacidad.sh`
esperado: 0 / 0 / 0
obtenido: 0 / 0 / 0

dato: paso 7, `50_l_paso7.sh` a `<TRABAJO>/50_l_paso7.txt`: tamaño 62538 bytes y 611 líneas antes de esta edición; primera línea `---`; termina en salto de línea; `fases=6`; `esperados=75 faltantes_esperado=0 obtenidos=75`; `j=1 j_sin_rellenar=0` (escrito después: FASE L)
dato: `medir.R --revisar` sobre el log: `esperado: 75 | medidos: 54 | sin_medir: 21 | escrito_despues: 12 | obtenido: 75`; los 21 sin `medir.R` son las excepciones declaradas: 17 de FASE -1 copiadas del pre-registro (con la llamada del testigo, la de las rutas y el testigo de permisos) y los 4 commits (escrito después: FASE L)
dato: reemplazos de privacidad (§0.3 punto 12): ninguno; el control dio `0 / 0 / 0` en T1, T2, T3, FASE R y FASE L (escrito después: FASE L)
