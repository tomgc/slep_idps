/^(Error|Warning|Aviso|Mensajes? de aviso|There w(as|ere) |Hubo [0-9])/ { if (h) n++; if ($0 ~ /was built under R version/) { b++; h = 0 } else h = 1; next }
h { if ($0 !~ /was built under R version/) n++; else b++; h = 0; next }
/^[0-9]+: / { if ($0 !~ /was built under R version/) n++; else b++; next }
END { if (h) n++; print "avisos_no_entorno=" n+0; print "avisos_built_under=" b+0 }
