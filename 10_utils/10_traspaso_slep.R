# =============================================================================
# 10_utils/10_traspaso_slep.R
# -----------------------------------------------------------------------------
# Proyecto : slep_idps
# Proposito: Reglas del anio de traspaso de cada comuna a su SLEP (D-C1 y su
#            ampliacion). Fuente unica: las usa el paso 33 y las prueba
#            tests/test_traspaso_slep.R.
#            Decision: 50_documentacion/activa/decisiones/20261229_decision_traspaso_slep.md
# Fecha    : 2026-12-29 (sesion 37)
# Uso      : source(here::here("10_utils", "10_traspaso_slep.R"))
# Contrato : la planilla de la Direccion de Educacion Publica no se corrige. Lo que
#            una norma posterior cambio va en un archivo aparte (RUTA_CORRECCION),
#            una fila por comuna, y estas funciones lo aplican.
# =============================================================================

# Archivo de correccion, relativo a la raiz del proyecto. Es el mismo, sin cambios, en
# slep_categoria_desempeno (su origen), slep_simce_adecuado y slep_idps.
RUTA_CORRECCION <- file.path("20_insumos", "auxiliares", "20261229_postergaciones_traspaso_slep.csv")
COLS_CORRECCION <- c("cod_com_rbd", "nom_comuna", "cod_slep", "agno_mes_planilla", "agno_mes_corregido",
                     "norma", "fuente", "fecha_consulta", "observacion")

# «AAAA-M» -> anio y mes enteros. Se detiene ante cualquier otra forma.
traspaso_anio_mes <- function(x) {
  x <- as.character(x)
  mal <- is.na(x) | !grepl("^[0-9]{4}-([1-9]|1[0-2])$", x)
  if (any(mal)) {
    stop("[TRASPASO] agno_mes con una forma distinta de AAAA-M: ",
         paste(unique(x[mal]), collapse = ", "), call. = FALSE)
  }
  data.frame(anio = as.integer(sub("-.*$", "", x)), mes = as.integer(sub("^.*-", "", x)))
}

# Lee el archivo de correccion y comprueba su forma.
traspaso_leer_correccion <- function(ruta) {
  corr <- as.data.frame(readr::read_delim(
    ruta, delim = ";", locale = readr::locale(encoding = "UTF-8"),
    col_types = readr::cols(.default = readr::col_character()), progress = FALSE
  ))
  if (!identical(names(corr), COLS_CORRECCION)) {
    stop("[TRASPASO] columnas del archivo de correccion distintas de las esperadas.", call. = FALSE)
  }
  if (anyNA(corr)) stop("[TRASPASO] el archivo de correccion trae celdas vacias.", call. = FALSE)
  if (anyDuplicated(corr$cod_com_rbd)) stop("[TRASPASO] comuna repetida en el archivo de correccion.", call. = FALSE)
  traspaso_anio_mes(corr$agno_mes_planilla)
  traspaso_anio_mes(corr$agno_mes_corregido)
  corr
}

# Aplica la correccion sobre el agno_mes de la planilla, comuna por comuna: el valor
# corregido reemplaza al que la planilla traia. Se detiene y nombra la comuna si no esta
# en la planilla con el mismo SLEP, o si la planilla ya no trae el valor anotado: esa
# fila sobra, y hay que leer de nuevo la planilla y la norma.
traspaso_corregir <- function(cod_com, cod_slep, agno_mes, corr) {
  i <- match(corr$cod_com_rbd, cod_com)
  ajena <- is.na(i) | corr$cod_slep != cod_slep[i]
  if (any(ajena)) {
    stop("[TRASPASO] comuna de la correccion que no esta en la planilla, o con otro SLEP: ",
         paste(corr$nom_comuna[ajena], collapse = ", "), call. = FALSE)
  }
  hoy <- agno_mes[i]
  traspaso_anio_mes(hoy)   # se detiene si la planilla trae otra forma o una celda vacia
  sobra <- hoy != corr$agno_mes_planilla
  if (any(sobra)) {
    stop("[TRASPASO] la planilla ya no trae el valor anotado: ",
         paste0(corr$nom_comuna[sobra], " (", hoy[sobra], ")", collapse = ", "),
         ". Su fila sobra en ", basename(RUTA_CORRECCION), ": revisala.", call. = FALSE)
  }
  agno_mes[i] <- corr$agno_mes_corregido
  agno_mes
}

# Rama de cada comuna, con anio y mes.
#   anio_datos, mes_datos: hasta que anio y mes la dependencia del directorio de
#     establecimientos refleja los traspasos (ver traspaso_comprobar_dependencia()).
#   anio_en_curso: la rama prospectiva llega hasta ese anio, incluido. Un traspaso de un
#     anio posterior no se muestra: todavia puede postergarse por decreto.
# Devuelve «traspasada», «prospectiva» o «fuera».
traspaso_rama <- function(anio, mes, anio_datos, mes_datos, anio_en_curso) {
  traspasada <- anio < anio_datos | (anio == anio_datos & mes <= mes_datos)
  ifelse(traspasada, "traspasada", ifelse(anio <= anio_en_curso, "prospectiva", "fuera"))
}

# El directorio de establecimientos es quien dice si una comuna ya fue traspasada:
# COD_DEPE 6 es SLEP; 1 y 2, municipal. Se detiene si contradice a la rama, en
# cualquiera de los dos sentidos. Asi, un anio_datos o un mes_datos mal puestos no
# dan por traspasada a una comuna municipal ni dejan fuera a una que ya es del SLEP.
traspaso_comprobar_dependencia <- function(cod_depe, cod_com, comunas_traspasadas) {
  en    <- cod_com %in% comunas_traspasadas
  sin   <- unique(cod_com[cod_depe %in% c(1, 2) & en])
  demas <- unique(cod_com[cod_depe %in% 6 & !en])
  if (length(sin) > 0L || length(demas) > 0L) {
    stop("[TRASPASO] el directorio contradice el anio y mes de traspaso: ",
         length(sin), " comunas dadas por traspasadas tienen establecimientos municipales y ",
         length(demas), " comunas con establecimientos de SLEP no estan entre las traspasadas. ",
         "Revisa ANIO_DATOS_VIGENTE y MES_DATOS_VIGENTE (paso 33).", call. = FALSE)
  }
  invisible(TRUE)
}
