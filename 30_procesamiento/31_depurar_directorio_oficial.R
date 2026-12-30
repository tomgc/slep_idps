# ==============================================================================
# 31_depurar_directorio_oficial.R
# ------------------------------------------------------------------------------
# Proposito : Depurar el directorio oficial de establecimientos (Mineduc),
#             eliminando columnas con datos personales identificables antes de
#             versionar el insumo. El CSV original NO se versiona (queda cubierto
#             por .gitignore); este script produce la version publica.
# Insumos   : 20_insumos/auxiliares/directorio_oficial_ee.csv (original, UTF-8,
#             delim ";", con columnas MRUN y RUT_SOSTENEDOR). El crudo viene en
#             UTF-8 (las comunas con tilde/enie traen los bytes C3xx); leerlo
#             como latin1 produciria doble codificacion al reescribir.
# Salidas   : 20_insumos/auxiliares/directorio_oficial_ee_publico.csv
#             (UTF-8, sin columnas personales; este SI se versiona).
# Gobernanza: Ley 21.719 (datos personales) y Condiciones de Uso Agencia de
#             Calidad. RUT_SOSTENEDOR es RUT de persona natural en sostenedores
#             privados; MRUN viene vacio. Ambas se eliminan en origen.
#             NOM_RBD (nombre de establecimiento) se conserva como insumo de
#             join interno: PROHIBIDO filtrarlo a cualquier output publicado.
# Guardas   : el script se detiene, sin tocar la version publica, si el crudo
#             (a) no trae una de las columnas personales, porque el Mineduc pudo
#             renombrarla; (b) trae una columna que no esta en ninguna de las dos
#             listas; o (c) deja algun valor con forma de RUT en la salida.
#             Antes solo avisaba en el caso (a), y la columna renombrada pasaba.
# Autor     : Tomas G. Casanova
# Fecha     : 2026-06-11. Guardas agregadas el 2026-12-25.
# ==============================================================================

# ---- Auto-instalacion ----
.pkgs <- c("here", "readr", "dplyr")
.faltan <- .pkgs[!vapply(.pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(.faltan)) install.packages(.faltan)

# ---- Paquetes ----
library(here)
library(readr)
library(dplyr)

# ---- Rutas ----
ruta_origen  <- here::here("20_insumos", "auxiliares", "directorio_oficial_ee.csv")
ruta_destino <- here::here("20_insumos", "auxiliares", "directorio_oficial_ee_publico.csv")
ruta_tmp     <- paste0(ruta_destino, ".tmp")

# ---- Constantes ----
# Columnas con datos personales identificables: se eliminan en origen.
COLUMNAS_SENSIBLES <- c("MRUN", "RUT_SOSTENEDOR")

# Columnas que se publican: las del directorio oficial, una por una. Una columna
# nueva del Mineduc no se publica hasta que alguien la mire y la agregue aqui.
COLUMNAS_PUBLICAS <- c(
  "AGNO", "RBD", "DGV_RBD", "NOM_RBD", "P_JURIDICA", "COD_REG_RBD",
  "NOM_REG_RBD_A", "COD_PRO_RBD", "COD_COM_RBD", "NOM_COM_RBD",
  "COD_DEPROV_RBD", "NOM_DEPROV_RBD", "COD_DEPE", "COD_DEPE2", "RURAL_RBD",
  "LATITUD", "LONGITUD", "CONVENIO_PIE", "PACE", sprintf("ENS_%02d", 1:11),
  sprintf("MAT_ENS_%d", 1:8), "MAT_TOTAL", "MATRICULA", "ESTADO_ESTAB",
  "ORI_RELIGIOSA", "ORI_OTRO_GLOSA", "PAGO_MATRICULA", "PAGO_MENSUAL",
  sprintf("ESPE_%02d", 1:11)
)

# Siete u ocho cifras y digito verificador, con o sin puntos y guion.
PATRON_RUT <- "^\\s*[0-9]{1,2}\\.?[0-9]{3}\\.?[0-9]{3}-?[0-9kK]\\s*$"

# ---- Flujo principal ----

# Lectura: origen en UTF-8 (verificado por bytes: las tildes vienen como C3xx),
# separador ";" (locale Mineduc).
directorio_crudo <- readr::read_delim(
  ruta_origen,
  delim = ";",
  locale = readr::locale(encoding = "UTF-8"),
  show_col_types = FALSE
)

# Validacion: el esquema del crudo es el conocido. Las tres guardas dicen
# columnas y conteos, nunca valores.
faltantes <- setdiff(COLUMNAS_SENSIBLES, names(directorio_crudo))
if (length(faltantes)) {
  stop(
    "FALLO DE GOBERNANZA: el crudo no trae ", paste(faltantes, collapse = ", "),
    ". Puede haber cambiado de nombre: revisar la cabecera y actualizar ",
    "COLUMNAS_SENSIBLES antes de publicar.",
    call. = FALSE
  )
}
desconocidas <- setdiff(
  names(directorio_crudo), c(COLUMNAS_SENSIBLES, COLUMNAS_PUBLICAS)
)
if (length(desconocidas)) {
  stop(
    "FALLO DE GOBERNANZA: columnas nuevas en el crudo: ",
    paste(desconocidas, collapse = ", "),
    ". Mirar que traen y agregarlas a COLUMNAS_PUBLICAS o a COLUMNAS_SENSIBLES.",
    call. = FALSE
  )
}

# Depuracion: se conserva solo lo publicable, en el orden del crudo.
directorio_publico <- dplyr::select(
  directorio_crudo,
  dplyr::any_of(intersect(names(directorio_crudo), COLUMNAS_PUBLICAS))
)

# Validacion post-depuracion: ningun valor con forma de RUT debe sobrevivir.
con_rut <- vapply(
  directorio_publico,
  function(x) sum(grepl(PATRON_RUT, format(x, scientific = FALSE, trim = TRUE))),
  integer(1)
)
if (any(con_rut > 0)) {
  stop(
    "FALLO DE GOBERNANZA: valores con forma de RUT en ",
    paste0(names(con_rut)[con_rut > 0], " (", con_rut[con_rut > 0], ")", collapse = ", "),
    call. = FALSE
  )
}

# Escritura atomica (write -> rename): UTF-8, separador ";" para conservar
# el formato de origen legible en Excel locale espanol.
readr::write_delim(directorio_publico, ruta_tmp, delim = ";")
file.rename(ruta_tmp, ruta_destino)

message(
  "Directorio depurado: ", ncol(directorio_crudo), " -> ",
  ncol(directorio_publico), " columnas. ",
  "Eliminadas: ", paste(COLUMNAS_SENSIBLES, collapse = ", "), ". ",
  "Escrito en: ", ruta_destino
)
