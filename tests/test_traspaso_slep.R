# =============================================================================
# tests/test_traspaso_slep.R
# -----------------------------------------------------------------------------
# Proyecto : slep_idps
# Proposito: Prueba de las reglas del anio y mes de traspaso de cada comuna a su SLEP
#            (10_utils/10_traspaso_slep.R; decision 20261229_decision_traspaso_slep.md).
#            (1) reglas con casos armados a mano;
#            (2) la planilla, la correccion y el directorio reales: con las constantes
#                del paso 33 el directorio no contradice a la rama; con el mes de abril
#                en vez de julio, si;
#            (3) un directorio simulado al 30 de abril de 2027: las comunas que se
#                traspasan en julio siguen municipales, y darlas por traspasadas detiene;
#            (4) sleps_chile.parquet: sin las comunas corregidas, y el conjunto con
#                traspaso 2027 que comparan los tres productos hermanos.
# Uso      : Rscript tests/test_traspaso_slep.R
# Salida   : una linea por grupo y «=== TRASPASO OK (<n> comprobaciones) ===»; codigo 0
#            si todo cuadra y 1 si algo falla. No imprime ningun RBD.
# =============================================================================

source(here::here("10_utils", "10_locale.R"))
asegurar_locale_utf8("test_traspaso_slep")
source(here::here("10_utils", "10_traspaso_slep.R"))

n_ok <- 0L; fallas <- character(0)
comprobar <- function(cond, que) {
  if (isTRUE(cond)) n_ok <<- n_ok + 1L else fallas <<- c(fallas, que)
  invisible(isTRUE(cond))
}
# Mensaje con que se detiene una expresion, o "" si no se detiene.
detiene <- function(expr) tryCatch({ force(expr); "" }, error = conditionMessage)
# Mensaje del aviso que da una expresion, o "" si no avisa.
avisa   <- function(expr) tryCatch({ force(expr); "" }, warning = conditionMessage)

# --- 1. Reglas con casos armados a mano ----------------------------------------------
rama <- function(anio, mes, datos = c(2025L, 7L), en_curso = 2026L) {
  traspaso_rama(anio, mes, datos[1], datos[2], en_curso)
}
comprobar(identical(rama(c(2018L, 2025L, 2025L), c(7L, 1L, 7L)), rep("traspasada", 3)), "Rama: hasta julio de 2025, traspasadas")
comprobar(identical(rama(c(2026L, 2027L, 2027L), c(1L, 1L, 7L)), rep("prospectiva", 3)), "Rama: 2026 y 2027, prospectivas")
comprobar(identical(rama(c(2028L, 2035L), c(1L, 1L)), rep("fuera", 2)), "Rama: 2028 y 2035, fuera en 2026")
comprobar(identical(rama(c(2027L, 2027L, 2035L), c(1L, 7L, 1L), datos = c(2027L, 4L), en_curso = 2027L),
                    c("traspasada", "prospectiva", "fuera")), "Rama: al 30 de abril de 2027, julio sigue municipal")

caso <- data.frame(cod_com_rbd = "2", nom_comuna = "Dos", agno_mes_planilla = "2027-1", agno_mes_correcto = "2035-1")
comprobar(identical(traspaso_corregir(c("1", "2"), c("2027-1", "2027-1"), caso), c("2027-1", "2035-1")),
          "Correccion: cambia solo la comuna de la fila")
comprobar(grepl("sobran: Dos", avisa(traspaso_corregir(c("1", "2"), c("2027-1", "2035-1"), caso)), fixed = TRUE),
          "Correccion: avisa si la planilla ya trae el valor correcto")
comprobar(grepl("Dos (2028-1)", detiene(traspaso_corregir(c("1", "2"), c("2027-1", "2028-1"), caso)), fixed = TRUE),
          "Correccion: se detiene si la planilla trae un tercer valor")
comprobar(grepl("no esta en la planilla: Dos", detiene(traspaso_corregir("1", "2027-1", caso)), fixed = TRUE),
          "Correccion: se detiene si la comuna no esta en la planilla")
comprobar(grepl("forma distinta de AAAA-M", detiene(traspaso_corregir(c("1", "2"), c("2027-1", NA), caso)), fixed = TRUE),
          "Correccion: se detiene si la planilla trae la celda vacia")
comprobar(all(nzchar(c(detiene(traspaso_anio_mes("2027")), detiene(traspaso_anio_mes(NA)), detiene(traspaso_anio_mes("2027-13"))))),
          "Anio y mes: se detiene ante otra forma")
cat(sprintf("reglas: %d comprobaciones, %d fallas\n", n_ok + length(fallas), length(fallas)))

# --- 2. Planilla, correccion y directorio reales ---------------------------------------
paso33 <- readLines(here::here("30_procesamiento", "33_construir_catalogos.R"), encoding = "UTF-8", warn = FALSE)
constante <- function(nombre) {
  l <- grep(paste0("^", nombre, " +<- [0-9]+L$"), paso33, value = TRUE)
  stopifnot("Constante del paso 33 ausente o repetida" = length(l) == 1L)
  as.integer(sub("L$", "", sub("^.*<- ", "", l)))
}
anio_datos <- constante("ANIO_DATOS_VIGENTE")
mes_datos  <- constante("MES_DATOS_VIGENTE")
en_curso   <- constante("ANIO_EN_CURSO")

