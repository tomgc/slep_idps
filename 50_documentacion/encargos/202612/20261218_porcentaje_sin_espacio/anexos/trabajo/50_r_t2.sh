a="$(git show HEAD:docs/index.html | md5sum | cut -d' ' -f1)"
b="$(md5sum 40_salidas/motor_idps.html | cut -d' ' -f1)"
echo "md5_pub_head=$a"
if [ "$a" = "$b" ]; then echo "iguales_md5=si"; else echo "iguales_md5=no"; fi
echo "pub_pct_espacio=$(git show HEAD:docs/index.html | grep -o '[0-9] %' | wc -l)"
echo "pub_pct_pegado=$(git show HEAD:docs/index.html | grep -o 'el 100%' | wc -l)"
exit 0
