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
# un skill livré pour chaque skill du modèle (modele/skills/<nom>/SKILL.md) et chaque
# template de skill (modele/templates/NN-*-SKILL-TEMPLATE.md) — liste lue dans le modèle,
# pas recopiée du script (M-ARCH-11, M-ARCH-12).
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
# Récursif : couvre les fichiers d'étapes (etapes/*.md, SDLC-43) comme les SKILL.md.
no_digit_args() { ! grep -rnE --include='*.md' '\$[0-9]' "$1"; }

# skill_dests <dépôt SDLC> : destinations attendues dans le projet, une par ligne (M-ARCH-12) :
# - modele/skills/<nom>/SKILL.md → .claude/skills/<nom>/SKILL.md (destination = nom du dossier) ;
# - modele/templates/NN-*-SKILL-TEMPLATE.md → destination de son en-tête
#   (« Destination : .claude/skills/<nom>/SKILL.md ») ;
# - fichiers d'étapes (modele/skills/<nom>/etapes/, modele/templates/NN-<nom>-etapes/) → .claude/skills/<nom>/etapes/ (SDLC-43).
# La liste attendue vient du modèle : un skill ou un template ajouté sans déploiement fait
# échouer le test (M-ARCH-11). [ -f ] évite qu'un motif sans correspondance passe pour un fichier.
skill_dests() {
  local f
  for f in "$1"/modele/skills/*/SKILL.md; do
    [ -f "$f" ] || continue
    echo ".claude/skills/$(basename "$(dirname "$f")")/SKILL.md"
  done
  for f in "$1"/modele/templates/[0-9]*-SKILL-TEMPLATE.md; do
    [ -f "$f" ] || continue
    grep -m1 -oE '\.claude/skills/[^/ `]+/SKILL\.md' "$f" || echo "SANS-DESTINATION:$(basename "$f")"
  done
  for f in "$1"/modele/skills/*/etapes/*.md; do
    [ -f "$f" ] || continue
    echo ".claude/skills/$(basename "$(dirname "$(dirname "$f")")")/etapes/$(basename "$f")"
  done
  for f in "$1"/modele/templates/[0-9]*-etapes/*.md; do
    [ -f "$f" ] || continue
    grep -m1 -oE '\.claude/skills/[^/ `]+/etapes/[^/ `]+\.md' "$f" || echo "SANS-DESTINATION:$(basename "$f")"
  done
}
# missing_skills <dépôt SDLC> <projet bootstrappé> : destinations absentes du projet (vide = OK).
missing_skills() {
  local d
  skill_dests "$1" | while read -r d; do [ -f "$2/$d" ] || echo "$d"; done
}

P="git pu""sh"; F="--for""ce"; Q="pu""sh"
K="pk""ill"; G="pg""rep"   # M-HOOKS-09 (S56-3)
R="r""m"                   # M-HOOKS-10 : rm récursif écrit en deux morceaux, comme la poussée forcée
BLOCKED=(
  "$P $F"
  "$P origin main $F"
  "$P $F origin main"
  "$P -f origin main"
  "$P origin main -f"
  "$P ${F}-with-lease origin main"
  "$P origin +main"
  "git -C . $Q $F origin main"
  "$P -fu origin main"
  "$P origin main \\"$'\n'"  $F"
  "$K -f foo"
  "$G -f foo"
  "$K -9f foo"
  "/usr/bin/$G -f foo"
  "$G -f -l foo"
  "$G -f -l -u root foo"
  "$R -rf .git"
  "$R -fr .git"
  "$R -r -f .git"
  "$R --recursive --force .git"
  "$R -rf build .git"
  "$R -rf .git/hooks"
  "$R -rf .git/*"
  "\\$R -rf .git"
  "$R -rf .git>/dev/null"
  "$R -rf /.git"
  "$R -rf .claude"
  "$R -rf ."
)
ALLOWED=(
  "$P origin main"
  "$P origin main && git worktree remove $F ../x"
  "$P origin main; rm -f origin.txt"
  "$P --follow-tags origin main"
  "$P origin feature-fix"
  "echo ok"
  "ls -la"
  "$K foo"
  "$G -f '^foo'"
  "$G -f -l '^foo'"
  "$G -f -u root '^foo'"
  "$G -f -P 123 '^foo'"
  "$R -rf build"
  "$R -rf .git-old"
  "$R -rf node_modules/.cache"
)

# entree_rc <hook> <entrée brute> [VAR=valeur] : code de sortie du hook sur une entrée passée telle quelle.
entree_rc() {
  printf '%s' "$2" | env ${3:-} bash "$1" >/dev/null 2>&1
  echo $?
}
entree_case() { # entree_case <étiquette> <exit attendu> <hook> <entrée brute> [VAR=valeur]
  local rc; rc=$(entree_rc "$3" "$4" "${5:-}")
  if [ "$rc" = "$2" ]; then pass "$1"; else fail "$1 (exit=$rc, attendu $2)"; fi
}
# M-HOOKS-10 : une entrée que le hook ne sait pas lire est refusée ; l'échappatoire humaine la laisse passer.
entree_cases() { # entree_cases <hook> <étiquette>
  local h="$1" tag="$2" rc
  entree_case "$tag refuse un JSON illisible" 2 "$h" 'pas du json'
  entree_case "$tag refuse l'ancien schéma {tool, input}" 2 "$h" '{"tool":"bash","input":{"command":"echo ok"}}'
  entree_case "$tag laisse passer un autre outil sans command (Edit)" 0 "$h" '{"hook_event_name":"PreToolUse","tool_name":"Edit","tool_input":{"file_path":"/tmp/x"}}'
  entree_case "$tag : SDLC_HOOK_ENTREE_ILLISIBLE=avertir → laisse passer" 0 "$h" 'pas du json' SDLC_HOOK_ENTREE_ILLISIBLE=avertir
  rc=$( python3() { return 127; }; export -f python3; entree_rc "$h" '{"tool_name":"Bash","tool_input":{"command":"ls"}}' )
  if [ "$rc" = "2" ]; then pass "$tag refuse quand python3 manque"; else fail "$tag refuse quand python3 manque (exit=$rc)"; fi
  entree_case "$tag bloque malgré un caractère non encodable (\\ud800)" 2 "$h" '{"tool_name":"Bash","tool_input":{"command":"'"$R"' -rf .git # \ud800"}}'
}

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
DATES=$(grep -rhE 'JJ/MM/AAAA|AAAA-MM-JJ' "$B/.claude/skills/wrap-up" 2>/dev/null | wc -l)
# 4 = entrées LESSONS/CHANGELOG (3) + marqueur « Statut : clos — AAAA-MM-JJ » (SDLC-33, M-PROC-55)
if [ "${DATES:-0}" -eq 4 ]; then pass "4 placeholders de date intacts dans les gabarits du wrap-up"; else fail "4 placeholders de date intacts dans les gabarits du wrap-up (trouvés : ${DATES:-0})"; fi

# ─── HOOKS ───────────────────────────────────────────────────────────────────

echo ""
echo "Hook pre-tool-bash livré"
hook_cases "$B/.claude/hooks/pre-tool-bash.sh" "livré"
entree_cases "$B/.claude/hooks/pre-tool-bash.sh" "livré"
entree_case "livré bloque un sous-chemin de dossier critique (src/module)" 2 "$B/.claude/hooks/pre-tool-bash.sh" '{"tool_name":"Bash","tool_input":{"command":"'"$R"' -rf src/module"}}'

echo ""
echo "Sections d'installation [ACTIVER] décommentées (copie du hook livré)"
# apt-first, venv, npm : motif en position de commande ; une phrase qui cite la commande passe
# (remontée LettreInfo 14/12-1, mise à jour de M-HOOKS-10).
ACT="$TEST_ROOT/hook-installation.sh"
awk '/\[ACTIVER si politique apt-first\]/{f=1} f && /^# \[ACTIVER/ && !/apt-first|venv|npm/{f=0} f && /^# (POS_CMD=|if |fi$|  )/{sub(/^# /, "")} {print}' \
  "$B/.claude/hooks/pre-tool-bash.sh" > "$ACT"
check "sections d'installation décommentées : 3 POS_CMD actifs" test "$(grep -c '^POS_CMD=' "$ACT")" -eq 3
for c in "pip install requests" "cd src && pip install -r requirements.txt" "sudo -u root pip3 install x" \
         "/usr/bin/pip3 install x" "python3 -m pip install x" "PIP_INDEX_URL=x pip install y" \
         "for p in a b; do pip install \$p; done" "pip install --break-system-packages x" "cd web && yarn add x" \
         "timeout 120 pip install x" "if pip install x; then echo ok; fi" "! pip install x"; do
  rc=$(hook_rc "$ACT" "$c"); if [ "$rc" = "2" ]; then pass "installation bloque : $c"; else fail "installation bloque : $c (exit=$rc)"; fi
done
for c in ".venv/bin/pip install x" "source .venv/bin/activate && pip install x" "echo \"pip install x\"" \
         "git commit -m \"doc : pip install interdit hors venv\"" "grep -n \"pip install\" README.md" \
         "echo 'npm install est interdit'" "pip show x" "timeout 120 .venv/bin/pip install x"; do
  rc=$(hook_rc "$ACT" "$c"); if [ "$rc" = "0" ]; then pass "installation laisse passer : $c"; else fail "installation laisse passer : $c (exit=$rc)"; fi
done

echo ""
echo "Hook pre-tool-bash vivant (dépôt SDLC)"
hook_cases "$REPO_ROOT/.claude/hooks/pre-tool-bash.sh" "vivant"
entree_cases "$REPO_ROOT/.claude/hooks/pre-tool-bash.sh" "vivant"
entree_case "vivant bloque un sous-chemin de dossier critique (specs/Sprints)" 2 "$REPO_ROOT/.claude/hooks/pre-tool-bash.sh" '{"tool_name":"Bash","tool_input":{"command":"'"$R"' -rf specs/Sprints"}}'

echo ""
echo "Source unique et pre-compact"
check "sdlc-init.sh ne lit plus le champ input" bash -c "! grep -qF \"get('input'\" '$REPO_ROOT/sdlc-init.sh'"
check "sdlc-init.sh sans copie inline du hook (heredoc HOOK)" bash -c "! grep -qE \"<< *'HOOK'\" '$REPO_ROOT/sdlc-init.sh'"
check "pre-compact.sh présent et exécutable" test -x "$B/.claude/hooks/pre-compact.sh"
# Schéma de la doc Claude Code lue le 14/12/2026 (trigger, custom_instructions) ; hook lancé depuis un
# sous-dossier, comme après un cd dans la session : le checkpoint va dans la mémoire de la racine (M-HOOKS-11).
mkdir -p "$B/specs"; printf '# Sprint T\n# Spec : t\n' > "$B/.claude/sprint-memory.md"
PC_RC=$(echo '{"hook_event_name":"PreCompact","trigger":"manual","custom_instructions":null,"transcript_path":"/tmp/a b/t.jsonl"}' \
  | ( cd "$B/specs" && CLAUDE_PROJECT_DIR="$B" bash -c '"$CLAUDE_PROJECT_DIR"/.claude/hooks/pre-compact.sh' ) >/dev/null 2>&1; echo $?)
if [ "$PC_RC" = "0" ]; then pass "pre-compact.sh sort en 0 sur un JSON PreCompact"; else fail "pre-compact.sh sort en 0 sur un JSON PreCompact (exit=$PC_RC)"; fi
check "pre-compact.sh lancé depuis un sous-dossier : CHECKPOINT trigger=manual dans la mémoire de la racine" \
  grep -qF 'CHECKPOINT — compaction trigger=manual — transcript : `/tmp/a b/t.jsonl`' "$B/.claude/sprint-memory.md"
echo '{"hook_event_name":"PreCompact","compaction_reason":"auto","transcript_path":"-"}' | ( cd "$B" && bash .claude/hooks/pre-compact.sh ) >/dev/null 2>&1
check "pre-compact.sh : compaction_reason lu en repli (schéma SDLC-23)" grep -qF 'CHECKPOINT — compaction trigger=auto' "$B/.claude/sprint-memory.md"
rm -f "$B/.claude/sprint-memory.md"; rmdir "$B/specs" 2>/dev/null
check "settings.json valide avec PreCompact manual et auto" python3 -c "
import json,sys
h=json.load(open(sys.argv[1]))['hooks']
m={e.get('matcher') for e in h['PreCompact']}
assert {'manual','auto'} <= m
" "$B/.claude/settings.json"
# M-HOOKS-10 : deuxième couche permissions.deny, mêmes règles dans 08 §2, le projet livré et ce dépôt.
check "settings.json : 4 règles permissions.deny sur la poussée forcée, identiques dans 08 §2, livré et vivant" python3 -c "
import json,re,sys
ref=[json.loads(b) for b in re.findall(r'\x60\x60\x60json\n(.*?)\n\x60\x60\x60', open(sys.argv[1]).read(), re.S) if '\"deny\"' in b]
assert len(ref)==1, len(ref)
d=ref[0]['permissions']['deny']
assert len(d)==4 and all(r.startswith('Bash(git '+'pu'+'sh') for r in d), d
assert all(json.load(open(f))['permissions']['deny']==d for f in sys.argv[2:]), d
" "$REPO_ROOT/modele/templates/08-hooks-TEMPLATE.md" "$B/.claude/settings.json" "$REPO_ROOT/.claude/settings.json"
# M-HOOKS-11 : toute déclaration de hook part de "$CLAUDE_PROJECT_DIR" (un chemin relatif est introuvable après un cd).
check "hooks déclarés par \"\$CLAUDE_PROJECT_DIR\", aucun chemin relatif (08, livré, vivant)" python3 -c "
import json,re,sys
txt=open(sys.argv[1]).read()
cmds=re.findall(r'\"command\": (\"(?:[^\"\\\\]|\\\\.)*\")', txt)
cmds=[json.loads(c) for c in cmds if '.claude/hooks/' in c]
for f in sys.argv[2:]:
    for e in json.load(open(f))['hooks'].values():
        cmds+=[k['command'] for x in e for k in x['hooks']]
assert len(cmds)>=9 and all(c.startswith('\"\$CLAUDE_PROJECT_DIR\"/.claude/hooks/') for c in cmds), cmds
" "$REPO_ROOT/modele/templates/08-hooks-TEMPLATE.md" "$B/.claude/settings.json" "$REPO_ROOT/.claude/settings.json"
# onFailure (Claude Code ≥ 2.1.295) : « block » sur PreToolUse au plus ; jamais sur PreCompact (bloquerait la compaction).
check "onFailure : « block » au plus sur PreToolUse, absent de PreCompact (livré, vivant)" python3 -c "
import json,sys
for f in sys.argv[1:]:
    h=json.load(open(f))['hooks']
    assert all('onFailure' not in k for x in h['PreCompact'] for k in x['hooks']), f
    assert all(k.get('onFailure','block')=='block' for x in h['PreToolUse'] for k in x['hooks']), f
" "$B/.claude/settings.json" "$REPO_ROOT/.claude/settings.json"

# Smoke test : un hook inopérant dans 08 doit faire échouer le bootstrap.
FX=$(make_fixture smoke)
sed -i "s/data.get('tool_input', {}).get('command', '')/data.get('input', {}).get('command', '')/" "$FX/modele/templates/08-hooks-TEMPLATE.md"
bootstrap "$FX" smoke-boot
if [ "$BOOT_RC" -ne 0 ] && grep -qF "❌ Hook" <<<"$BOOT_OUT"; then
  pass "smoke test : hook inopérant → ❌ et sortie en erreur"
else
  fail "smoke test : hook inopérant → ❌ et sortie en erreur (exit=$BOOT_RC)"
fi

# ─── SKILLS ──────────────────────────────────────────────────────────────────

echo ""
echo "Skills"
# Pre-mortem SDLC-37 : une liste attendue vide ferait passer le cas suivant sur rien.
N_SKL=$(ls "$REPO_ROOT"/modele/skills/*/SKILL.md 2>/dev/null | wc -l)
N_TPL=$(ls "$REPO_ROOT"/modele/templates/[0-9]*-SKILL-TEMPLATE.md 2>/dev/null | wc -l)
if [ "$N_SKL" -gt 0 ] && [ "$N_TPL" -gt 0 ]; then
  pass "liste attendue non vide : $N_SKL skill(s) dans modele/skills/ · $N_TPL template(s) de skill dans modele/templates/"
