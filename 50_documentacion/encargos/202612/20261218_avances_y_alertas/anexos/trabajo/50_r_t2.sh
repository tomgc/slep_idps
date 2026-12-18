a="$(git show HEAD:docs/index.html | md5sum | cut -d' ' -f1)"
b="$(md5sum 40_salidas/motor_idps.html | cut -d' ' -f1)"
if [ "$a" = "$b" ]; then echo "pub_head_igual_motor=1"; else echo "pub_head_igual_motor=0"; fi
echo "testigo_pub_head=$(git show HEAD:docs/index.html | grep -o 'ALERTAS_B64 = "' | wc -l)"
exit 0