pla <- readxl::read_excel(
  here::here("20_insumos", "auxiliares", "20261126_directorio_slep_total_comuna.xlsx"),
  sheet = "Sheet 1", col_types = "text"
)
corr <- traspaso_leer_correccion(here::here(RUTA_CORRECCION))
am <- traspaso_anio_mes(traspaso_corregir(pla$cod_com_rbd, pla$agno_mes_traspaso_educ, corr))
dir <- readr::read_delim(
  here::here("20_insumos", "auxiliares", "directorio_oficial_ee_publico.csv"),
  delim = ";", locale = readr::locale(encoding = "UTF-8"), show_col_types = FALSE, progress = FALSE,
  col_types = readr::cols(.default = readr::col_character())
)
dir <- dir[dir$ESTADO_ESTAB == "1" & dir$MATRICULA == "1", ]
dep <- as.integer(dir$COD_DEPE); com <- as.character(as.integer(dir$COD_COM_RBD))

trasp <- function(anio, mes, curso) pla$cod_com_rbd[traspaso_rama(am$anio, am$mes, anio, mes, curso) == "traspasada"]
comprobar(detiene(traspaso_comprobar_dependencia(dep, com, trasp(anio_datos, mes_datos, en_curso))) == "",
          "Directorio real: no contradice a las constantes del paso 33")
comprobar(nzchar(detiene(traspaso_comprobar_dependencia(dep, com, trasp(2025L, 4L, 2026L)))),
          "Directorio real: con corte en abril de 2025 se detiene (Costa Central y Elqui)")
comprobar(nzchar(detiene(traspaso_comprobar_dependencia(dep, com, trasp(2026L, 4L, 2026L)))),
          "Directorio real: con datos de 2026 se detiene (comunas aun municipales)")

# --- 3. Directorio simulado al 30 de abril de 2027 ---------------------------------------
enero  <- pla$cod_com_rbd[am$anio < 2027L | (am$anio == 2027L & am$mes == 1L)]
julio  <- pla$cod_com_rbd[am$anio == 2027L & am$mes == 7L]
dep27  <- dep; dep27[dep %in% c(1, 2) & com %in% enero] <- 6L
comprobar(length(julio) == 20L, "2027: 20 comunas con traspaso en julio")
comprobar(detiene(traspaso_comprobar_dependencia(dep27, com, trasp(2027L, 4L, 2027L))) == "" &&
            !any(julio %in% trasp(2027L, 4L, 2027L)), "2027: al 30 de abril, julio sigue municipal")
comprobar(grepl("20 comunas dadas por traspasadas", detiene(traspaso_comprobar_dependencia(dep27, com, trasp(2027L, 12L, 2027L))), fixed = TRUE),
          "2027: comparar solo el anio se detiene, por las 20 comunas de julio")
comprobar(!any(corr$cod_com_rbd %in% trasp(2027L, 4L, 2027L)), "2027: las comunas postergadas no estan entre las traspasadas")
cat(sprintf("directorio: datos a %d-%d, %d comunas en julio de 2027\n", anio_datos, mes_datos, length(julio)))

# --- 4. sleps_chile.parquet ----------------------------------------------------------------
S <- as.data.frame(arrow::read_parquet(here::here("40_salidas", "intermedios", "sleps_chile.parquet")))
comprobar(!any(S$cod_com_rbd %in% corr$cod_com_rbd), "Catalogo: sin las comunas corregidas")
comp <- function(slep) {
  x <- S[S$nombre_slep == slep, ]
  c(length(unique(x$cod_com_rbd)), length(unique(x$rbd)))
}
comprobar(identical(comp("Antofagasta"), c(2L, 58L)) && identical(comp("Valle Cachapoal"), c(6L, 50L)) &&
            identical(comp("La Quebrada"), c(2L, 40L)) && identical(comp("Talagante"), c(4L, 28L)),
          "Catalogo: comunas y establecimientos de los cuatro SLEP")
comprobar(identical(comp("Costa Central"), c(4L, 73L)), "Catalogo: Costa Central, 4 comunas y 73 establecimientos")
S27 <- S[S$anio_traspaso == 2027L, ]
comprobar(length(unique(S27$cod_slep)) == 9L && length(unique(S27$cod_com_rbd)) == 43L && nrow(S27) == 655L,
          "Catalogo: 9 SLEP, 43 comunas y 655 establecimientos con traspaso 2027")
# Lo que comparan los tres productos (D-C1): una linea por establecimiento, ordenada por bytes.
lineas <- sort(paste(S27$cod_slep, S27$cod_com_rbd, S27$rbd, sep = ";"), method = "radix")
cat(sprintf("conjunto 2027: %d SLEP, %d comunas, %d establecimientos, md5 %s\n",
            length(unique(S27$cod_slep)), length(unique(S27$cod_com_rbd)), nrow(S27),
            unclass(as.character(openssl::md5(charToRaw(paste0(paste(lineas, collapse = "\n"), "\n")))))))

if (length(fallas) > 0L) {
  cat(sprintf("=== TRASPASO FALLA (%d de %d): %s ===\n", length(fallas), n_ok + length(fallas), fallas[1]))
  quit(status = 1L)
}
cat(sprintf("=== TRASPASO OK (%d comprobaciones) ===\n", n_ok))
