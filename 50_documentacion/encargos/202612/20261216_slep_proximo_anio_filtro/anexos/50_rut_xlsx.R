# 50_rut_xlsx.R
# -----------------------------------------------------------------------------
# Anexo del encargo slep_proximo_anio_filtro (slep_idps). Cuenta las celdas de un xlsx
# que calzan con el patron de RUT del gancho pre-push (R3) y prueba en el mismo
# turno que el patron dispara sobre un caso plantado y calla sobre su gemelo.
# Escribe solo lineas clave=valor; nunca imprime el valor de una celda.
#
# Uso, desde la raiz del repo:
#   Rscript <expediente>/anexos/50_rut_xlsx.R <ruta_xlsx>
# -----------------------------------------------------------------------------

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8()

args <- commandArgs(trailingOnly = TRUE)
stopifnot("Se espera 1 argumento" = length(args) == 1L)
ruta <- args[[1]]

# Patron de R3 (githooks/pre-push del kit, RUT_RE), en sintaxis de R.
RUT_RE <- "(^|[^0-9])[0-9]{1,2}\\.?[0-9]{3}\\.?[0-9]{3}-[0-9kK]([^0-9]|$)"

# Control positivo: el caso plantado se arma por piezas para que este archivo
# no calce con el patron que vigila el gancho.
plantado <- paste0("1", "2.345.678", "-", "5")
gemelo <- paste0("1", "2.345.678")
cat(sprintf("control_dispara=%d\n", as.integer(grepl(RUT_RE, plantado))))
cat(sprintf("control_gemelo_en_falso=%d\n", as.integer(grepl(RUT_RE, gemelo))))

hojas <- readxl::excel_sheets(ruta)
cat(sprintf("hojas=%d\n", length(hojas)))
celdas <- 0L
calces <- 0L
for (h in hojas) {
  x <- readxl::read_excel(ruta, sheet = h, col_types = "text", col_names = FALSE)
  v <- unlist(x, use.names = FALSE)
  v <- v[!is.na(v)]
  celdas <- celdas + length(v)
  calces <- calces + sum(grepl(RUT_RE, v))
}
cat(sprintf("celdas_leidas=%d\n", celdas))
cat(sprintf("rut_celdas=%d\n", calces))
cat("codigo=0\n")
