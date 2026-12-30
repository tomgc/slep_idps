#!/usr/bin/env bash
# Las mediciones del encargo. medir.R recibe solo `bash <carpeta>/50_medir.sh <clave>`:
# en Windows, Rscript.exe pasa sus argumentos por el interprete del sistema, que corta
# los signos de tuberia y de redireccion.
# Uso, desde la raiz del repositorio: bash 50_medir.sh <clave>
# Claves: h1 a h5; t1, t1paso, t1int, t1prueba, t1commit; t2, t2paso, t2comp, t2ver,
# t2alertas, t2viejo, t2commit; k1 a k6, k5control; push
# Imprime conteos, md5, rutas y claves clave=valor. Ningun RBD ni nombre.
# Fecha: 2026-12-29 (sesion 37).
set -u
E=50_documentacion/encargos/202612/20261229_traspaso_slep_2027
A=$E/anexos
W=$A/trabajo
P=f762d1a
mkdir -p "$W"
ARCH_T1='10_utils/10_traspaso_slep.R
20_insumos/auxiliares/correccion_traspaso_slep.csv
30_procesamiento/33_construir_catalogos.R
40_salidas/intermedios/sleps_chile.parquet
50_documentacion/activa/decisiones/20261229_decision_traspaso_slep.md
tests/test_traspaso_slep.R'
ARCH_T2='40_salidas/motor_idps.html
tests/verificar_motor.R'
# Lo que un commit no puede llevar: una carpeta personal o algo con forma de RUT.
PRIVADO='[/\\]+Users[/\\]+|(^|[^0-9])[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]([^0-9]|$)'
md() { md5sum < "$1" | cut -c1-32; }
# La salida de un paso del pipeline: sin rutas de la maquina y sin los RBD que lista.
tapa() { tr -d '\r' | sed -e '/^here() starts at/d' -e "/^- Project '/d" | LC_ALL=C sed -E 's/^([[:space:]]*RBD )[0-9]+: .*/\1<omitido>/; s#[A-Za-z]:[/\\][^ ]*#<ruta>#g'; }
paso() { Rscript -e 'source(here::here("00_build.R")); run_all(only = '"$1"'L)' 2>&1 | tapa > "$W/50_paso$1.txt"; c=${PIPESTATUS[0]}
         echo "codigo=$c errores=$(grep -cE '^Error|\[ERROR\]' "$W/50_paso$1.txt") traspaso_avisa=$(grep -cF '[TRASPASO]' "$W/50_paso$1.txt")"; }