else
  fail "liste attendue non vide (modele/skills/ : $N_SKL · modele/templates/ : $N_TPL)"
fi
MISSING=$(missing_skills "$REPO_ROOT" "$B")
if [ -z "$MISSING" ]; then
  pass "un skill livré pour chaque skill et template de skill du modèle ($(skill_dests "$REPO_ROOT" | wc -l) attendus)"
else
  fail "un skill livré pour chaque skill et template de skill du modèle — absents : $(echo $MISSING)"
fi
# Cas rouges : un skill du modèle, puis un template de skill, ajoutés sans déploiement, doivent être vus.
FX=$(make_fixture skill-sans-deploiement)
mkdir -p "$FX/modele/skills/demo"
printf -- '---\nname: demo\ndescription: x\n---\n<!-- Template SDLC v1.0 -->\n' > "$FX/modele/skills/demo/SKILL.md"
bootstrap "$FX" skill-sans-deploiement-boot
if missing_skills "$FX" "$TEST_ROOT/skill-sans-deploiement-boot" | grep -xF ".claude/skills/demo/SKILL.md" >/dev/null; then
  pass "skill du modèle non déployé (modele/skills/demo/SKILL.md) → signalé absent"
else
  fail "skill du modèle non déployé (modele/skills/demo/SKILL.md) → signalé absent"
