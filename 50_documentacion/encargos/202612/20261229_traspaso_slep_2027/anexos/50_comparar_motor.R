# =============================================================================
# 50_comparar_motor.R: que cambia entre dos motores, bloque por bloque.
# Uso, desde la raiz y con renv: Rscript <este archivo> <antes.html> <despues.html>
# Imprime una linea de conteos y otra con el resultado. No imprime RBD ni nombres.
# Esperado del encargo: solo cambian el SLEP de los establecimientos de las comunas
# de la correccion y el resumen de alertas de sus cuatro SLEP; ninguna cifra.
# =============================================================================
source(here::here("10_utils", "10_locale.R"))
invisible(utils::capture.output(asegurar_locale_utf8("50_comparar_motor"), type = "message"))
source(here::here("tests", "verificar_motor_helpers.R"))
a <- commandArgs(trailingOnly = TRUE)
stopifnot(length(a) == 2L, file.exists(a))
leer <- function(r) {
  h <- leer_html(r)
  m <- regmatches(h, regexpr('ALERTAS_B64 = "[A-Za-z0-9+/=]+"', h, useBytes = TRUE))
  b <- sub('"$', "", sub('^ALERTAS_B64 = "', "", m, useBytes = TRUE), useBytes = TRUE)
  j <- rawToChar(memDecompress(jsonlite::base64_dec(b), type = "gzip")); Encoding(j) <- "UTF-8"
  list(d = jsonlite::fromJSON(extraer_payload(h)), a = jsonlite::fromJSON(j, simplifyVector = FALSE))
}
x <- leer(a[1]); y <- leer(a[2])
x$d$meta$fecha_generacion <- y$d$meta$fecha_generacion <- NULL
stopifnot(identical(names(x$d), names(y$d)))
bloques <- names(x$d)[!vapply(names(x$d), function(n) identical(x$d[[n]], y$d[[n]]), logical(1))]
ex <- x$d$establecimientos; ey <- y$d$establecimientos
stopifnot(identical(ex$rbd, ey$rbd), identical(names(ex), names(ey)))
cols <- names(ex)[!vapply(names(ex), function(n) identical(ex[[n]], ey[[n]]), logical(1))]
sx <- as.character(ex$cod_slep); sy <- as.character(ey$cod_slep)
dif <- which(!mapply(identical, sx, sy))
corr <- readr::read_delim(here::here("20_insumos", "auxiliares", "correccion_traspaso_slep.csv"), delim = ";",
                          col_types = readr::cols(.default = "c"), progress = FALSE)
a_na <- sum(is.na(sy[dif]))
en_c <- sum(as.character(ex$cod_com[dif]) %in% corr$cod_com_rbd)
rx <- x$a$resumen; ry <- y$a$resumen
stopifnot(identical(names(rx), names(ry)))
kr <- names(rx)[!vapply(names(rx), function(n) identical(rx[[n]], ry[[n]]), logical(1))]
otros <- setdiff(names(x$a), "resumen")
alo <- otros[!vapply(otros, function(n) identical(x$a[[n]], y$a[[n]]), logical(1))]
u <- function(v) if (length(v) == 0L) "ninguno" else paste(v, collapse = ",")
cat(sprintf("bloques=%s columnas=%s establecimientos=%d sin_slep=%d en_comunas_corregidas=%d\n", u(bloques), u(cols), length(dif), a_na, en_c))
cat(sprintf("alertas_resumen=%s alertas_otros=%s comparados=%d,%d\n", u(sort(kr, method = "radix")), u(alo), nrow(ex), length(rx)))
