# 50_comparar_intermedios.R
# -----------------------------------------------------------------------------
# Anexo del encargo slep_proximo_anio_filtro (slep_idps). Compara los cuatro parquet que
# escribe 33_construir_catalogos.R (en el arbol) con su version en HEAD, por
# contenido y por md5, y escribe solo lineas clave=valor: conteos, banderas y
# anios. Nunca imprime un RBD, un nombre ni un codigo de territorio.
#
# Uso, desde la raiz del repo:
#   Rscript <expediente>/anexos/50_comparar_intermedios.R
#
# Para comunas, establecimientos y catalogo: contenido_igual (1 = mismas filas,
# columnas, tipos y valores que en HEAD) y md5_igual. Para sleps_chile: las
# filas de HEAD intactas, cuantas filas y SLEP nuevos, y sus anios de traspaso.
# El archivo temporal con la version de HEAD lo crea y lo borra este script.
# -----------------------------------------------------------------------------

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8()

dir_int <- file.path("40_salidas", "intermedios")

leer_head <- function(ruta) {
  tmp <- tempfile(fileext = ".parquet")
  on.exit(unlink(tmp))
  st <- system2("git", c("--no-pager", "cat-file", "blob", paste0("HEAD:", ruta)), stdout = tmp)
  stopifnot("git cat-file fallo" = identical(as.integer(st), 0L))
  list(df = as.data.frame(arrow::read_parquet(tmp)), md5 = unname(tools::md5sum(tmp)))
}

for (f in c("comunas_chile", "establecimientos_chile", "catalogo_idps")) {
  ruta <- file.path(dir_int, paste0(f, ".parquet"))
  h <- leer_head(ruta)
  a <- as.data.frame(arrow::read_parquet(here::here(ruta)))
  cat(sprintf("%s_filas=%d\n", f, nrow(a)))
  cat(sprintf("%s_contenido_igual=%d\n", f, as.integer(identical(h$df, a))))
  cat(sprintf("%s_md5_igual=%d\n", f, as.integer(identical(h$md5, unname(tools::md5sum(here::here(ruta)))))))
}

ruta <- file.path(dir_int, "sleps_chile.parquet")
h <- leer_head(ruta)$df
a <- as.data.frame(arrow::read_parquet(here::here(ruta)))
clave <- function(x) do.call(paste, c(lapply(x, as.character), sep = "\t"))
kh <- clave(h)
ka <- clave(a)
cat(sprintf("sleps_columnas_iguales=%d\n", as.integer(identical(names(h), names(a)) &&
                                                     identical(vapply(h, class, ""), vapply(a, class, "")))))
cat(sprintf("sleps_filas_head=%d\n", nrow(h)))
cat(sprintf("sleps_filas_arbol=%d\n", nrow(a)))
cat(sprintf("sleps_filas_head_intactas=%d\n", as.integer(all(kh %in% ka))))
nuevas <- a[!(ka %in% kh), , drop = FALSE]
cat(sprintf("sleps_filas_nuevas=%d\n", nrow(nuevas)))
cat(sprintf("sleps_slep_nuevos=%d\n", length(setdiff(unique(a$cod_slep), unique(h$cod_slep)))))
cat(sprintf("sleps_comunas_nuevas=%d\n", length(unique(nuevas$cod_com_rbd))))
cat(sprintf("sleps_anios_nuevos=%s\n", paste(sort(unique(nuevas$anio_traspaso)), collapse = ",")))
cat(sprintf("sleps_con_dos_anios=%d\n", sum(table(unique(a[c("cod_slep", "anio_traspaso")])$cod_slep) > 1L)))
cat("codigo=0\n")
