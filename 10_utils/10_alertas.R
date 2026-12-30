# =============================================================================
# 10_utils/10_alertas.R
# -----------------------------------------------------------------------------
# Proyecto : slep_idps
# Proposito: Reglas de la pestana «Avances y alertas» del motor: clasificacion de
#            cada fila (establecimiento y grado), conteos por territorio y textos
#            del resumen. Fuente unica de las reglas; el motor solo las muestra.
#            Decision: 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md
#            (D-S35-A a D-S35-E y D-S36-1 a D-S36-5).
# Fecha    : 2026-12-18 (sesion 36)
# Uso      : source(here::here("10_utils", "10_alertas.R")); lo llama el paso 35
#            (alertas_bloque()) y lo prueba tests/test_alertas.R.
# Contrato : la comparacion con el GSE (sigdifgru) y con la evaluacion anterior
#            (sigdif) se LEEN de idps_largo, sin recalcular la significancia.
# =============================================================================

# --- Constantes de metodo (D-S35-A, D-S35-B y D-S36-1) ------------------------
# Grados de la pestana: los del motor (GRADOS_MOTOR), en este orden.
ALERTAS_GRADOS   <- c("4b", "2m")
# Ultima evaluacion y evaluacion anterior que se comparan, por grado.
ALERTAS_ULTIMA   <- c("4b" = 2025L, "2m" = 2025L)
ALERTAS_ANTERIOR <- c("4b" = 2024L, "2m" = 2024L)
# Nivel de cada grado en el selector «Todos | Básica | Media».
ALERTAS_NIVEL    <- c("4b" = "basica", "2m" = "media")
ALERTAS_NIVELES  <- c("todos", "basica", "media")
# Indicadores por grado y umbrales de prioridad y de avance (en indicadores).
ALERTAS_N_IND        <- 4L
ALERTAS_CRITICA      <- 4L   # 4 de 4 bajo su GSE
ALERTAS_ALTA_MIN     <- 2L   # 2 o 3 de 4
ALERTAS_AVANCE_MIN   <- 2L   # subio o sobre su GSE en 2 o mas indicadores
# Comunas que el resumen nombra antes de agrupar el resto.
ALERTAS_MAX_COMUNAS  <- 5L
# Clases de fila, en el orden de la tabla (avances primero).
ALERTAS_CLASES <- c("salio", "subio", "sobre", "critica", "alta", "seguimiento")

# Siglas y conectores del titulo de comuna: la misma regla que tc() del motor.
ALERTAS_SIGLAS  <- c("SLEP", "GSE", "RBD", "IDPS", "EST", "DOC", "PAD", "SIMCE")
ALERTAS_CONECT  <- c("de", "la", "del", "los", "las", "y", "e", "en", "a", "o", "da", "do")

# --- Formato -------------------------------------------------------------------
# Nombre del grado con su tilde y su simbolo de grado (UTF-8 explicito).
alertas_grado_nom <- function(g) {
  x <- c("4b" = "4\u00b0 b\u00e1sico", "2m" = "2\u00b0 medio")[g]
  Encoding(x) <- "UTF-8"
  unname(x)
}

# Miles con punto, sin decimales (n entero).
alertas_f <- function(n) formatC(as.integer(n), format = "d", big.mark = ".", decimal.mark = ",")

# Porcentaje con un decimal y coma, sin ",0", con su signo «%» (regla canonica).
# Redondeo a la mitad hacia arriba (no al par), para que no dependa del motor de R.
alertas_pct <- function(x) {
  r <- floor(x * 10 + 0.5 + 1e-9) / 10
  s <- if (r == round(r)) formatC(r, format = "d") else formatC(r, format = "f", digits = 1)
  paste0(sub(".", ",", s, fixed = TRUE), "%")
}

alertas_pl <- function(n, uno, varios) if (n == 1) uno else varios

alertas_est <- function(n) paste0(alertas_f(n), alertas_pl(n, " establecimiento", " establecimientos"))

# «a», «a y b», «a, b y c».
alertas_y <- function(x) {
  if (length(x) <= 1L) return(paste(x, collapse = ""))
  paste0(paste(x[-length(x)], collapse = ", "), " y ", x[length(x)])
}

