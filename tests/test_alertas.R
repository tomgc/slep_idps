# =============================================================================
# tests/test_alertas.R
# -----------------------------------------------------------------------------
# Proyecto : slep_idps
# Proposito: Prueba de las reglas y los textos de «Avances y alertas»
#            (10_utils/10_alertas.R; decision 20261218_decision_avances_y_alertas.md).
#            (1) textos de casos armados a mano, byte a byte (0, 1 y mas de 1; sin
#                datos; un solo establecimiento; comuna; pais; mas de cinco comunas;
#                excluidos; cambio con todas sus ramas);
#            (2) reglas sobre Costa Central, recalculadas desde idps_largo.parquet
#                y sleps_chile.parquet con las mismas funciones del modulo: anclan sus
#                resultados a las cifras aprobadas (D-S36-1), no son un recalculo
#                independiente de la regla;
#            (3) si existe el motor: el bloque de alertas que trae (texto de
#                Costa Central byte a byte; filas; defectos de redaccion en todos
#                los territorios y niveles; y el ultimo parrafo de cada territorio
#                contra un recuento propio sobre las filas y los establecimientos
#                del payload).
# Uso      : Rscript tests/test_alertas.R [<motor.html>]  (por defecto, 40_salidas/motor_idps.html)
# Salida   : una linea por grupo y «=== ALERTAS OK (<n> comprobaciones) ===»; codigo 0
#            si todo cuadra y 1 si algo falla (imprime la primera diferencia de cada grupo).
# =============================================================================

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("test_alertas")
source(here::here("10_utils", "10_alertas.R"))
source(here::here("tests", "verificar_motor_helpers.R"))

n_ok <- 0L; fallas <- character(0)
comprobar <- function(cond, que) {
  if (isTRUE(cond)) n_ok <<- n_ok + 1L else fallas <<- c(fallas, que)
  invisible(isTRUE(cond))
}
# Parrafo alternado -> texto con las marcas entre corchetes.
plano <- function(p) {
  x <- unlist(p)
  if (length(x) > 1L) { i <- seq(2L, length(x), 2L); x[i] <- paste0("[", x[i], "]") }
  paste(x, collapse = "")
}
u <- function(s) { Encoding(s) <- "UTF-8"; s }

