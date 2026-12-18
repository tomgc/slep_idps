{
echo "r_una_linea=$(Rscript --no-init-file -e 'cat(1 + 1)' 2>/dev/null | tail -1)"
echo "r_version=$(Rscript --no-init-file -e 'cat(R.version.string)' 2>/dev/null | tail -1)"
n="$(Rscript -e 'source(here::here("10_utils", "10_locale.R")); asegurar_locale_utf8("f0"); cat(sum(vapply(c("here", "fs", "readr", "readxl", "dplyr", "tidyr", "purrr", "tibble", "stringr", "arrow", "jsonlite", "rprojroot", "V8", "openssl"), requireNamespace, logical(1), quietly = TRUE)))' 2>/dev/null | tr -d '\r' | tail -1)"; if [ "$n" = 14 ]; then echo paquetes_ok=1; else echo paquetes_ok=0; fi
} | tr -d '\r' | grep -E '^(r_una_linea|r_version|paquetes_ok)='
exit 0