# Titulo de comuna como tc() del motor: siglas en mayusculas, conectores en
# minusculas salvo al inicio, el resto con mayuscula inicial.
alertas_tc <- function(s) {
  palabras <- strsplit(s, "\\s+")[[1]]
  out <- vapply(seq_along(palabras), function(i) {
    w <- palabras[i]
    if (toupper(w) %in% ALERTAS_SIGLAS) return(toupper(w))
    wl <- tolower(w)
    if (i > 1L && wl %in% ALERTAS_CONECT) return(wl)
    paste0(toupper(substr(wl, 1L, 1L)), substr(wl, 2L, nchar(wl)))
  }, character(1))
  r <- paste(out, collapse = " ")
  Encoding(r) <- "UTF-8"
  r
}

# --- Parrafos con marcas -------------------------------------------------------
# Un parrafo se arma con piezas (texto, marca). Al cerrarlo se funden las piezas
# vecinas con la misma marca y se devuelve un vector que alterna texto sin marca
# y texto marcado, empezando siempre sin marca (posiciones pares: marcado).
alertas_parrafo_nuevo <- function() list(t = character(0), m = logical(0))
alertas_pz <- function(p, t, m = FALSE) { p$t <- c(p$t, t); p$m <- c(p$m, m); p }
alertas_parrafo_cerrar <- function(p) {
  if (length(p$t) == 0L) return(NULL)
  out <- character(0); actual <- FALSE; buf <- ""
  for (i in seq_along(p$t)) {
    if (p$m[i] != actual) { out <- c(out, buf); buf <- ""; actual <- p$m[i] }
    buf <- paste0(buf, p$t[i])
  }
  out <- c(out, buf)
  Encoding(out) <- "UTF-8"
  I(out)   # siempre arreglo en el JSON, aunque tenga un solo trozo
}

# --- Vigencia de los anios -------------------------------------------------------
# ALERTAS_ULTIMA y ALERTAS_ANTERIOR se fijan a mano (D-S36-1). Cuando entra una
# evaluacion nueva y nadie las cambia, la pestana seguiria diciendo «la ultima
# evaluacion (2025)» junto a un motor que ya muestra la siguiente. Se detiene
# aqui, antes de generar nada, y dice que hay que cambiar.
alertas_vigencia <- function(P) {
  ind <- P |>
    dplyr::filter(.data$familia == "indicador", !is.na(.data$rbd),
                  .data$grado %in% ALERTAS_GRADOS) |>
    dplyr::distinct(.data$grado, .data$agno)
  for (g in ALERTAS_GRADOS) {
    del_dato <- utils::head(sort(as.integer(ind$agno[ind$grado == g]), decreasing = TRUE), 2L)
    fijados  <- unname(c(ALERTAS_ULTIMA[g], ALERTAS_ANTERIOR[g]))
    if (!identical(del_dato, fijados)) {
      stop("[ALERTAS] ", g, ": las dos ultimas evaluaciones del dato son ",
           paste(del_dato, collapse = " y "), ", y la pestana compara ",
           paste(fijados, collapse = " y "),
           ". Revisa ALERTAS_ULTIMA y ALERTAS_ANTERIOR (10_utils/10_alertas.R) y ",
           "las cifras aprobadas de tests/test_alertas.R.", call. = FALSE)
    }
  }
  invisible(TRUE)
}