# --- 1. Textos de casos armados a mano ----------------------------------------------
cambio0 <- function(g, ...) {
  x <- list(g = g, a = unname(ALERTAS_ANTERIOR[g]), siguen = 0L, salieron = 0L, sincmp = 0L,
            sinreg = 0L, entraron = 0L, entraron_sc = 0L)
  v <- list(...); x[names(v)] <- lapply(v, as.integer); x
}
conteo <- function(grados, den = 0L, ins = 0L, ins_g = NULL, dos = 0L, por_g = NULL,
                   excl = 0L, comunas = NULL, cambio = NULL, n_av = 0L, n_al = 0L) {
  if (is.null(ins_g)) ins_g <- stats::setNames(rep(0L, length(grados)), grados)
  if (is.null(por_g)) por_g <- lapply(grados, function(g) list(g = g, den = 0L, ins = 0L, ref = NA_real_))
  names(por_g) <- grados
  if (is.null(comunas)) comunas <- data.frame(com_nom = character(0), n = integer(0))
  if (is.null(cambio)) cambio <- lapply(grados, cambio0)
  list(den = as.integer(den), ins = as.integer(ins), ins_g = ins_g, dos = as.integer(dos), por_g = por_g,
       pais_ref = c("4b" = 8.2, "2m" = 5.2)[grados], excl = as.integer(excl), comunas = comunas,
       cambio = cambio, n_av = as.integer(n_av), n_al = as.integer(n_al), grados = grados)
}
pg <- function(g, den, ins) list(g = g, den = as.integer(den), ins = as.integer(ins), ref = 100 * ins / den)
casos <- list(
  sin_datos = list(conteo(ALERTAS_GRADOS), "comuna", c(
    "En la \u00faltima evaluaci\u00f3n de 4\u00b0 b\u00e1sico y 2\u00b0 medio (2025), ning\u00fan establecimiento tiene comparaci\u00f3n con su grupo socioecon\u00f3mico (GSE).",
    "Ning\u00fan establecimiento tiene un avance ni una alerta.")),
  uno_solo = list(conteo("4b", den = 1, ins = 1, ins_g = c("4b" = 1L), por_g = list(pg("4b", 1, 1)),
                         cambio = list(cambio0("4b", entraron = 1)), n_al = 1), "comuna", c(
    "En la \u00faltima evaluaci\u00f3n de 4\u00b0 b\u00e1sico (2025), [el \u00fanico establecimiento] con comparaci\u00f3n tiene sus cuatro indicadores bajo lo esperado para su grupo socioecon\u00f3mico (GSE).",
    "En 4\u00b0 b\u00e1sico, ning\u00fan establecimiento ten\u00eda en 2024 sus cuatro indicadores bajo su GSE; hoy 1 establecimiento s\u00ed los tiene. En cada evaluaci\u00f3n responden estudiantes distintos.",
    "Ning\u00fan establecimiento tiene un avance, y [1] tiene una alerta. Elige una tarjeta para filtrar la tabla.")),
  pais = list(conteo(ALERTAS_GRADOS, den = 8000, ins = 600, ins_g = c("4b" = 471L, "2m" = 155L), dos = 26,
                     por_g = list(pg("4b", 5741, 471), pg("2m", 2985, 155)),
                     comunas = data.frame(com_nom = c("A", "B", "C", "D", "E", "F", "G"), n = c(100L, 90L, 80L, 70L, 60L, 150L, 50L)),
                     cambio = list(cambio0("4b", siguen = 200, salieron = 138, entraron = 271),
                                   cambio0("2m", siguen = 80, salieron = 64, sincmp = 3, entraron = 75)),
                     n_av = 1500, n_al = 3000), "nacional", c(
    "En la \u00faltima evaluaci\u00f3n de 4\u00b0 b\u00e1sico y 2\u00b0 medio (2025), [600 de los 8.000 establecimientos] con comparaci\u00f3n tienen sus cuatro indicadores bajo lo esperado para su grupo socioecon\u00f3mico (GSE): 471 en 4\u00b0 b\u00e1sico y 155 en 2\u00b0 medio; 26 est\u00e1n en los dos grados. Por grado, la proporci\u00f3n es de 8,2% en 4\u00b0 b\u00e1sico y 5,2% en 2\u00b0 medio.",
    "En 4\u00b0 b\u00e1sico, 338 establecimientos ten\u00edan en 2024 sus cuatro indicadores bajo su GSE; hoy 200 siguen en esa condici\u00f3n y 138 ya no lo est\u00e1n, pero [271 establecimientos] que no lo estaban ahora s\u00ed lo est\u00e1n. En 2\u00b0 medio, 147 establecimientos ten\u00edan en 2024 sus cuatro indicadores bajo su GSE; hoy 80 siguen en esa condici\u00f3n, 64 ya no lo est\u00e1n y 3 ya no tienen comparaci\u00f3n con su GSE, pero 75 establecimientos que no lo estaban ahora s\u00ed lo est\u00e1n. En cada evaluaci\u00f3n responden estudiantes distintos.",
    "De esos 600, [100 est\u00e1n en A], 90 en B, 80 en C, 70 en D, 60 en E y 200 en otras 2 comunas.",
    "[1.500] establecimientos tienen un avance y [3.000] una alerta. Elige una tarjeta para filtrar la tabla.")),
  todos_salieron = list(conteo(ALERTAS_GRADOS, den = 40, ins = 0, por_g = list(pg("4b", 30, 0), pg("2m", 10, 0)),
                               cambio = list(cambio0("4b", salieron = 2), cambio0("2m", salieron = 3)),
                               n_av = 5), "slep", c(
    "En la \u00faltima evaluaci\u00f3n de 4\u00b0 b\u00e1sico y 2\u00b0 medio (2025), ninguno de los 40 establecimientos con comparaci\u00f3n tiene sus cuatro indicadores bajo lo esperado para su grupo socioecon\u00f3mico (GSE).",
    "En 4\u00b0 b\u00e1sico, 2 establecimientos ten\u00edan en 2024 sus cuatro indicadores bajo su GSE; hoy [ninguno de ellos] est\u00e1 en esa condici\u00f3n. En 2\u00b0 medio, 3 establecimientos ten\u00edan en 2024 sus cuatro indicadores bajo su GSE; hoy [ninguno de ellos] est\u00e1 en esa condici\u00f3n. En cada evaluaci\u00f3n responden estudiantes distintos.",
    "[5] establecimientos tienen un avance y ninguno tiene una alerta. Elige una tarjeta para filtrar la tabla.")),
  todos_en_cuatro = list(conteo("2m", den = 3, ins = 3, ins_g = c("2m" = 3L), por_g = list(pg("2m", 3, 3)), excl = 1,
                                comunas = data.frame(com_nom = "Valpara\u00edso", n = 3L),
                                cambio = list(cambio0("2m", siguen = 1, salieron = 2, sinreg = 1, entraron = 2)),
                                n_av = 2), "region", c(
    "En la \u00faltima evaluaci\u00f3n de 2\u00b0 medio (2025), [los 3 establecimientos] con comparaci\u00f3n tienen sus cuatro indicadores bajo lo esperado para su grupo socioecon\u00f3mico (GSE). Es el [100%] de los establecimientos con comparaci\u00f3n; en el pa\u00eds, el 5,2%.",
    "En 2\u00b0 medio, 4 establecimientos ten\u00edan en 2024 sus cuatro indicadores bajo su GSE; hoy 1 sigue en esa condici\u00f3n, 2 ya no lo est\u00e1n y 1 ya no tiene resultados, pero [2 establecimientos] que no lo estaban ahora s\u00ed lo est\u00e1n. En cada evaluaci\u00f3n responden estudiantes distintos.",
    "Los 3 est\u00e1n en Valpara\u00edso. Adem\u00e1s, [1 establecimiento] tiene resultados sin comparaci\u00f3n con su GSE (la Agencia no la informa) y queda fuera del total.",
    "[2] establecimientos tienen un avance y ninguno tiene una alerta. Elige una tarjeta para filtrar la tabla.")),
  un_grado_con_datos = list(conteo(ALERTAS_GRADOS, den = 9, ins = 2, ins_g = c("4b" = 2L, "2m" = 0L),
                                   por_g = list(pg("4b", 9, 2), pg("2m", 0, 0)),
                                   comunas = data.frame(com_nom = c("Quintero", "Conc\u00f3n"), n = c(1L, 1L)),
                                   cambio = list(cambio0("4b", siguen = 1, entraron_sc = 1), cambio0("2m")),
                                   n_av = 1, n_al = 4), "slep", c(
    "En la \u00faltima evaluaci\u00f3n de 4\u00b0 b\u00e1sico y 2\u00b0 medio (2025), [2 de los 9 establecimientos] con comparaci\u00f3n tienen sus cuatro indicadores bajo lo esperado para su grupo socioecon\u00f3mico (GSE), todos en 4\u00b0 b\u00e1sico. Es el [22,2%] de los establecimientos con comparaci\u00f3n en 4\u00b0 b\u00e1sico; en el pa\u00eds, el 8,2%.",
    "En 4\u00b0 b\u00e1sico, 1 establecimiento ten\u00eda en 2024 sus cuatro indicadores bajo su GSE; hoy sigue en esa condici\u00f3n, pero 1 establecimiento que en 2024 no ten\u00eda comparaci\u00f3n con su GSE ahora lo est\u00e1. En cada evaluaci\u00f3n responden estudiantes distintos.",
    "De esos 2, [1 est\u00e1 en Quintero] y 1 en Conc\u00f3n.",
    "[1] establecimiento tiene un avance y [4] una alerta. Elige una tarjeta para filtrar la tabla."))
)
for (nm in names(casos)) {
  cs <- casos[[nm]]
  obt <- vapply(alertas_parrafos(cs[[1]], cs[[2]]), plano, character(1))
  esp <- u(cs[[3]])
  ok <- identical(length(obt), length(esp)) && all(obt == esp)
  if (!comprobar(ok, paste0("Texto ", nm))) {
    i <- if (length(obt) != length(esp)) 0L else which(obt != esp)[1]
    message("Texto ", nm, ": parrafo ", i, "\n  obtenido: ", if (i > 0L) obt[i] else paste(length(obt), "parrafos"),
            "\n  esperado: ", if (i > 0L) esp[i] else paste(length(esp), "parrafos"))
  }
}
comprobar(identical(alertas_pct(22.35), "22,4%") && identical(alertas_pct(100), "100%") &&
            identical(alertas_pct(0), "0%") && identical(alertas_f(1234567), "1.234.567"),
          "Formato de porcentaje y de miles")
