# 50_comparar_payload.R
# -----------------------------------------------------------------------------
# Anexo del encargo slep_proximo_anio_dc1 (slep_idps). Compara el payload de dos
# motores IDPS (antes y despues del cambio de la rama prospectiva de SLEP) y
# escribe solo lineas clave=valor: conteos, banderas y un md5. Nunca imprime un
# RBD, un nombre de establecimiento ni un codigo o nombre de territorio.
#
# Uso, desde la raiz del repo:
#   Rscript 50_documentacion/encargos/<AAAAMM>/<expediente>/anexos/50_comparar_payload.R \
#     <html_antes> <html_despues> <xlsx_directorio_slep> <anio_datos_vigente> <anio_en_curso>
#
# Criterio que sostiene (lo juzga el encargo, no este script):
#   - toda clave del payload distinta de sleps y establecimientos, identica
#     (meta, salvo fecha_generacion);
#   - establecimientos: mismas filas, mismo orden y mismas columnas; solo
#     cod_slep cambia, y solo de NA a un SLEP con traspaso en
#     (anio_datos_vigente, anio_en_curso + 1];
#   - sleps: las filas previas, intactas; las nuevas, todas de esos SLEP.
# Termina con codigo=0 si pudo leer los dos payloads; las banderas dicen el resto.
# -----------------------------------------------------------------------------

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8()

args <- commandArgs(trailingOnly = TRUE)
stopifnot("Se esperan 5 argumentos" = length(args) == 5L)
html_antes <- args[[1]]
html_despues <- args[[2]]
xlsx_dir <- args[[3]]
anio_datos <- as.integer(args[[4]])
anio_curso <- as.integer(args[[5]])

leer_payload <- function(ruta) {
  html <- rawToChar(readBin(ruta, what = "raw", n = file.size(ruta)))
  m <- regmatches(html, gregexpr('Uint8Array\\.from\\(atob\\("[A-Za-z0-9+/=]+"\\)', html, useBytes = TRUE))[[1]]
  stopifnot("No hay exactamente un payload" = length(m) == 1L)
  b64 <- sub('"\\)$', "", sub('^Uint8Array\\.from\\(atob\\("', "", m, useBytes = TRUE), useBytes = TRUE)
  json <- rawToChar(memDecompress(jsonlite::base64_dec(b64), type = "gzip"))
  Encoding(json) <- "UTF-8"
  jsonlite::fromJSON(json)
}

a <- leer_payload(html_antes)
d <- leer_payload(html_despues)

linea <- function(clave, valor) cat(sprintf("%s=%s\n", clave, valor))

claves_a <- names(a)
claves_d <- names(d)
linea("claves_iguales", as.integer(identical(claves_a, claves_d)))

otras <- setdiff(claves_a, c("meta", "sleps", "establecimientos"))
distintas <- otras[!vapply(otras, \(k) identical(a[[k]], d[[k]]), logical(1))]
linea("otras_claves", length(otras))
linea("otras_claves_distintas", length(distintas))

meta_a <- a$meta
meta_d <- d$meta
meta_a$fecha_generacion <- NULL
meta_d$fecha_generacion <- NULL
linea("meta_igual_sin_fecha", as.integer(identical(meta_a, meta_d)))

# Universo de SLEP prospectivos admitidos, desde el directorio de SLEP por comuna.
dir_slep <- readxl::read_excel(xlsx_dir, sheet = "Sheet 1", col_types = "text")
stopifnot("Lectura truncada del directorio de SLEP" = nrow(dir_slep) > 0L)
dir_slep$anio <- suppressWarnings(as.integer(sub("-.*$", "", dir_slep$agno_mes_traspaso_educ)))
rama_prosp <- dir_slep$anio > anio_datos & dir_slep$anio <= anio_curso + 1L
anio_por_comuna <- stats::setNames(dir_slep$anio, as.character(dir_slep$cod_com_rbd))

# establecimientos
ea <- a$establecimientos
ed <- d$establecimientos
linea("estab_filas_antes", nrow(ea))
linea("estab_filas_despues", nrow(ed))
mismas_filas <- nrow(ea) == nrow(ed) && identical(ea$rbd, ed$rbd) && identical(names(ea), names(ed))
linea("estab_mismas_filas_y_orden", as.integer(mismas_filas))
if (mismas_filas) {
  cols_sin_slep <- setdiff(names(ea), "cod_slep")
  linea("estab_columnas_sin_slep_identicas",
        as.integer(identical(ea[cols_sin_slep], ed[cols_sin_slep])))
  previos <- !is.na(ea$cod_slep)
  linea("estab_con_slep_antes", sum(previos))
  linea("estab_con_slep_despues", sum(!is.na(ed$cod_slep)))
  linea("estab_slep_previo_cambiado", sum(previos & (is.na(ed$cod_slep) | ea$cod_slep != ed$cod_slep)))
  nuevos <- is.na(ea$cod_slep) & !is.na(ed$cod_slep)
  linea("estab_slep_asignado_nuevo", sum(nuevos))
  anio_nuevo <- unname(anio_por_comuna[ed$cod_com[nuevos]])
  linea("estab_nuevo_fuera_de_rama", sum(is.na(anio_nuevo) | anio_nuevo <= anio_datos | anio_nuevo > anio_curso + 1L))
  linea("comunas_con_slep_nuevo", length(unique(ed$cod_com[nuevos])))
}

# sleps
sa <- a$sleps
sd <- d$sleps
linea("sleps_antes", nrow(sa))
linea("sleps_despues", nrow(sd))
clave_fila <- \(x) do.call(paste, c(lapply(x[c("cod_slep", "nombre_slep", "cod_reg", "anio_traspaso")], as.character), sep = "\t"))
fa <- clave_fila(sa)
fd <- clave_fila(sd)
linea("sleps_previos_intactos", as.integer(all(fa %in% fd)))
sl_nuevos <- sd[!(fd %in% fa), , drop = FALSE]
linea("sleps_nuevos", nrow(sl_nuevos))
linea("sleps_nuevos_codigos_distintos", length(unique(sl_nuevos$cod_slep)))
linea("sleps_nuevos_anio", paste(sort(unique(sl_nuevos$anio_traspaso)), collapse = ","))
admitidos <- unique(as.character(dir_slep$cod_slep[rama_prosp]))
linea("sleps_nuevos_fuera_de_rama", sum(!(sl_nuevos$cod_slep %in% admitidos)))
linea("sleps_nuevos_md5", unclass(as.character(openssl::md5(paste(sort(sl_nuevos$cod_slep), collapse = ",")))))
linea("sleps_con_dos_anios", sum(table(unique(sd[c("cod_slep", "anio_traspaso")])$cod_slep) > 1L))
linea("codigo", 0L)
