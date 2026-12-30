# =============================================================================
# 50_kit.R: lee los argumentos de la entrada estandar, uno por linea en UTF-8, y
# llama con ellos a la funcion principal de log_encargo.R o de medir.R del kit.
# Lo llama 50_kit.sh, que dice por que. No cambia nada del kit: carga sus
# archivos y usa sus funciones. Solo R base. Fuente en ASCII.
# Fecha: 2026-12-28.
# =============================================================================
KX <- new.env()
KX$modo <- commandArgs(trailingOnly = TRUE)[1]
KX$con <- file("stdin", open = "r", encoding = "UTF-8")
KX$args <- readLines(KX$con, warn = FALSE)
close(KX$con)
KX$args <- enc2utf8(sub("\r$", "", KX$args))
KX$kit <- file.path(Sys.getenv("HERRAMIENTAS_DEV_PATH"), "encargos_autonomos")
if (!file.exists(file.path(KX$kit, "log_encargo.R"))) stop("HERRAMIENTAS_DEV_PATH no lleva al kit.", call. = FALSE)

#' Carga un script del kit sin correrlo. Los del kit se ubican por la linea
#' --file= de Rscript: aqui se les da la suya, para que encuentren sus piezas.
KX$cargar <- function(archivo) {
  ruta <- file.path(KX$kit, archivo)
  e <- new.env(parent = globalenv())
  assign("commandArgs", function(trailingOnly = FALSE) if (trailingOnly) character(0) else paste0("--file=", ruta), envir = e)
  sys.source(ruta, envir = e)
  e
}

if (KX$modo == "eco") {
  cat(KX$args, sep = "\n")
} else if (KX$modo == "medir") {
  KX$cargar("medir.R")$main(KX$args)
} else if (KX$modo == "log") {
  KX$e <- KX$cargar("log_encargo.R")
  quit(save = "no", status = tryCatch({ cat(KX$e$main(KX$args), sep = "\n"); 0L },
    falta = function(e) { cat("FALTA: ", conditionMessage(e), "\n", sep = ""); 1L },
    uso = function(e) { cat("USO: ", conditionMessage(e), "\n", sep = ""); 2L },
    error = function(e) { cat("ERROR: ", conditionMessage(e), "\n", sep = ""); 2L }))
}
