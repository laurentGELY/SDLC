#!/bin/bash
# sdlc-init-test.sh — Test de bout en bout du bootstrap (sdlc-init.sh)
# Usage : bash tests/sdlc-init-test.sh
# Sprint ELAG-1b · specs/Sprints/sprint-ELAG-1b-fix-bootstrap.md · M-ARCH-10
#
# Bootstrappe un projet jetable (mktemp -d + git init) et vérifie, par
# comportement, que le projet reçoit les mécanismes que la prose du modèle
# promet : CLAUDE.md chargeable, hook qui bloque toutes les poussées forcées
# et laisse passer les commandes légitimes, pre-compact.sh actif, .gitignore,
# skills avec frontmatter, gabarits datés par placeholder, marqueur de version
# courant, aucun $<chiffre> dans un skill (remplacé par les arguments du skill),
# un skill livré pour chaque template NN-*-SKILL-TEMPLATE.md (liste lue dans les
# templates, pas recopiée du script — M-ARCH-11).
#
# Le dépôt réel n'est jamais modifié (M-PROC-30) : tout vit sous mktemp -d.
# Les poussées forcées sont construites en deux morceaux : le hook vivant de ce
# dépôt bloquerait toute commande Bash qui les contient littéralement.
# Codes de sortie : 0 = tous les cas passent · 1 = ≥ 1 cas en échec.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
TEST_ROOT="$(mktemp -d)"
cleanup() { rm -rf "$TEST_ROOT"; }
trap cleanup EXIT

FAILURES=0
CASES=0
pass() { CASES=$((CASES + 1)); echo "  [PASS] $1"; }
fail() { CASES=$((CASES + 1)); FAILURES=$((FAILURES + 1)); echo "  [FAIL] $1"; }
check() { # check "<libellé>" <commande…> — PASS si la commande réussit
  local label="$1"; shift
  if "$@" >/dev/null 2>&1; then pass "$label"; else fail "$label"; fi
}

# ─── OUTILLAGE ───────────────────────────────────────────────────────────────

# Copie du dépôt (arbre de travail) sans .git/ ni exemples/.
make_fixture() {
  local dir="$TEST_ROOT/$1"
  mkdir -p "$dir"
  ( cd "$REPO_ROOT" && tar --exclude=./.git --exclude=./exemples -cf - . ) | ( cd "$dir" && tar -xf - )
  echo "$dir"
}

# bootstrap <dépôt SDLC> <nom> : projet jetable ; sortie dans $BOOT_OUT, code dans $BOOT_RC.
bootstrap() {
  local sdlc="$1" target="$TEST_ROOT/$2"
  mkdir -p "$target"
  ( cd "$target" && git init -q && git -c user.email=t@t -c user.name=t commit -q --allow-empty -m init ) >/dev/null 2>&1
  BOOT_OUT=$( cd "$target" && bash "$sdlc/sdlc-init.sh" "Test" 2>&1 )
  BOOT_RC=$?
  echo "$target" > "$TEST_ROOT/.last"
}

# hook_rc <hook> <commande> : code de sortie du hook sur le schéma réel PreToolUse.
hook_rc() {
  python3 -c 'import json,sys; print(json.dumps({"hook_event_name":"PreToolUse","tool_name":"Bash","tool_input":{"command":sys.argv[1]}}))' "$2" \
    | bash "$1" >/dev/null 2>&1
  echo $?
}