comprobar(identical(alertas_tc(u("VI\u00d1A DEL MAR")), u("Vi\u00f1a del Mar")) &&
            identical(alertas_tc("LOS ANDES"), "Los Andes"), "Titulo de comuna (tc)")
cat(sprintf("textos: %d casos, %d fallas\n", length(casos), sum(startsWith(fallas, "Texto "))))

# --- 2. Reglas sobre Costa Central, desde el parquet ---------------------------------
P   <- arrow::read_parquet(here::here("40_salidas", "intermedios", "idps_largo.parquet"))
SLE <- arrow::read_parquet(here::here("40_salidas", "intermedios", "sleps_chile.parquet"))
cc  <- unique(SLE$rbd[SLE$nombre_slep == "Costa Central"])
# Vigencia: con el dato de hoy pasa; con una evaluacion mas nueva, se detiene.
comprobar(isTRUE(tryCatch(alertas_vigencia(P), error = function(e) FALSE)), "Vigencia: los anios fijados son los del dato")
nueva <- P[P$familia == "indicador" & P$grado == "4b" & P$agno == ALERTAS_ULTIMA["4b"], , drop = FALSE]
nueva$agno <- nueva$agno + 1L
aviso <- tryCatch({ alertas_filas(rbind(P, nueva)); "" }, error = conditionMessage)
comprobar(grepl(as.character(ALERTAS_ULTIMA["4b"] + 1L), aviso, fixed = TRUE) && grepl("ALERTAS_ULTIMA", aviso, fixed = TRUE),
          "Vigencia: una evaluacion nueva detiene la generacion y dice que cambiar")
