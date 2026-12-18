git add -- docs/index.html 2>/dev/null; echo "add=$?"
git diff --cached --name-only 2>/dev/null
exit 0
