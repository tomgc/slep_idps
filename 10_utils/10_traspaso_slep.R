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

# Archivo de correccion, relativo a la raiz del proyecto.
RUTA_CORRECCION <- file.path("20_insumos", "auxiliares", "correccion_traspaso_slep.csv")
COLS_CORRECCION <- c("cod_com_rbd", "nom_comuna", "agno_mes_planilla", "agno_mes_correcto",
                     "norma", "resolucion", "fuente", "fecha_consulta")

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
  traspaso_anio_mes(corr$agno_mes_correcto)
  corr
}

# Aplica la correccion sobre el agno_mes de la planilla, comuna por comuna.
#   - la planilla trae el valor que se corrige: se reemplaza;
#   - la planilla ya trae el valor correcto: la fila sobra, y se avisa;
#   - la planilla trae un tercer valor, o no trae la comuna: se detiene, porque la
#     norma o la planilla cambiaron y hay que leerlas de nuevo.
traspaso_corregir <- function(cod_com, agno_mes, corr) {
  i <- match(corr$cod_com_rbd, cod_com)
  if (anyNA(i)) {
    stop("[TRASPASO] comuna de la correccion que no esta en la planilla: ",
         paste(corr$nom_comuna[is.na(i)], collapse = ", "), call. = FALSE)
  }
  hoy   <- agno_mes[i]
  traspaso_anio_mes(hoy)   # se detiene si la planilla trae otra forma o una celda vacia
  sobra <- hoy == corr$agno_mes_correcto
  otro  <- !sobra & hoy != corr$agno_mes_planilla
  if (any(otro)) {
    stop("[TRASPASO] la planilla cambio y no trae ni el valor corregido ni el correcto: ",
         paste0(corr$nom_comuna[otro], " (", hoy[otro], ")", collapse = ", "),
         ". Revisa ", basename(RUTA_CORRECCION), ".", call. = FALSE)
  }
  if (any(sobra)) {
    warning("[TRASPASO] la planilla ya trae el valor correcto; estas filas de ",
            basename(RUTA_CORRECCION), " sobran: ",
            paste(corr$nom_comuna[sobra], collapse = ", "), call. = FALSE)
  }
  agno_mes[i] <- corr$agno_mes_correcto
  agno_mes
}

# Rama de cada comuna, con anio y mes.
#   anio_datos, mes_datos: hasta que anio y mes la dependencia del directorio de
#     establecimientos refleja los traspasos (ver traspaso_comprobar_dependencia()).
#   anio_en_curso: la rama prospectiva llega hasta el anio siguiente.
# Devuelve «traspasada», «prospectiva» o «fuera».
traspaso_rama <- function(anio, mes, anio_datos, mes_datos, anio_en_curso) {
  traspasada <- anio < anio_datos | (anio == anio_datos & mes <= mes_datos)
  ifelse(traspasada, "traspasada", ifelse(anio <= anio_en_curso + 1L, "prospectiva", "fuera"))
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