fi
FX=$(make_fixture tpl-sans-deploiement)
printf -- '---\nname: demo\ndescription: x\n---\n<!-- Template SDLC v1.0 · Destination : .claude/skills/demo/SKILL.md dans le repo cible -->\n' \
  > "$FX/modele/templates/14-demo-SKILL-TEMPLATE.md"
bootstrap "$FX" tpl-sans-deploiement-boot
if missing_skills "$FX" "$TEST_ROOT/tpl-sans-deploiement-boot" | grep -xF ".claude/skills/demo/SKILL.md" >/dev/null; then
  pass "template de skill non déployé (modele/templates/14-demo-SKILL-TEMPLATE.md) → signalé absent"
else
  fail "template de skill non déployé (modele/templates/14-demo-SKILL-TEMPLATE.md) → signalé absent"
fi
# Étapes de /wrap-up (SDLC-43) : toute étape citée par le SKILL.md livré existe, et un déploiement
# oublié est vu (fixture : lignes de déploiement des étapes retirées de sdlc-init.sh).
CITED=$(grep -oE 'etapes/[a-z0-9-]+\.md' "$B/.claude/skills/wrap-up/SKILL.md" | sort -u)
check "étapes citées par /wrap-up : $(grep -c . <<<"$CITED"), toutes livrées" bash -c "[ -n '$(echo $CITED)' ] && cd '$B/.claude/skills/wrap-up' && ls $(echo $CITED) >/dev/null"
FX=$(make_fixture etapes-sans-deploiement)
sed -i '/# etapes:début/,/# etapes:fin/d' "$FX/sdlc-init.sh"
bootstrap "$FX" etapes-sans-deploiement-boot
# Seules les étapes doivent manquer : un bootstrap cassé par le sed ne compte pas comme un cas réussi.
if [ "$(missing_skills "$FX" "$TEST_ROOT/etapes-sans-deploiement-boot")" = "$(skill_dests "$FX" | grep /etapes/)" ]; then
  pass "étapes non déployées par sdlc-init.sh → signalées absentes, et elles seules"