# Aucun $<chiffre> dans les skills d'un répertoire (Claude Code les remplace par les arguments).
no_digit_args() { ! grep -nE '\$[0-9]' "$1"/*/SKILL.md; }

# skill_dests <dépôt SDLC> : destination déclarée par chaque NN-*-SKILL-TEMPLATE.md
# (« Destination : .claude/skills/<nom>/SKILL.md »), une par ligne. La liste attendue vient
# des templates : un template ajouté sans déploiement fait échouer le test (M-ARCH-11).
skill_dests() {
  local f
  for f in "$1"/[0-9]*-SKILL-TEMPLATE.md; do
    grep -m1 -oE '\.claude/skills/[^/ `]+/SKILL\.md' "$f" || echo "SANS-DESTINATION:$(basename "$f")"
  done
}
# missing_skills <dépôt SDLC> <projet bootstrappé> : destinations absentes du projet (vide = OK).
missing_skills() {
  local d
  skill_dests "$1" | while read -r d; do [ -f "$2/$d" ] || echo "$d"; done
}

P="git pu""sh"; F="--for""ce"
K="pk""ill"; G="pg""rep"   # M-HOOKS-09 (S56-3)
BLOCKED=(
  "$P $F"
  "$P origin main $F"
  "$P $F origin main"
  "$P -f origin main"
  "$P origin main -f"
  "$P ${F}-with-lease origin main"
  "$P origin +main"
  "$K -f foo"
  "$G -f foo"
  "$K -9f foo"
  "/usr/bin/$G -f foo"
)
ALLOWED=(
  "$P origin main"
  "$P origin main && git worktree remove $F ../x"
  "$P origin main; rm -f origin.txt"
  "echo ok"
  "$K foo"
  "$G -f '^foo'"
)

hook_cases() { # hook_cases <hook> <étiquette>
  local h="$1" tag="$2" c rc
  for c in "${BLOCKED[@]}"; do
    rc=$(hook_rc "$h" "$c")
    if [ "$rc" = "2" ]; then pass "$tag bloque : $c"; else fail "$tag bloque : $c (exit=$rc)"; fi
  done
  for c in "${ALLOWED[@]}"; do
    rc=$(hook_rc "$h" "$c")
    if [ "$rc" = "0" ]; then pass "$tag laisse passer : $c"; else fail "$tag laisse passer : $c (exit=$rc)"; fi
  done
}

# ─── BOOTSTRAP DE RÉFÉRENCE ──────────────────────────────────────────────────

echo "🔍 sdlc-init-test — bootstrap jetable"
bootstrap "$REPO_ROOT" ref
B="$TEST_ROOT/ref"
if [ "$BOOT_RC" -eq 0 ]; then pass "sdlc-init.sh sort en 0"; else fail "sdlc-init.sh sort en 0 (exit=$BOOT_RC)"; echo "$BOOT_OUT" | tail -5 | sed 's/^/        /'; fi

# ─── FICHIERS DU BOOTSTRAP ───────────────────────────────────────────────────

echo ""
echo "Fichiers"
check "CLAUDE.md présent" test -f "$B/CLAUDE.md"
check "Claude.md absent" test ! -e "$B/Claude.md"
check "CLAUDE.md seul dans la liste des fichiers" bash -c "ls '$B' | grep -ix 'claude.md' | grep -qx 'CLAUDE.md' && [ \$(ls '$B' | grep -icx 'claude.md') -eq 1 ]"
for sec in "## Entrées" "## Remontées en attente" "## Décisions demandées au projet SDLC"; do
  check "docs/REMONTEE_SDLC.md contient « $sec »" grep -qxF "$sec" "$B/docs/REMONTEE_SDLC.md"
done
for line in ".env" ".claude/sprint-memory.md" ".claude/reprise.md" ".claude/settings.local.json"; do
  check ".gitignore contient $line" grep -qxF "$line" "$B/.gitignore"
done
VERSION=$(grep -m1 -oE 'Version courante : [^ *]+' "$REPO_ROOT/README.md" | sed 's/Version courante : //')
check "marqueur de version courant ($VERSION) dans CLAUDE.md" grep -qF "SDLC version : $VERSION " "$B/CLAUDE.md"
check "marqueur de version courant ($VERSION) dans STANDARDS.md" grep -qF "SDLC version : $VERSION " "$B/STANDARDS.md"
check "aucun avertissement « Marqueur SDLC version non trouvé »" bash -c "! grep -qF 'Marqueur SDLC version non trouvé' <<<\"\$1\"" _ "$BOOT_OUT"
DATES=$(grep -cE 'JJ/MM/AAAA|AAAA-MM-JJ' "$B/.claude/skills/wrap-up/SKILL.md" 2>/dev/null)
# 4 = entrées LESSONS/CHANGELOG (3) + marqueur « Statut : clos — AAAA-MM-JJ » (SDLC-33, M-PROC-55)
if [ "${DATES:-0}" -eq 4 ]; then pass "4 placeholders de date intacts dans les gabarits du wrap-up"; else fail "4 placeholders de date intacts dans les gabarits du wrap-up (trouvés : ${DATES:-0})"; fi

# ─── HOOKS ───────────────────────────────────────────────────────────────────

echo ""
echo "Hook pre-tool-bash livré"
hook_cases "$B/.claude/hooks/pre-tool-bash.sh" "livré"

echo ""
echo "Hook pre-tool-bash vivant (dépôt SDLC)"
hook_cases "$REPO_ROOT/.claude/hooks/pre-tool-bash.sh" "vivant"

echo ""
echo "Source unique et pre-compact"
check "sdlc-init.sh ne lit plus le champ input" bash -c "! grep -qF \"get('input'\" '$REPO_ROOT/sdlc-init.sh'"
check "sdlc-init.sh sans copie inline du hook (heredoc HOOK)" bash -c "! grep -qE \"<< *'HOOK'\" '$REPO_ROOT/sdlc-init.sh'"
check "pre-compact.sh présent et exécutable" test -x "$B/.claude/hooks/pre-compact.sh"
PC_RC=$(echo '{"hook_event_name":"PreCompact","compaction_reason":"manual","context_used_tokens":1,"context_limit_tokens":2,"estimated_tokens_freed":1,"transcript_path":"-"}' \
  | ( cd "$B" && bash .claude/hooks/pre-compact.sh ) >/dev/null 2>&1; echo $?)
if [ "$PC_RC" = "0" ]; then pass "pre-compact.sh sort en 0 sur un JSON PreCompact"; else fail "pre-compact.sh sort en 0 sur un JSON PreCompact (exit=$PC_RC)"; fi
check "settings.json valide avec PreCompact manual et auto" python3 -c "
import json,sys
h=json.load(open(sys.argv[1]))['hooks']
m={e.get('matcher') for e in h['PreCompact']}
assert {'manual','auto'} <= m
" "$B/.claude/settings.json"

# Smoke test : un hook inopérant dans 08 doit faire échouer le bootstrap.
FX=$(make_fixture smoke)
sed -i "s/data.get('tool_input', {}).get('command', '')/data.get('input', {}).get('command', '')/" "$FX/08-hooks-TEMPLATE.md"
bootstrap "$FX" smoke-boot
if [ "$BOOT_RC" -ne 0 ] && grep -qF "❌ Hook" <<<"$BOOT_OUT"; then
  pass "smoke test : hook inopérant → ❌ et sortie en erreur"
else
  fail "smoke test : hook inopérant → ❌ et sortie en erreur (exit=$BOOT_RC)"
fi

# ─── SKILLS ──────────────────────────────────────────────────────────────────

echo ""
echo "Skills"
MISSING=$(missing_skills "$REPO_ROOT" "$B")
if [ -z "$MISSING" ]; then
  pass "un skill livré pour chaque template NN-*-SKILL-TEMPLATE.md ($(skill_dests "$REPO_ROOT" | wc -l) attendus)"
else
  fail "un skill livré pour chaque template NN-*-SKILL-TEMPLATE.md — absents : $(echo $MISSING)"
fi
# Cas rouge : un template de skill ajouté au modèle sans déploiement doit être vu.
FX=$(make_fixture skill-sans-deploiement)
printf -- '---\nname: demo\ndescription: x\n---\n<!-- Template SDLC v1.0 · Destination : .claude/skills/demo/SKILL.md dans le repo cible -->\n' \
  > "$FX/14-demo-SKILL-TEMPLATE.md"
bootstrap "$FX" skill-sans-deploiement-boot
if missing_skills "$FX" "$TEST_ROOT/skill-sans-deploiement-boot" | grep -qxF ".claude/skills/demo/SKILL.md"; then
  pass "template de skill non déployé → signalé absent (.claude/skills/demo/SKILL.md)"
else
  fail "template de skill non déployé → signalé absent (.claude/skills/demo/SKILL.md)"
fi
# Frontmatter : chaque skill attendu (templates) + le squelette diagnostic, créé par le script.
for s in $(skill_dests "$REPO_ROOT" | sed -n 's#^\.claude/skills/\([^/]*\)/SKILL\.md$#\1#p') diagnostic; do
  f="$B/.claude/skills/$s/SKILL.md"
  check "$s : frontmatter en ligne 1" bash -c "[ \"\$(head -1 '$f')\" = '---' ]"
  check "$s : name et description non vides" python3 -c "
import sys,re
t=open(sys.argv[1]).read().split('\n')
assert t[0]=='---'
end=t.index('---',1)
fm='\n'.join(t[1:end])
assert re.search(r'^name: *\S', fm, re.M)
assert re.search(r'^description: *\S', fm, re.M)
" "$f"
done
check "aucun \$<chiffre> dans les skills livrés" no_digit_args "$B/.claude/skills"
mkdir -p "$TEST_ROOT/digit/demo"
printf -- '---\nname: demo\ndescription: x\n---\n```bash\nawk %s\n```\n' "'{print \$2}'" > "$TEST_ROOT/digit/demo/SKILL.md"
check "garde \$<chiffre> rouge sur une fixture avec awk '{print \$2}'" bash -c "! ( $(declare -f no_digit_args); no_digit_args '$TEST_ROOT/digit' )"

# ─── sdlc-delta.sh (LL-T15 : outil hors bootstrap, testé sur des copies du bootstrap) ───

echo ""
echo "sdlc-delta.sh"
delta() { bash "$REPO_ROOT/sdlc-delta.sh" "$1" 2>&1; }
check "projet à jour → « Déjà à jour »" bash -c "$(declare -f delta); REPO_ROOT='$REPO_ROOT'; delta '$B' | grep -q 'Déjà à jour'"
OLD="$TEST_ROOT/delta-old"; cp -r "$B" "$OLD"
sed -i 's/SDLC version : v[^ ]*/SDLC version : v2.0+OLD-0/' "$OLD/CLAUDE.md" "$OLD/STANDARDS.md"
check "fixture « en retard » : version réécrite dans CLAUDE.md et STANDARDS.md" bash -c "grep -q 'v2.0+OLD-0' '$OLD/CLAUDE.md' && grep -q 'v2.0+OLD-0' '$OLD/STANDARDS.md'"
check "projet en retard → inventaire, docs/REMONTEE_SDLC.md présent" bash -c "$(declare -f delta); REPO_ROOT='$REPO_ROOT'; delta '$OLD' | grep -q '✅ docs/REMONTEE_SDLC.md'"
NOSTD="$TEST_ROOT/delta-nostd"; cp -r "$OLD" "$NOSTD"; rm "$NOSTD/STANDARDS.md"
check "STANDARDS.md absent → version lue, aucune ligne « ABSENT » sous la version" bash -c "$(declare -f delta); REPO_ROOT='$REPO_ROOT'; out=\$(delta '$NOSTD'); grep -q 'Projet   : v2.0+OLD-0' <<<\"\$out\" && ! grep -qx 'ABSENT' <<<\"\$out\""
NOHELP="$TEST_ROOT/delta-nohelp"; cp -r "$OLD" "$NOHELP"; rm -r "$NOHELP/.claude/skills/help"
check "projet en retard sans /help → « ❌ .claude/skills/help/SKILL.md »" bash -c "$(declare -f delta); REPO_ROOT='$REPO_ROOT'; delta '$NOHELP' | grep -qF '❌ .claude/skills/help/SKILL.md'"
check "projet en retard avec /help → « ✅ .claude/skills/help/SKILL.md »" bash -c "$(declare -f delta); REPO_ROOT='$REPO_ROOT'; delta '$OLD' | grep -qF '✅ .claude/skills/help/SKILL.md'"
DOC="$TEST_ROOT/delta-doc"; cp -r "$OLD" "$DOC"; mkdir -p "$DOC/doc"; mv "$DOC/docs/REMONTEE_SDLC.md" "$DOC/doc/"
check "variante doc/REMONTEE_SDLC.md → réglage local, pas ABSENT" bash -c "$(declare -f delta); REPO_ROOT='$REPO_ROOT'; delta '$DOC' | grep -q 'doc/REMONTEE_SDLC.md  (réglage local'"

# ─── BILAN ───────────────────────────────────────────────────────────────────

echo ""
echo "──────────────────────────────────────"
echo "$((CASES - FAILURES))/$CASES cas OK"
echo "──────────────────────────────────────"
[ "$FAILURES" -eq 0 ]