f   <- alertas_filas(P)
fcc <- f[f$rbd %in% cc, , drop = FALSE]
k_cc <- as.integer(table(factor(fcc$k, levels = ALERTAS_CLASES)))
comprobar(identical(k_cc, c(11L, 2L, 6L, 14L, 10L, 15L)), "Costa Central: filas por clase (11 2 6 14 10 15)")
comprobar(sum(!is.na(fcc$k)) == 58L, "Costa Central: 58 filas con avance o alerta")
comp_cc <- unique(fcc$rbd[fcc$comp])
cuatro  <- unique(fcc$rbd[fcc$comp & fcc$b == ALERTAS_CRITICA])
comprobar(length(comp_cc) == 65L && length(cuatro) == 13L, "Costa Central: 13 de 65 con 4 de 4")
comprobar(length(setdiff(unique(fcc$rbd[fcc$res]), comp_cc)) == 2L, "Costa Central: 2 excluidos")
comprobar(length(unique(fcc$rbd[fcc$k %in% c("salio", "subio", "sobre")])) == 19L &&
            length(unique(fcc$rbd[fcc$k %in% c("critica", "alta", "seguimiento")])) == 36L,
          "Costa Central: 19 con avance y 36 con alerta")
cb <- alertas_cambio_base(P)
cbc <- cb[cb$rbd %in% cc, , drop = FALSE]
t4 <- table(factor(cbc$estado[cbc$grado == "4b"], levels = c("siguen", "salieron", "sincmp", "sinreg", "entraron", "entraron_sc")))
t2 <- table(factor(cbc$estado[cbc$grado == "2m"], levels = c("siguen", "salieron", "sincmp", "sinreg", "entraron", "entraron_sc")))
comprobar(identical(as.integer(t4), c(0L, 3L, 0L, 0L, 12L, 1L)) && identical(as.integer(t2), c(0L, 1L, 0L, 0L, 1L, 0L)),
          "Costa Central: cambio frente a 2024 (4b 0 3 0 0 12 1; 2m 0 1 0 0 1 0)")
comprobar(all(f$k[!is.na(f$k) & f$k %in% c("salio", "subio", "sobre")] %in% c("salio", "subio", "sobre")) &&
            all(f$b[!is.na(f$k) & f$k %in% c("salio", "subio", "sobre")] == 0L),
          "Un avance solo en una fila sin indicadores bajo su GSE (D2)")
cat(sprintf("reglas: Costa Central %s\n", paste(k_cc, collapse = " ")))

