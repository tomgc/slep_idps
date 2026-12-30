# Revision independiente del catalogo (FASE R), sin 10_traspaso_slep.R ni el paso 33.
# Uso, desde la raiz y con renv: Rscript <este archivo> catalogo | plantado
# Imprime conteos y nombres de SLEP; ningun RBD ni nombre de establecimiento.
modo <- commandArgs(trailingOnly = TRUE)[1]
aux <- "20_insumos/auxiliares/"
if (modo == "catalogo") {
  S <- as.data.frame(arrow::read_parquet("40_salidas/intermedios/sleps_chile.parquet"))
  for (n in c("Antofagasta", "Valle Cachapoal", "La Quebrada", "Talagante", "Costa Central")) {
    x <- S[S$nombre_slep == n, ]; cat(n, "=", length(unique(x$cod_com_rbd)), ",", length(unique(x$rbd)), "\n", sep = "")
  }
  # El catalogo, armado de nuevo con las cinco comunas escritas a mano.
  p <- as.data.frame(readxl::read_excel(paste0(aux, "20261126_directorio_slep_total_comuna.xlsx"), sheet = "Sheet 1", col_types = "text"))
  am <- p$agno_mes_traspaso_educ; am[p$cod_com_rbd %in% c("2102", "2103", "6115", "13120", "13605")] <- "2035-1"
  z <- do.call(rbind, strsplit(am, "-")); t <- as.integer(z[, 1]) * 12L + as.integer(z[, 2])
  d <- read.csv2(paste0(aux, "directorio_oficial_ee_publico.csv"), colClasses = "character", fileEncoding = "UTF-8-BOM", quote = "\"")
  d <- d[d$ESTADO_ESTAB == "1" & d$MATRICULA == "1", ]
  i <- match(as.character(as.integer(d$COD_COM_RBD)), p$cod_com_rbd); corte <- 2025L * 12L + 7L
  ok <- !is.na(i) & ((d$COD_DEPE == "6" & t[i] <= corte) | (d$COD_DEPE %in% c("1", "2") & t[i] > corte & t[i] <= 2027L * 12L + 12L))
  mio <- paste(p$cod_slep[i], p$cod_com_rbd[i], d$RBD, sep = ";")[ok]
  cat("rehecho=", length(mio), " igual_al_catalogo=", setequal(mio, paste(S$cod_slep, S$cod_com_rbd, S$rbd, sep = ";")), "\n", sep = "")
  m27 <- sort(mio[as.integer(z[i, 1])[ok] == 2027L], method = "radix")
  f <- tempfile(); con <- file(f, "wb"); writeLines(m27, con, sep = "\n"); close(con)
  cat("conjunto_2027=", length(m27), " md5=", unname(tools::md5sum(f)), "\n", sep = "")
} else {
  # Caso plantado: 2026-1 por 2027-1 en la fila de Mejillones, en una copia.
  source("10_utils/10_traspaso_slep.R")
  l <- readLines(RUTA_CORRECCION, encoding = "UTF-8"); k <- grep("^2102;", l)
  l[k] <- sub(";2027-1;", ";2026-1;", l[k], fixed = TRUE)
  copia <- "50_documentacion/encargos/202612/20261229_traspaso_slep_2027/anexos/trabajo/50_correccion_plantada.txt"
  con <- file(copia, "wb"); writeLines(enc2utf8(l), con, sep = "\n", useBytes = TRUE); close(con)
  p <- as.data.frame(readxl::read_excel(paste0(aux, "20261126_directorio_slep_total_comuna.xlsx"), sheet = "Sheet 1", col_types = "text"))
  prueba <- function(r) tryCatch({ traspaso_corregir(p$cod_com_rbd, p$agno_mes_traspaso_educ, traspaso_leer_correccion(r)); "pasa" },
                                 error = function(e) conditionMessage(e))
  cat("real: ", prueba(RUTA_CORRECCION), "\nplantada: ", prueba(copia), "\n", sep = "")
}