else
  fail "étapes non déployées par sdlc-init.sh → signalées absentes"
fi
# Recherche de placeholders de l'étape 3 (SDLC-44) : la commande livrée est extraite puis exécutée.
# « ✅ » n'est permis que sur une spec lue, non vide et sans marqueur.
SPC="$TEST_ROOT/spec-propre"; mkdir -p "$SPC/specs/Sprints"
awk '/^```bash$/ { b = ""; f = 1; next } /^```$/ { if (f && b ~ /spec propre/) printf "%s", b; f = 0 } f { b = b $0 "\n" }' \
  "$B/.claude/skills/wrap-up/etapes/3-documentation.md" > "$SPC/cmd.sh"
check "commande de recherche de placeholders extraite de l'étape 3" test -s "$SPC/cmd.sh"
spec_case() {   # <libellé> <✅|⚠️ attendu>
  local out; out=$(cd "$SPC" && bash cmd.sh 2>/dev/null)
  if grep -q "^$2" <<<"$out" && { [ "$2" = "✅" ] || ! grep -q '✅' <<<"$out"; }; then pass "spec $1 → $2"
  else fail "spec $1 → $2 (obtenu : $(echo $out))"; fi
}
SPF="$SPC/specs/Sprints/sprint-N-slug.md"
spec_case "absente" "⚠️"
: > "$SPF"; spec_case "vide" "⚠️"
printf '# Spec\nContenu.\n' > "$SPF"; spec_case "sans marqueur" "✅"
printf '# Spec\n- [ ] reste\n' > "$SPF"; spec_case "avec case ouverte" "⚠️"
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
NOETP="$TEST_ROOT/delta-noetapes"; cp -r "$OLD" "$NOETP"; rm -rf "$NOETP/.claude/skills/wrap-up/etapes"
check "projet en retard sans étapes de /wrap-up → « ❌ …/etapes/4-cloture.md »" bash -c "$(declare -f delta); REPO_ROOT='$REPO_ROOT'; delta '$NOETP' | grep -qF '❌ .claude/skills/wrap-up/etapes/4-cloture.md'"
check "projet en retard avec étapes de /wrap-up → « ✅ …/etapes/4-cloture.md »" bash -c "$(declare -f delta); REPO_ROOT='$REPO_ROOT'; delta '$OLD' | grep -qF '✅ .claude/skills/wrap-up/etapes/4-cloture.md'"
DOC="$TEST_ROOT/delta-doc"; cp -r "$OLD" "$DOC"; mkdir -p "$DOC/doc"; mv "$DOC/docs/REMONTEE_SDLC.md" "$DOC/doc/"
check "variante doc/REMONTEE_SDLC.md → réglage local, pas ABSENT" bash -c "$(declare -f delta); REPO_ROOT='$REPO_ROOT'; delta '$DOC' | grep -q 'doc/REMONTEE_SDLC.md  (réglage local'"
# Toolkit hors de son chemin habituel : copie ailleurs (espace dans le chemin) avec une version propre
MOVED="$TEST_ROOT/toolkit deplace"; mkdir -p "$MOVED"; cp -r "$REPO_ROOT/sdlc-delta.sh" "$REPO_ROOT/README.md" "$REPO_ROOT/modele" "$MOVED/"
sed -i 's/^\*\*Version courante.*/**Version courante : v9.9+DEMO**/' "$MOVED/README.md"
moved_out=$(cd "$TEST_ROOT" && bash "$MOVED/sdlc-delta.sh" "$OLD" 2>&1)
check "toolkit déplacé → sa propre version" grep -qF 'Toolkit  : v9.9+DEMO' <<<"$moved_out"
check "toolkit déplacé → ses propres templates" grep -qF "TEMPLATES SOURCE  ($MOVED)" <<<"$moved_out"
check "toolkit déplacé → aucun template MANQUANT" bash -c '! grep -q MANQUANT <<<"$1"' _ "$moved_out"

