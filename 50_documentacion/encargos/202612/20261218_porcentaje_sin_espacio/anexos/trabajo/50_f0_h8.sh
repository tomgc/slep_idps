echo "datos_versionados=$(git ls-files | grep -ciE '\.(xlsx|xls|xlsm|csv|tsv|parquet|feather|rds|rdata|sav|dta|db|duckdb|sqlite|zip|rar)$')"
exit 0