commit_igual() { git show --name-only --format= HEAD | LC_ALL=C sort > "$W/50_commit.txt"; printf '%s\n' "$1" | LC_ALL=C sort | diff - "$W/50_commit.txt" | grep -c '^[<>]'; }
case "${1:-}" in
  h1) echo "puntas=$(git rev-parse HEAD origin/main | cut -c1-7 | sort -u | tr '\n' ' ' | sed 's/ $//')"
      echo "fuera_del_expediente=$(git -c core.quotepath=off status --porcelain --untracked-files=all | cut -c4- | grep -vc "^$E/")" ;;
  h2) echo "entorno=$(Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado="$A/50_0_entorno_esperado.txt" 2>/dev/null | tr -d '\r' | grep comparadas | tr '|' ',')"
      echo "consola=$(claude --version | tr -d '\r' | grep -oE '^[0-9.]+')"
      echo "paquetes=$(Rscript -e 'cat("\nn=", sum(vapply(c("here", "fs", "readr", "readxl", "dplyr", "tidyr", "purrr", "tibble", "stringr", "arrow", "jsonlite", "rprojroot", "V8", "openssl"), requireNamespace, logical(1), quietly = TRUE)), "\n", sep = "")' 2>/dev/null | tr -d '\r' | grep '^n=')" ;;
  h3) echo "33=$(md 30_procesamiento/33_construir_catalogos.R) verificador=$(md tests/verificar_motor.R)"
      git apply --check "$A/50_t1_reglas.patch" 2>/dev/null; a=$?; git apply --check "$A/50_t2_verificador.patch" 2>/dev/null; echo "parches=$a,$?" ;;
  h4) Rscript tests/verificar_motor.R 2>/dev/null | tr -d '\r' > "$W/50_h4.txt"; echo "iguales_al_esperado=$(grep -c '(= esperado)' "$W/50_h4.txt")"; tail -1 "$W/50_h4.txt" ;;
  h5|k6) echo "kit=$(git -C "$HERRAMIENTAS_DEV_PATH" rev-parse --short HEAD)" ;;
  t1) echo "instalados=$(tr -d '\r' < "$A/50_t1_md5.txt" | md5sum -c - 2>/dev/null | grep -c ': OK')" ;;
  t1paso) paso 33; grep -oE 'correccion de traspaso: [0-9]+ comunas|OK: [0-9]+ SLEPs, [0-9]+ establecimientos' "$W/50_paso33.txt" ;;
  t1int) Rscript "$A/50_comparar_intermedios.R" "$P" 2>/dev/null | tr -d '\r' | grep -E '^(mismo_contenido|sleps_antes)=' ;;
  t1prueba) Rscript tests/test_traspaso_slep.R 2>/dev/null | tr -d '\r' | grep -E '^(reglas|directorio|conjunto|===)' ;;
  t1commit) echo "diferencias=$(commit_igual "$ARCH_T1")" ;;
  t2) echo "instalados=$(tr -d '\r' < "$A/50_t2_md5.txt" | md5sum -c - 2>/dev/null | grep -c ': OK')" ;;
  t2paso) paso 35; grep -oE 'alertas: [0-9]+ filas con avance o alerta, [0-9]+ territorios|alertas Costa Central: [0-9 ]+' "$W/50_paso35.txt" | sed 's/ *$//' ;;
  t2comp|k4) Rscript "$A/50_comparar_motor.R" docs/index.html 40_salidas/motor_idps.html 2>/dev/null | tr -d '\r' | tr '|' '/' | grep -E '^(bloques|alertas_resumen)=' ;;
  t2ver) Rscript tests/verificar_motor.R 2>/dev/null | tr -d '\r' > "$W/50_t2ver.txt"; echo "iguales_al_esperado=$(grep -c '(= esperado)' "$W/50_t2ver.txt") fallas=$(grep -c '^\[FALLA\]' "$W/50_t2ver.txt")"; tail -1 "$W/50_t2ver.txt" ;;
  t2viejo) cp docs/index.html "$W/50_copia_publicada.html"; Rscript tests/verificar_motor.R "$W/50_copia_publicada.html" 2>/dev/null | tr -d '\r' > "$W/50_t2viejo.txt"; : > "$W/50_copia_publicada.html"; echo "fallas=$(grep -c '^\[FALLA\]' "$W/50_t2viejo.txt")" ;;
  t2alertas) Rscript tests/test_alertas.R 2>/dev/null | tr -d '\r' | grep -E '^(textos|reglas|motor|===)' ;;
  t2commit) echo "diferencias=$(commit_igual "$ARCH_T2")" ;;
  k1) echo "publicado=$(md docs/index.html) en_commits=$(git diff --name-only $P..HEAD -- docs | grep -c .)" ;;
  k2) echo "planilla=$(md 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx) insumos_cambiados=$(git diff --name-only $P -- 20_insumos | grep -v '^20_insumos/auxiliares/correccion_traspaso_slep.csv$' | grep -c .)" ;;
  k3) echo "idps_largo=$(md 40_salidas/intermedios/idps_largo.parquet) intermedios_cambiados=$(git diff --name-only $P -- 40_salidas/intermedios | tr '\n' ' ' | sed 's/ $//') reglas_alertas=$(git diff --name-only $P -- 10_utils/10_alertas.R tests/test_alertas.R 30_procesamiento/35_generar_motor_html.R 30_procesamiento/35_motor_template.html | grep -c .)" ;;
  k5) git diff --name-only $P...HEAD | grep -vxF -e "$E/50_log.md" -e "$A/50_medir.sh" -e 40_salidas/motor_idps.html | while IFS= read -r f; do git diff $P...HEAD -- "$f"; done | grep '^+' | grep -cE "$PRIVADO" > "$W/50_k5.txt"
      echo "en_commits=$(cat "$W/50_k5.txt") en_anexos=$(grep -rlE "$PRIVADO" "$A" | grep -vcE '/(50_medir\.sh|trabajo/50_plantado\.txt)$')"
      grep -rlE "$PRIVADO" "$A" | grep -vE '/(50_medir\.sh|trabajo/50_plantado\.txt)$' | sed 's/^/revisar /' ;;
  k5control) printf '%s\n' 'C:\Users\persona' '/c/Users/persona' "$(printf '%s-%s' 11111111 1)" 'linea limpia' > "$W/50_plantado.txt"
      echo "ve=$(grep -cE "$PRIVADO" "$W/50_plantado.txt")"; : > "$W/50_plantado.txt" ;;
  push) git push --dry-run origin HEAD >/dev/null 2>&1; echo $? ;;
  *) echo "clave desconocida: ${1:-}" >&2; exit 2 ;;
esac