# ─── sdlc-project-check.sh (remontées skills 10/12-2 et 11/12-1) ─────────────

echo ""
echo "sdlc-project-check.sh"
PCK="$TEST_ROOT/project-check"; mkdir -p "$PCK"
( cd "$PCK" && bash "$REPO_ROOT/sdlc-project-check.sh" "Test" ) >/dev/null 2>&1
check "projet sans docs/ → docs/CLAUDE_PROJECT.md créé" test -s "$PCK/docs/CLAUDE_PROJECT.md"
check "aucun dossier doc/ créé" test ! -e "$PCK/doc"
echo "réglage local du projet" >> "$PCK/docs/CLAUDE_PROJECT.md"; cp "$PCK/docs/CLAUDE_PROJECT.md" "$TEST_ROOT/claude-project-avant.md"
( cd "$PCK" && bash "$REPO_ROOT/sdlc-project-check.sh" "Test" ) >/dev/null 2>&1
check "docs/CLAUDE_PROJECT.md existant conservé au 2e lancement" cmp -s "$TEST_ROOT/claude-project-avant.md" "$PCK/docs/CLAUDE_PROJECT.md"

# ─── sdlc-inventaire.sh (M-PROC-64 : critère de sortie des phases) ──────────

echo ""
echo "sdlc-inventaire.sh"
# Copie du projet bootstrappé avec des déclarations de hook relatives (état d'avant SDLC-46)
cp -a "$B" "$TEST_ROOT/rel"
python3 - "$TEST_ROOT/rel/.claude/settings.json" <<'PY'
import json, sys
p = sys.argv[1]; d = json.load(open(p))
for e in d["hooks"].values():
    for x in e:
        for k in x["hooks"]:
            k["command"] = k["command"].replace('"$CLAUDE_PROJECT_DIR"/', "")