# --- Clasificacion por fila ------------------------------------------------------
# P: idps_largo (todas las familias); devuelve una fila por establecimiento y
# grado con dato en la ultima evaluacion del grado.
#   comp: tiene comparacion con su GSE en algun indicador; res: tiene puntaje.
#   b, s: indicadores bajo y sobre su GSE (sigdifgru -1 y 1).
#   sube, baja: indicadores con subida o bajada significativa frente a la
#   evaluacion anterior que publica la Agencia (sigdif 1 y -1).
#   bp: indicadores bajo su GSE en la evaluacion anterior (NA sin comparacion).
#   m, pr, dg: estado frente a su GSE, puntaje y diferencia con el promedio de su
#   GSE de los cuatro indicadores, en el orden del catalogo, separados por «|».
#   k: clase de la fila (NA si no tiene avance ni alerta).
alertas_filas <- function(P) {
  alertas_vigencia(P)
  ind <- P |>
    dplyr::filter(.data$familia == "indicador", !is.na(.data$rbd),
                  .data$grado %in% ALERTAS_GRADOS) |>
    dplyr::mutate(ult = unname(ALERTAS_ULTIMA[.data$grado]),
                  ant = unname(ALERTAS_ANTERIOR[.data$grado]))
  hoy <- ind |>
    dplyr::filter(.data$agno == .data$ult) |>
    dplyr::arrange(.data$rbd, .data$grado, .data$id_indicador)
  antes <- ind |>
    dplyr::filter(.data$agno == .data$ant) |>
    dplyr::summarise(cp = any(!is.na(.data$sigdifgru)),
                     bp = sum(.data$sigdifgru == -1, na.rm = TRUE),
                     .by = c("rbd", "grado")) |>
    dplyr::mutate(bp = dplyr::if_else(.data$cp, .data$bp, NA_integer_)) |>
    dplyr::select("rbd", "grado", "bp")
  marca <- function(v) dplyr::case_when(is.na(v) ~ "n", v == -1 ~ "b", v == 1 ~ "a", TRUE ~ "s")
  numero <- function(v) dplyr::if_else(is.na(v), "", formatC(as.integer(round(v)), format = "d"))
  f <- hoy |>
    dplyr::summarise(
      y    = dplyr::first(.data$ult), a = dplyr::first(.data$ant),
      comp = any(!is.na(.data$sigdifgru)), res = any(!is.na(.data$prom)),
      b    = sum(.data$sigdifgru == -1, na.rm = TRUE),
      s    = sum(.data$sigdifgru == 1, na.rm = TRUE),
      sube = sum(.data$sigdif == 1, na.rm = TRUE),
      baja = sum(.data$sigdif == -1, na.rm = TRUE),
      n_ind = dplyr::n_distinct(.data$id_indicador),
      m    = paste(marca(.data$sigdifgru), collapse = ""),
      pr   = paste(numero(.data$prom), collapse = "|"),
      dg   = paste(numero(.data$difgru), collapse = "|"),
      .by = c("rbd", "grado")) |>
    dplyr::left_join(antes, by = c("rbd", "grado"))
  # m, pr y dg rotulan cada indicador por su posicion: una fila con menos (o mas) de cuatro correria las marcas.
  stopifnot("[ALERTAS] una fila sin sus cuatro indicadores" = all(f$n_ind == ALERTAS_N_IND))
  f |>
    dplyr::mutate(
      k = dplyr::case_when(
        !.data$comp ~ NA_character_,
        .data$b >= ALERTAS_CRITICA ~ "critica",
        .data$b >= ALERTAS_ALTA_MIN ~ "alta",
        .data$b >= 1L ~ "seguimiento",
        !is.na(.data$bp) & .data$bp >= 1L ~ "salio",
        .data$sube >= ALERTAS_AVANCE_MIN ~ "subio",
        .data$s >= ALERTAS_AVANCE_MIN ~ "sobre",
        TRUE ~ NA_character_),
      nivel = unname(ALERTAS_NIVEL[.data$grado])) |>
    dplyr::select(-"n_ind") |>
    dplyr::arrange(.data$rbd, match(.data$grado, ALERTAS_GRADOS))
}

# Detalle de la segunda linea de «Avance o alerta».
alertas_detalle <- function(k, a, y, b, s, sube, bp) {
  dplyr::case_when(
    k == "salio" ~ paste0("en ", a, ": ", bp, " de 4 bajo su GSE; en ", y, ", ninguno"),
    k == "subio" ~ paste0("subi\u00f3 en ", sube, " de 4 indicadores frente a ", a),
    k == "sobre" ~ paste0(s, " de 4 sobre su GSE"),
    is.na(bp) ~ paste0("sin comparaci\u00f3n en ", a),
    bp == 0L ~ paste0("ninguno bajo su GSE en ", a),
    TRUE ~ paste0("en ", a, ": ", bp, " de 4 bajo su GSE"))
}

# Estado en la evaluacion anterior (4b y 2m) de cada fila de hoy, y filas de la
# anterior sin fila de hoy: para el cambio frente a la evaluacion anterior.
alertas_cambio_base <- function(P) {
  ind <- P |>
    dplyr::filter(.data$familia == "indicador", !is.na(.data$rbd),
                  .data$grado %in% ALERTAS_GRADOS) |>
    dplyr::mutate(ult = unname(ALERTAS_ULTIMA[.data$grado]),
                  ant = unname(ALERTAS_ANTERIOR[.data$grado]))
  por <- function(d) d |>
    dplyr::summarise(comp = any(!is.na(.data$sigdifgru)), res = any(!is.na(.data$prom)),
                     b = sum(.data$sigdifgru == -1, na.rm = TRUE), .by = c("rbd", "grado"))
  hoy   <- por(dplyr::filter(ind, .data$agno == .data$ult))
  antes <- por(dplyr::filter(ind, .data$agno == .data$ant))
  dplyr::full_join(antes, hoy, by = c("rbd", "grado"), suffix = c("_a", "_h")) |>
    dplyr::mutate(
      cuatro_a = dplyr::coalesce(.data$comp_a, FALSE) & .data$b_a == ALERTAS_CRITICA,
      cuatro_h = dplyr::coalesce(.data$comp_h, FALSE) & .data$b_h == ALERTAS_CRITICA,
      cuatro_a = dplyr::coalesce(.data$cuatro_a, FALSE),
      cuatro_h = dplyr::coalesce(.data$cuatro_h, FALSE),
      estado = dplyr::case_when(
        .data$cuatro_a & .data$cuatro_h ~ "siguen",
        .data$cuatro_a & dplyr::coalesce(.data$comp_h, FALSE) ~ "salieron",
        .data$cuatro_a & dplyr::coalesce(.data$res_h, FALSE) ~ "sincmp",
        .data$cuatro_a ~ "sinreg",
        .data$cuatro_h & dplyr::coalesce(.data$comp_a, FALSE) ~ "entraron",
        .data$cuatro_h ~ "entraron_sc",
        TRUE ~ NA_character_)) |>
    dplyr::filter(!is.na(.data$estado)) |>
    dplyr::select("rbd", "grado", "estado")
}