# --- 3. Bloque del motor -----------------------------------------------------------------
args <- commandArgs(trailingOnly = TRUE)
ruta <- if (length(args) > 0L) args[1] else here::here("40_salidas", "motor_idps.html")
if (!file.exists(ruta)) {
  cat("motor: ausente (solo grupos 1 y 2)\n")
} else {
  html <- rawToChar(readBin(ruta, "raw", n = file.info(ruta)$size)); Encoding(html) <- "UTF-8"
  m <- regmatches(html, regexpr('ALERTAS_B64 = "[A-Za-z0-9+/=]+"', html, useBytes = TRUE))
  if (!comprobar(length(m) == 1L, "Motor: un bloque de alertas")) {
    cat(sprintf("=== ALERTAS FALLA (%d de %d): %s ===\n", length(fallas), n_ok + length(fallas), fallas[1]))
    quit(status = 1L)
  }
  b64 <- sub('"$', "", sub('^ALERTAS_B64 = "', "", m, useBytes = TRUE), useBytes = TRUE)
  j <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip")); Encoding(j) <- "UTF-8"
  A <- jsonlite::fromJSON(j, simplifyVector = FALSE)
  D <- jsonlite::fromJSON(extraer_payload(html))
  est <- D$establecimientos
  comprobar(A$filas$rows == sum(!is.na(f$k[f$rbd %in% est$rbd])), "Motor: filas con avance o alerta, igual al recalculo")
  comprobar(identical(unlist(A$meta$pais), c("4b" = 8.2, "2m" = 5.2)), "Motor: referencia nacional 8,2% y 5,2%")
  esp_cc <- u(c(
    "En la \u00faltima evaluaci\u00f3n de 4\u00b0 b\u00e1sico y 2\u00b0 medio (2025), [13 de los 65 establecimientos] con comparaci\u00f3n tienen sus cuatro indicadores bajo lo esperado para su grupo socioecon\u00f3mico (GSE): 13 en 4\u00b0 b\u00e1sico y 1 en 2\u00b0 medio; 1 est\u00e1 en los dos grados. Por grado, la proporci\u00f3n es de [22,4% en 4\u00b0 b\u00e1sico] y 8,3% en 2\u00b0 medio; en el pa\u00eds, de 8,2% y 5,2%.",
    "En 4\u00b0 b\u00e1sico, 3 establecimientos ten\u00edan en 2024 sus cuatro indicadores bajo su GSE; hoy ninguno de ellos est\u00e1 en esa condici\u00f3n, pero [12 establecimientos] que no lo estaban ahora s\u00ed lo est\u00e1n, y 1 establecimiento que en 2024 no ten\u00eda comparaci\u00f3n con su GSE ahora lo est\u00e1. En 2\u00b0 medio, 1 establecimiento ten\u00eda en 2024 sus cuatro indicadores bajo su GSE; hoy ya no est\u00e1 en esa condici\u00f3n, pero otro establecimiento que no lo estaba ahora s\u00ed lo est\u00e1. En cada evaluaci\u00f3n responden estudiantes distintos.",
    "De esos 13, [8 est\u00e1n en Vi\u00f1a del Mar], 4 en Puchuncav\u00ed y 1 en Quintero. Adem\u00e1s, [2 establecimientos] tienen resultados sin comparaci\u00f3n con su GSE (la Agencia no la informa) y quedan fuera del total.",
    "[19] establecimientos tienen un avance y [36] una alerta. Elige una tarjeta para filtrar la tabla."))
  slep_cc <- unique(as.character(SLE$cod_slep[SLE$nombre_slep == "Costa Central"]))
  obt_cc <- vapply(A$resumen[[paste0("slep|", slep_cc, "|")]]$todos, plano, character(1))
  if (!comprobar(identical(obt_cc, esp_cc), "Motor: resumen de Costa Central en Todos, byte a byte")) {
    i <- which(obt_cc != esp_cc)[1]; message("  obtenido: ", obt_cc[i], "\n  esperado: ", esp_cc[i])
  }

  # Defectos de redaccion en todos los territorios y niveles.
  anios <- unique(c(ALERTAS_ULTIMA, ALERTAS_ANTERIOR))
  defectos <- c("\\b1 establecimientos\\b", "\\b1 tienen\\b", "\\b1 est\u00e1n\\b", "\\bde los 1 ", "\\blos 1 ",
                "\\bde los 0\\b", "\\b0 de los\\b", "\\bde el\\b", "  ", " ,", " \\.", "\\.\\.", ",,", "[Pp]eor",
                "\\bEs el 0%", "[0-9] %", "\\bNA\\b", "\\bNaN\\b", "\\bInf\\b")
  n_par <- 0L; malos <- character(0)
  todos <- c(lapply(names(A$resumen), function(cl) list(cl, A$resumen[[cl]])), list(list("vacio", A$vacio)))
  for (x in todos) for (nv in ALERTAS_NIVELES) for (p in x[[2]][[nv]]) {
    n_par <- n_par + 1L
    t <- paste(unlist(p), collapse = "")
    marcas <- (length(unlist(p)) %/% 2L)
    nums <- regmatches(t, gregexpr("(?<![0-9.,])[0-9]{4,}(?![0-9])", t, perl = TRUE))[[1]]
    mayus <- regmatches(t, gregexpr("(*UCP)\\b\\p{Lu}{2,}\\b", t, perl = TRUE))[[1]]
    mal <- any(vapply(defectos, function(d) grepl(d, t, perl = TRUE), logical(1))) ||
      !grepl("\\.$", t) || marcas > 2L || any(!nums %in% anios) || any(mayus != "GSE")
    if (mal && length(malos) < 3L) malos <- c(malos, paste0(x[[1]], " ", nv, ": ", t))
    if (mal) malos <- c(malos, "")
  }
  if (!comprobar(length(malos) == 0L, "Motor: textos sin defectos en todos los territorios")) {
    message("  ", paste(utils::head(malos[nzchar(malos)], 3L), collapse = "\n  "))
  }

  # Ultimo parrafo de cada territorio contra un recuento propio (filas del bloque y
  # establecimientos del payload): lo mismo que el motor cuenta para las tarjetas.
  fb <- data.frame(rbd = unlist(A$filas$rbd), g = unlist(A$filas$g), k = unlist(A$filas$k))
  cl_est <- alertas_claves(est)
  fbk <- merge(cl_est, fb, by = "rbd")
  esperado_p4 <- function(av, al) {
    if (av == 0L && al == 0L) return(u("Ning\u00fan establecimiento tiene un avance ni una alerta."))
    if (av == 0L) return(u(paste0("Ning\u00fan establecimiento tiene un avance, y [", alertas_f(al), "] ",
                                 alertas_pl(al, "tiene", "tienen"), " una alerta. Elige una tarjeta para filtrar la tabla.")))
    if (al == 0L) return(u(paste0("[", alertas_f(av), "] ", alertas_pl(av, "establecimiento tiene", "establecimientos tienen"),
                                 " un avance y ninguno tiene una alerta. Elige una tarjeta para filtrar la tabla.")))
    u(paste0("[", alertas_f(av), "] ", alertas_pl(av, "establecimiento tiene", "establecimientos tienen"),
             " un avance y [", alertas_f(al), "] una alerta. Elige una tarjeta para filtrar la tabla."))
  }
  difieren <- 0L; primero <- NULL
  for (cl in names(A$resumen)) for (nv in ALERTAS_NIVELES) {
    G <- alertas_grados_nivel(nv)
    x <- fbk[fbk$clave == cl & fbk$g %in% G, , drop = FALSE]
    av <- length(unique(x$rbd[x$k %in% c("salio", "subio", "sobre")]))
    al <- length(unique(x$rbd[x$k %in% c("critica", "alta", "seguimiento")]))
    ps <- A$resumen[[cl]][[nv]]
    if (!identical(plano(ps[[length(ps)]]), esperado_p4(av, al))) {
      difieren <- difieren + 1L
      if (is.null(primero)) primero <- paste(cl, nv, plano(ps[[length(ps)]]))
    }
  }
  if (!comprobar(difieren == 0L, "Motor: ultimo parrafo de cada territorio igual al recuento de las filas")) {
    message("  ", difieren, " difieren; primero: ", primero)
  }
  cat(sprintf("motor: %d territorios, %d parrafos revisados, %d filas\n", length(A$resumen), n_par, A$filas$rows))
}

if (length(fallas) > 0L) {
  cat(sprintf("=== ALERTAS FALLA (%d de %d): %s ===\n", length(fallas), n_ok + length(fallas), fallas[1]))
  quit(status = 1L)
}
cat(sprintf("=== ALERTAS OK (%d comprobaciones) ===\n", n_ok))