json.dump(d, open(p, "w"), indent=2)
PY
INV=$(bash "$REPO_ROOT/sdlc-inventaire.sh" "$TEST_ROOT" 2>/dev/null)
check "inventaire sans 2e argument → version du dépôt qui le contient ($VERSION)" grep -qF "modèle courant : **$VERSION**" <<<"$INV"
check "inventaire : projet bootstrappé → hook 6/6 · témoins OK" bash -c 'grep -F "| \`ref\` | dépôt |" <<<"$1" | grep -qF "| 6/6 · témoins OK |"' _ "$INV"
check "inventaire : projet bootstrappé → Remontées « 0 ouvertes · 0 entrées »" bash -c 'grep -F "| \`ref\` |" <<<"$1" | grep -qF "| 0 ouvertes · 0 entrées |"' _ "$INV"
check "inventaire : projet bootstrappé → câblé « oui »" bash -c 'grep -F "| \`ref\` | dépôt |" <<<"$1" | grep -qF "| 6/6 · témoins OK | oui | oui |"' _ "$INV"
check "inventaire : déclaration relative → câblé « **relatif** » (M-HOOKS-11)" bash -c 'grep -F "| \`rel\` | dépôt |" <<<"$1" | grep -qF "| oui | **relatif** |"' _ "$INV"

# ─── BILAN ───────────────────────────────────────────────────────────────────

echo ""
echo "──────────────────────────────────────"
echo "$((CASES - FAILURES))/$CASES cas OK"
echo "──────────────────────────────────────"
[ "$FAILURES" -eq 0 ]