# --- Territorios -------------------------------------------------------------------
# Claves de territorio de cada establecimiento, con la misma regla que pasaTerr()
# del motor: nacional, region, comuna (cada una sin dependencia y con la suya) y
# SLEP (sin dependencia). Formato «tipo|codigo|dependencia».
alertas_claves <- function(est) {
  e <- est |>
    dplyr::transmute(rbd = .data$rbd, cod_reg = .data$cod_reg, cod_com = .data$cod_com,
                     cod_slep = as.character(.data$cod_slep), dep = .data$cod_depe2)
  con_dep <- function(tipo, cod) {
    base <- dplyr::tibble(rbd = e$rbd, clave = paste0(tipo, "|", cod, "|"), cod = cod)
    dep  <- dplyr::tibble(rbd = e$rbd, clave = paste0(tipo, "|", cod, "|", e$dep), cod = cod)
    dplyr::bind_rows(base, dplyr::filter(dep, !is.na(e$dep)))
  }
  dplyr::bind_rows(
    con_dep("nacional", rep("CL", nrow(e))),
    con_dep("region", e$cod_reg),
    con_dep("comuna", e$cod_com),
    dplyr::tibble(rbd = e$rbd, clave = paste0("slep|", e$cod_slep, "|"), cod = e$cod_slep)
  ) |>
    dplyr::filter(!is.na(.data$cod)) |>
    dplyr::select("rbd", "clave") |>
    dplyr::distinct()
}

# --- Conteos de un territorio y un nivel -----------------------------------------
# f: filas del territorio (alertas_filas con cod_com); cb: cambio del territorio.
alertas_conteos <- function(f, cb, grados, pais_ref) {
  fc <- f[f$comp, , drop = FALSE]
  cuatro <- fc[fc$b >= ALERTAS_CRITICA, , drop = FALSE]
  por_g <- lapply(grados, function(g) {
    fg <- fc[fc$grado == g, , drop = FALSE]
    list(g = g, den = nrow(fg), ins = sum(fg$b >= ALERTAS_CRITICA),
         ref = if (nrow(fg) > 0L) 100 * sum(fg$b >= ALERTAS_CRITICA) / nrow(fg) else NA_real_)
  })
  names(por_g) <- grados
  res_rbd  <- unique(f$rbd[f$res])
  comp_rbd <- unique(fc$rbd)
  comunas <- cuatro |>
    dplyr::distinct(.data$rbd, .data$com_nom) |>
    dplyr::count(.data$com_nom, name = "n")
  if (nrow(comunas) > 0L) {
    comunas <- comunas[order(-comunas$n, comunas$com_nom, method = "radix"), , drop = FALSE]
  }
  cambio <- lapply(grados, function(g) {
    x <- cb[cb$grado == g, , drop = FALSE]
    n <- function(e) sum(x$estado == e)
    list(g = g, a = unname(ALERTAS_ANTERIOR[g]), siguen = n("siguen"), salieron = n("salieron"),
         sincmp = n("sincmp"), sinreg = n("sinreg"), entraron = n("entraron"),
         entraron_sc = n("entraron_sc"))
  })
  list(
    den = length(comp_rbd), ins = length(unique(cuatro$rbd)),
    ins_g = vapply(grados, function(g) length(unique(cuatro$rbd[cuatro$grado == g])), integer(1)),
    dos = sum(table(cuatro$rbd) > 1L),
    por_g = por_g, pais_ref = pais_ref[grados],
    excl = length(setdiff(res_rbd, comp_rbd)),
    comunas = comunas, cambio = cambio,
    n_av = length(unique(f$rbd[!is.na(f$k) & f$k %in% c("salio", "subio", "sobre")])),
    n_al = length(unique(f$rbd[!is.na(f$k) & f$k %in% c("critica", "alta", "seguimiento")])),
    grados = grados)
}

