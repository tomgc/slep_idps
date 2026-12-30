# =============================================================================
# 50_comparar_intermedios.R: el contenido de los intermedios que reescribe el paso
# 33, contra los de la partida (HEAD al abrir el encargo, que recibe como argumento).
# Uso, desde la raiz y con renv: Rscript <este archivo> <commit de partida>
# Imprime conteos y nombres de archivo; ningun RBD.
# =============================================================================
source(here::here("10_utils", "10_locale.R"))
invisible(utils::capture.output(asegurar_locale_utf8("50_comparar_intermedios"), type = "message"))
base <- commandArgs(trailingOnly = TRUE)[1]
dir_i <- "40_salidas/intermedios"
antes <- function(f) {
  t <- tempfile(fileext = ".parquet")
  stopifnot(system2("git", c("show", paste0(base, ":", dir_i, "/", f)), stdout = t) == 0L)
  as.data.frame(arrow::read_parquet(t, mmap = FALSE))
}
hoy <- function(f) as.data.frame(arrow::read_parquet(here::here(dir_i, f), mmap = FALSE))
iguales <- c("catalogo_idps.parquet", "comunas_chile.parquet", "establecimientos_chile.parquet")
n <- sum(vapply(iguales, function(f) identical(antes(f), hoy(f)), logical(1)))
a <- antes("sleps_chile.parquet"); b <- hoy("sleps_chile.parquet")
llave <- function(x) do.call(paste, c(x, sep = "|"))
fuera <- a[!llave(a) %in% llave(b), ]
corr <- readr::read_delim(here::here("20_insumos", "auxiliares", "correccion_traspaso_slep.csv"), delim = ";",
                          col_types = readr::cols(.default = "c"), progress = FALSE)
cat(sprintf("mismo_contenido=%d de %d\n", n, length(iguales)))
cat(sprintf("sleps_antes=%d sleps_hoy=%d salen=%d salen_en_correccion=%d entran=%d\n", nrow(a), nrow(b), nrow(fuera),
            sum(fuera$cod_com_rbd %in% corr$cod_com_rbd), sum(!llave(b) %in% llave(a))))
