git add -- 30_procesamiento/35_motor_template.html 2>/dev/null; echo "add=$?"
git add -u -- 40_salidas/motor_idps.html 2>/dev/null; echo "add_u=$?"
git diff --cached --name-only 2>/dev/null | LC_ALL=C sort
exit 0