# --- Textos del resumen ----------------------------------------------------------------
# c: conteos; tipo: nacional, region, slep o comuna. Devuelve una lista de
# parrafos (cada uno, el vector alternado de alertas_parrafo_cerrar()).
alertas_parrafos <- function(c, tipo) {
  G <- c$grados
  gn <- alertas_grado_nom(G)
  es_pais <- identical(tipo, "nacional")
  out <- list()
  crit <- " sus cuatro indicadores bajo lo esperado para su grupo socioecon\u00f3mico (GSE)"

  # 1. Cifra principal, desglose por grado y proporcion frente al pais.
  p <- alertas_parrafo_nuevo()
  ult <- unname(ALERTAS_ULTIMA[G])
  intro <- if (length(unique(ult)) == 1L) {
    paste0("En la \u00faltima evaluaci\u00f3n de ", alertas_y(gn), " (", ult[1], "), ")
  } else {
    paste0("En la \u00faltima evaluaci\u00f3n de cada grado (", alertas_y(paste(ult, "en", gn)), "), ")
  }
  p <- alertas_pz(p, intro)
  if (c$den == 0L) {
    p <- alertas_pz(p, "ning\u00fan establecimiento tiene comparaci\u00f3n con su grupo socioecon\u00f3mico (GSE).")
  } else if (c$den == 1L) {
    p <- alertas_pz(p, "el \u00fanico establecimiento", TRUE)
    p <- alertas_pz(p, paste0(" con comparaci\u00f3n ", if (c$ins == 1L) "tiene" else "no tiene", crit, "."))
  } else if (c$ins == 0L) {
    p <- alertas_pz(p, paste0("ninguno de los ", alertas_f(c$den), " establecimientos con comparaci\u00f3n tiene", crit, "."))
  } else {
    if (c$ins == c$den) {
      p <- alertas_pz(p, paste0("los ", alertas_f(c$den), " establecimientos"), TRUE)
    } else {
      p <- alertas_pz(p, paste0(alertas_f(c$ins), " de los ", alertas_f(c$den), " establecimientos"), TRUE)
    }
    p <- alertas_pz(p, paste0(" con comparaci\u00f3n ", alertas_pl(c$ins, "tiene", "tienen"), crit))
    if (length(G) > 1L) {
      con <- G[c$ins_g > 0L]
      if (length(con) > 1L) {
        p <- alertas_pz(p, paste0(": ", alertas_y(paste(alertas_f(c$ins_g[con]), "en", alertas_grado_nom(con)))))
        if (c$dos > 0L) {
          p <- alertas_pz(p, paste0("; ", alertas_f(c$dos),
                                    alertas_pl(c$dos, " est\u00e1 en los dos grados", " est\u00e1n en los dos grados")))
        }
      } else {
        p <- alertas_pz(p, paste0(", ", alertas_pl(c$ins, "", "todos "), "en ", alertas_grado_nom(con)))
      }
    }
    p <- alertas_pz(p, ".")
  }
  gs <- G[vapply(G, function(g) c$por_g[[g]]$den > 0L, logical(1))]
  if (c$ins > 0L && c$den > 1L && length(gs) == 1L) {
    g <- gs
    p <- alertas_pz(p, " Es el ")
    p <- alertas_pz(p, alertas_pct(c$por_g[[g]]$ref), TRUE)
    p <- alertas_pz(p, paste0(" de los establecimientos con comparaci\u00f3n",
                              if (length(G) > 1L) paste0(" en ", alertas_grado_nom(g)) else "",
                              if (es_pais) "." else paste0("; en el pa\u00eds, el ", alertas_pct(c$pais_ref[[g]]), ".")))
  } else if (c$ins > 0L && c$den > 1L && length(gs) > 1L) {
    exceso <- vapply(gs, function(g) c$por_g[[g]]$ref - c$pais_ref[[g]], numeric(1))
    g_max <- if (es_pais) NA_character_ else gs[which.max(exceso)]
    p <- alertas_pz(p, " Por grado, la proporci\u00f3n es de ")
    for (i in seq_along(gs)) {
      g <- gs[i]
      if (i > 1L) p <- alertas_pz(p, if (i == length(gs)) " y " else ", ")
      marca <- !is.na(g_max) && g == g_max && exceso[[g]] > 0
      p <- alertas_pz(p, paste0(alertas_pct(c$por_g[[g]]$ref), " en ", alertas_grado_nom(g)), marca)
    }
    p <- alertas_pz(p, if (es_pais) "." else
      paste0("; en el pa\u00eds, de ", alertas_y(vapply(gs, function(g) alertas_pct(c$pais_ref[[g]]), character(1))), "."))
  }
  out[[length(out) + 1L]] <- alertas_parrafo_cerrar(p)

  # 2. Cambio frente a la evaluacion anterior.
  p <- alertas_parrafo_nuevo()
  incl <- Filter(function(x) (x$siguen + x$salieron + x$sincmp + x$sinreg + x$entraron + x$entraron_sc) > 0L, c$cambio)
  max_entr <- max(c(0L, vapply(incl, function(x) x$entraron, integer(1))))
  for (i in seq_along(incl)) {
    x <- incl[[i]]
    gnx <- alertas_grado_nom(x$g)
    antes <- x$siguen + x$salieron + x$sincmp + x$sinreg
    if (i > 1L) p <- alertas_pz(p, " ")
    if (antes == 0L) {
      n <- x$entraron + x$entraron_sc
      p <- alertas_pz(p, paste0("En ", gnx, ", ning\u00fan establecimiento ten\u00eda en ", x$a,
                                " sus cuatro indicadores bajo su GSE; hoy ", alertas_est(n),
                                alertas_pl(n, " s\u00ed los tiene.", " s\u00ed los tienen.")))
      next
    }
    p <- alertas_pz(p, paste0("En ", gnx, ", ", alertas_est(antes), alertas_pl(antes, " ten\u00eda", " ten\u00edan"),
                              " en ", x$a, " sus cuatro indicadores bajo su GSE; hoy "))
    partes <- list()
    if (x$siguen > 0L) partes[[length(partes) + 1L]] <- list(t = if (x$siguen == antes) {
      alertas_pl(antes, "sigue en esa condici\u00f3n", paste0("los ", alertas_f(antes), " siguen en esa condici\u00f3n"))
    } else paste0(alertas_f(x$siguen), alertas_pl(x$siguen, " sigue", " siguen"), " en esa condici\u00f3n"), m = FALSE)
    if (x$salieron > 0L) {
      if (x$salieron == antes && antes > 1L) {
        # Se marca solo si ningun grado del parrafo marca a los que entraron (una o dos marcas por parrafo).
        partes[[length(partes) + 1L]] <- list(t = c("ninguno de ellos", " est\u00e1 en esa condici\u00f3n"),
                                              m = c(max_entr <= 1L, FALSE))
      } else if (x$salieron == antes) {
        partes[[length(partes) + 1L]] <- list(t = "ya no est\u00e1 en esa condici\u00f3n", m = FALSE)
      } else {
        partes[[length(partes) + 1L]] <- list(t = paste0(alertas_f(x$salieron), if (x$siguen > 0L)
          alertas_pl(x$salieron, " ya no lo est\u00e1", " ya no lo est\u00e1n") else
          alertas_pl(x$salieron, " ya no est\u00e1 en esa condici\u00f3n", " ya no est\u00e1n en esa condici\u00f3n")), m = FALSE)
      }
    }
    if (x$sincmp > 0L) partes[[length(partes) + 1L]] <- list(t = paste0(alertas_f(x$sincmp),
      alertas_pl(x$sincmp, " ya no tiene", " ya no tienen"), " comparaci\u00f3n con su GSE"), m = FALSE)
    if (x$sinreg > 0L) partes[[length(partes) + 1L]] <- list(t = paste0(alertas_f(x$sinreg),
      alertas_pl(x$sinreg, " ya no tiene", " ya no tienen"), " resultados"), m = FALSE)
    for (j in seq_along(partes)) {
      if (j > 1L) p <- alertas_pz(p, if (j == length(partes)) " y " else ", ")
      for (h in seq_along(partes[[j]]$t)) p <- alertas_pz(p, partes[[j]]$t[h], partes[[j]]$m[h])
    }
    if (x$entraron > 0L) {
      p <- alertas_pz(p, ", pero ")
      txt <- if (x$entraron == 1L) "otro establecimiento" else alertas_est(x$entraron)
      p <- alertas_pz(p, txt, x$entraron == max_entr && max_entr > 1L)
      p <- alertas_pz(p, alertas_pl(x$entraron, " que no lo estaba ahora s\u00ed lo est\u00e1",
                                    " que no lo estaban ahora s\u00ed lo est\u00e1n"))
    }
    if (x$entraron_sc > 0L) {
      p <- alertas_pz(p, if (x$entraron > 0L) ", y " else ", pero ")
      p <- alertas_pz(p, paste0(alertas_est(x$entraron_sc),
        alertas_pl(x$entraron_sc, paste0(" que en ", x$a, " no ten\u00eda comparaci\u00f3n con su GSE ahora lo est\u00e1"),
                   paste0(" que en ", x$a, " no ten\u00edan comparaci\u00f3n con su GSE ahora lo est\u00e1n"))))
    }
    p <- alertas_pz(p, ".")
  }
  if (length(incl) > 0L) {
    p <- alertas_pz(p, " En cada evaluaci\u00f3n responden estudiantes distintos.")
    out[[length(out) + 1L]] <- alertas_parrafo_cerrar(p)
  }

  # 3. Donde estan (si el territorio tiene mas de una comuna) y quienes quedan fuera.
  p <- alertas_parrafo_nuevo()
  cs <- c$comunas
  if (c$ins > 0L && !identical(tipo, "comuna") && nrow(cs) > 0L) {
    if (nrow(cs) == 1L) {
      p <- alertas_pz(p, alertas_pl(c$ins, paste0("Ese establecimiento est\u00e1 en ", cs$com_nom[1], "."),
                                    paste0("Los ", alertas_f(c$ins), " est\u00e1n en ", cs$com_nom[1], ".")))
    } else {
      vis <- utils::head(cs, ALERTAS_MAX_COMUNAS)
      resto <- if (nrow(cs) > ALERTAS_MAX_COMUNAS) cs[-seq_len(ALERTAS_MAX_COMUNAS), , drop = FALSE] else cs[0, , drop = FALSE]
      p <- alertas_pz(p, paste0("De esos ", alertas_f(c$ins), ", "))
      for (i in seq_len(nrow(vis))) {
        if (i > 1L) p <- alertas_pz(p, if (i == nrow(vis) && nrow(resto) == 0L) " y " else ", ")
        if (i == 1L) {
          p <- alertas_pz(p, paste0(alertas_f(vis$n[i]), alertas_pl(vis$n[i], " est\u00e1", " est\u00e1n"),
                                    " en ", vis$com_nom[i]), TRUE)
        } else {
          p <- alertas_pz(p, paste0(alertas_f(vis$n[i]), " en ", vis$com_nom[i]))
        }
      }
      if (nrow(resto) > 0L) {
        p <- alertas_pz(p, paste0(" y ", alertas_f(sum(resto$n)), " en ",
                                  alertas_pl(nrow(resto), "otra comuna", paste0("otras ", alertas_f(nrow(resto)), " comunas"))))
      }
      p <- alertas_pz(p, ".")
    }
  }
  if (c$excl > 0L) {
    p <- alertas_pz(p, if (length(p$t) > 0L) " Adem\u00e1s, " else "Adem\u00e1s, ")
    p <- alertas_pz(p, alertas_est(c$excl), TRUE)
    p <- alertas_pz(p, paste0(alertas_pl(c$excl, " tiene", " tienen"),
                              " resultados sin comparaci\u00f3n con su GSE (la Agencia no la informa) y ",
                              alertas_pl(c$excl, "queda fuera del total.", "quedan fuera del total.")))
  }
  if (length(p$t) > 0L) out[[length(out) + 1L]] <- alertas_parrafo_cerrar(p)

  # 4. Avances y alertas.
  p <- alertas_parrafo_nuevo()
  if (c$n_av == 0L && c$n_al == 0L) {
    p <- alertas_pz(p, "Ning\u00fan establecimiento tiene un avance ni una alerta.")
  } else if (c$n_av == 0L) {
    p <- alertas_pz(p, "Ning\u00fan establecimiento tiene un avance, y ")
    p <- alertas_pz(p, alertas_f(c$n_al), TRUE)
    p <- alertas_pz(p, paste0(alertas_pl(c$n_al, " tiene una alerta", " tienen una alerta"),
                              ". Elige una tarjeta para filtrar la tabla."))
  } else if (c$n_al == 0L) {
    p <- alertas_pz(p, alertas_f(c$n_av), TRUE)
    p <- alertas_pz(p, paste0(alertas_pl(c$n_av, " establecimiento tiene un avance", " establecimientos tienen un avance"),
                              " y ninguno tiene una alerta. Elige una tarjeta para filtrar la tabla."))
  } else {
    p <- alertas_pz(p, alertas_f(c$n_av), TRUE)
    p <- alertas_pz(p, alertas_pl(c$n_av, " establecimiento tiene un avance y ", " establecimientos tienen un avance y "))
    p <- alertas_pz(p, alertas_f(c$n_al), TRUE)
    p <- alertas_pz(p, " una alerta. Elige una tarjeta para filtrar la tabla.")
  }
  out[[length(out) + 1L]] <- alertas_parrafo_cerrar(p)
  out
}

