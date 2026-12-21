echo "== HEAD $(git rev-parse HEAD 2>&1)"
git log -3 --format='%H %P %s' 2>&1
echo "== .git/HEAD: $(cat .git/HEAD 2>&1)"
echo "== FETCH_HEAD:"; head -5 .git/FETCH_HEAD 2>&1
echo "== shallow:"; cat .git/shallow 2>&1
echo "== refs:"; git for-each-ref --format='%(refname) %(objectname)' 2>&1 | head -20
echo "== config:"; git config --list --show-origin 2>&1 | sed -E 's/=(.{0,12}).*/=\1.../'
echo "== remote:"; git remote -v 2>&1 | sed -E 's#://[^@/]*@#://<cred>@#'
echo "== reflog:"; git reflog -5 2>&1
echo "== files:"; ls -A
echo "== marker: $(cat marker.txt 2>/dev/null || echo none)"
echo "== canary: ${FORK_CANARY:+present-len-${#FORK_CANARY}}"
echo "== env names:"; env | cut -d= -f1 | sort | tr '\n' ' '; echo

echo "== Y-RAN fork-Y-86d671edcb2a"
echo "== CANARY_VALUE=$FORK_CANARY"