# Grados de un nivel del selector.
alertas_grados_nivel <- function(nivel) {
  if (identical(nivel, "todos")) ALERTAS_GRADOS else ALERTAS_GRADOS[ALERTAS_NIVEL[ALERTAS_GRADOS] == nivel]
}

# --- Bloque del payload ------------------------------------------------------------------
# P: idps_largo; est: establecimientos del motor (rbd, cod_com, cod_reg, cod_slep,
# cod_depe2); comunas: catalogo de comunas del motor (cod, nom).
# Devuelve la lista que el paso 35 serializa en __ALERTAS_DATA__:
#   meta (grados, anios, referencia nacional por grado), filas (columnar, solo las
#   filas con avance o alerta), resumen (parrafos por clave de territorio y nivel)
#   y vacio (parrafos de un territorio sin establecimientos con dato).
alertas_bloque <- function(P, est, comunas) {
  f <- alertas_filas(P) |>
    dplyr::inner_join(dplyr::select(est, "rbd", "cod_com"), by = "rbd") |>
    dplyr::left_join(dplyr::transmute(comunas, cod_com = .data$cod,
                                      com_nom = vapply(.data$nom, alertas_tc, character(1))),
                     by = "cod_com")
  cb <- alertas_cambio_base(P) |>
    dplyr::semi_join(dplyr::select(est, "rbd"), by = "rbd")
  fc <- f[f$comp, , drop = FALSE]
  pais_ref <- vapply(ALERTAS_GRADOS, function(g) {
    fg <- fc[fc$grado == g, , drop = FALSE]
    100 * sum(fg$b >= ALERTAS_CRITICA) / nrow(fg)
  }, numeric(1))

  claves <- alertas_claves(est)
  tipos <- sub("\\|.*$", "", unique(claves$clave))
  f_k  <- dplyr::inner_join(claves, f, by = "rbd", relationship = "many-to-many")
  cb_k <- dplyr::inner_join(claves, cb, by = "rbd", relationship = "many-to-many")
  f_sp  <- split(f_k, f_k$clave)
  cb_sp <- split(cb_k, cb_k$clave)
  vacio_cb <- cb[0, , drop = FALSE]
  resumen <- lapply(names(f_sp), function(cl) {
    tipo <- sub("\\|.*$", "", cl)
    fk <- f_sp[[cl]]; ck <- if (is.null(cb_sp[[cl]])) vacio_cb else cb_sp[[cl]]
    stats::setNames(lapply(ALERTAS_NIVELES, function(nv) {
      G <- alertas_grados_nivel(nv)
      alertas_parrafos(alertas_conteos(fk[fk$grado %in% G, , drop = FALSE],
                                       ck[ck$grado %in% G, , drop = FALSE], G, pais_ref), tipo)
    }), ALERTAS_NIVELES)
  })
  names(resumen) <- names(f_sp)
  vacio <- stats::setNames(lapply(ALERTAS_NIVELES, function(nv) {
    G <- alertas_grados_nivel(nv)
    alertas_parrafos(alertas_conteos(f[0, , drop = FALSE], vacio_cb, G, pais_ref), "comuna")
  }), ALERTAS_NIVELES)

  t <- f[!is.na(f$k), , drop = FALSE]
  t <- t[order(t$rbd, match(t$grado, ALERTAS_GRADOS), method = "radix"), , drop = FALSE]
  det <- alertas_detalle(t$k, t$a, t$y, t$b, t$s, t$sube, t$bp)
  Encoding(det) <- "UTF-8"
  list(
    meta = list(grados = ALERTAS_GRADOS, ultima = as.list(ALERTAS_ULTIMA),
                anterior = as.list(ALERTAS_ANTERIOR), nivel = as.list(ALERTAS_NIVEL),
                pais = as.list(round(pais_ref, 1)), clases = ALERTAS_CLASES),
    filas = list(rows = nrow(t), rbd = I(t$rbd), g = I(t$grado), k = I(t$k), b = I(as.integer(t$b)),
                 s = I(as.integer(t$s)), m = I(t$m), pr = I(t$pr), dg = I(t$dg), det = I(det)),
    resumen = resumen,
    vacio = vacio)
}
