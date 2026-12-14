#!/bin/bash
# sdlc-validate-test.sh — Suite de tests de sdlc-validate.sh
# Usage : bash tests/sdlc-validate-test.sh
# Sprint ECO-7 · specs/Sprints/sprint-ECO-7-durcissement-validate.md
#
# Chaque cas copie le dépôt dans un répertoire temporaire, y injecte un défaut
# ciblé, lance le validateur sur la copie (SDLC_VALIDATE_ROOT) et vérifie que le
# BON contrôle a parlé : exit 1 ET ligne « ❌ C<n> · » dans la sortie. Un exit 1
# seul ne le prouve pas — tous les contrôles tournent sans s'arrêter au premier échec.
# Le dépôt réel n'est jamais modifié (M-PROC-30) : tout vit sous mktemp -d.
#
# Patron repris de obra/superpowers/tests/ (mktemp -d + trap + pass/fail).
# Codes de sortie : 0 = tous les cas passent · 1 = ≥ 1 cas en échec.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
VALIDATOR="$REPO_ROOT/sdlc-validate.sh"
TEST_ROOT="$(mktemp -d)"
cleanup() { rm -rf "$TEST_ROOT"; }
trap cleanup EXIT

FAILURES=0
CASES=0
pass() { CASES=$((CASES + 1)); echo "  [PASS] $1"; }
fail() { CASES=$((CASES + 1)); FAILURES=$((FAILURES + 1)); echo "  [FAIL] $1"; }

# ─── OUTILLAGE ───────────────────────────────────────────────────────────────

# Copie du dépôt sans .git/ ni exemples/ (91 Mo que le validateur ne lit pas).
# Le cas « baseline » garantit que cette exclusion ne retire rien d'utile.
make_fixture() {
  local dir="$TEST_ROOT/$1"
  mkdir -p "$dir"
  ( cd "$REPO_ROOT" && tar --exclude=./.git --exclude=./exemples -cf - . ) | ( cd "$dir" && tar -xf - )
  echo "$dir"
}

# Lance le validateur sur une fixture ; sortie dans $OUT, code dans $RC.
run_validate() {
  OUT=$(SDLC_VALIDATE_ROOT="$1" bash "$VALIDATOR" 2>&1)
  RC=$?
}

# Le contrôle C<n> doit être rouge et le script sortir en 1.
# Motif « ❌ C<n> · » complet : « C1 » seul matcherait aussi « C10 ».
assert_red() {
  local n="$1" label="$2"
  if [ "$RC" -eq 1 ] && grep -qF -- "❌ C$n ·" <<<"$OUT"; then
    pass "C$n rouge — $label"
  else
    fail "C$n rouge — $label (exit=$RC)"
    grep -E "^(✅|❌) C" <<<"$OUT" | sed 's/^/        /'
  fi
}

# Le contrôle C<n> doit être vert (quel que soit l'état des autres).
assert_green() {
  local n="$1" label="$2"
  if grep -qF -- "✅ C$n ·" <<<"$OUT"; then
    pass "C$n vert — $label"
  else
    fail "C$n vert — $label (exit=$RC)"
    grep -A6 -F -- "❌ C$n ·" <<<"$OUT" | sed 's/^/        /'
  fi
}

# ─── CAS ─────────────────────────────────────────────────────────────────────

echo ""
echo "sdlc-validate-test — $(date +%d/%m/%Y)"
echo ""

# Baseline : fixture non modifiée → tout vert. Sans ce cas, un rouge ailleurs
# pourrait venir de la copie elle-même et non du défaut injecté.
F=$(make_fixture baseline)
run_validate "$F"
if [ "$RC" -eq 0 ]; then
  pass "baseline — fixture non modifiée, exit 0"
else
  fail "baseline — fixture non modifiée (exit=$RC)"
  grep -E "^❌" <<<"$OUT" | sed 's/^/        /'
fi

# C8 — un script shell syntaxiquement invalide
F=$(make_fixture c8)
printf '#!/bin/bash\nif then\n' > "$F/zz-broken.sh"
run_validate "$F"
assert_red 8 "script zz-broken.sh invalide"

# C8 — un script shell invalide sous tests/ (la suite elle-même doit être couverte)
F=$(make_fixture c8-tests)
printf '#!/bin/bash\nif then\n' > "$F/tests/zz-broken.sh"
run_validate "$F"
assert_red 8 "script tests/zz-broken.sh invalide"

# C1 — README.md et CHANGELOG.md divergent sur la version courante
F=$(make_fixture c1)
sed -i '0,/^## \[/s/^## \[[^]]*\]/## [v9.9+FAUX]/' "$F/CHANGELOG.md"
run_validate "$F"
assert_red 1 "première entrée CHANGELOG.md altérée"

# C2 — un template sans marqueur de version dans ses 3 premières lignes
F=$(make_fixture c2)
sed -i '1,3s/v[0-9][0-9]*\.[0-9][0-9]*/vX/g' "$F/modele/templates/01-Claude-md-TEMPLATE.md"
run_validate "$F"
assert_red 2 "marqueur de version retiré de modele/templates/01-Claude-md-TEMPLATE.md"

# C2 — frontmatter en tête d'un template de skill : la version est lue après lui (ELAG-1b)
F=$(make_fixture c2-fm-sans-version)
sed -i '/<!-- Template SDLC v/d' "$F/modele/skills/retrospective/SKILL.md"
run_validate "$F"
assert_red 2 "frontmatter présent, commentaire de version retiré de modele/skills/retrospective/SKILL.md"

F=$(make_fixture c2-fm-avec-version)
run_validate "$F"
assert_green 2 "frontmatter de 4 lignes suivi du commentaire de version (templates de skills)"

# C3 — un placeholder résiduel en prose dans un fichier de référence
F=$(make_fixture c3)
printf '\nPropriétaire : [À REMPLIR]\n' >> "$F/README.md"
run_validate "$F"
assert_red 3 "[À REMPLIR] en prose dans README.md"

# C4 — le skill vivant diverge de son template (section ajoutée d'un seul côté)
F=$(make_fixture c4)
printf '\n## Section parasite\n' >> "$F/.claude/skills/wrap-up/SKILL.md"
run_validate "$F"
assert_red 4 "## ajouté à .claude/skills/wrap-up/SKILL.md seulement"

# Fichiers d'étapes d'un skill (P-15, SDLC-43) : absents, divergents, non cités ou sans version → rouge.
ET_TPL="modele/templates/03-wrap-up-etapes"; ET_LIVE=".claude/skills/wrap-up/etapes"
F=$(make_fixture c4-etape-absente)
rm "$F/$ET_LIVE/4-cloture.md"
run_validate "$F"
assert_red 4 "étape 4-cloture.md retirée du skill installé"

F=$(make_fixture c4-etapes-dossier-absent)
rm -r "$F/$ET_LIVE"
run_validate "$F"
assert_red 4 "dossier etapes/ retiré du skill installé"

F=$(make_fixture c4-etape-titre)
printf '\n### Sous-section parasite\n' >> "$F/$ET_LIVE/0-bilan.md"
run_validate "$F"
assert_red 4 "### ajouté à une étape du skill installé seulement"

F=$(make_fixture c4-etape-citee-absente)
rm "$F/$ET_LIVE/1-retrospective.md" "$F/$ET_TPL/1-retrospective.md"
run_validate "$F"
assert_red 4 "étape citée par SKILL.md, absente des deux côtés"

F=$(make_fixture etape-non-citee)
printf '# demo\n<!-- Template SDLC v1.0 -->\n' | tee "$F/$ET_TPL/9-demo.md" > "$F/$ET_LIVE/9-demo.md"
run_validate "$F"
assert_red 4 "étape présente des deux côtés, citée par aucun SKILL.md"
assert_red 6 "étape du gabarit absente de 00-CONTEXT.md §1"
assert_red 10 "étape du gabarit citée dans aucun HTML"

F=$(make_fixture c4-etape-hors-deroule)
for s in "$F/modele/templates/03-wrap-up-SKILL-TEMPLATE.md" "$F/.claude/skills/wrap-up/SKILL.md"; do
  sed -i '/^| .*etapes\/4-cloture\.md/d' "$s"; printf '<!-- voir etapes/4-cloture.md -->\n' >> "$s"
done
run_validate "$F"
assert_red 4 "étape retirée du tableau du déroulé, encore citée en commentaire"

F=$(make_fixture c2-etape)
sed -i '/<!-- Template SDLC v/d' "$F/$ET_TPL/3-documentation.md"
run_validate "$F"
assert_red 2 "commentaire de version retiré d'une étape du gabarit"

# C5 — un hook actif lit une clé JSON que le template ne documente pas
F=$(make_fixture c5)
printf "\n# data.get('zz_cle_fantome')\n" >> "$F/.claude/hooks/pre-tool-bash.sh"
run_validate "$F"
assert_red 5 "clé data.get('zz_cle_fantome') dans pre-tool-bash.sh seulement"

# C6 — un fichier numéroté sur disque, absent de la carte 00-CONTEXT.md §1
F=$(make_fixture c6)
printf '<!-- Template SDLC v1.0 -->\n# Orphelin\n' > "$F/99-orphelin.md"
run_validate "$F"
assert_red 6 "99-orphelin.md absent de 00-CONTEXT.md §1"

# C7 — un identifiant de décision attribué deux fois
F=$(make_fixture c7)
printf '\n## M-PROC-25 · Doublon injecté\n' >> "$F/07-DECISIONS-SDLC.md"
run_validate "$F"
assert_red 7 "## M-PROC-25 dupliqué dans 07-DECISIONS-SDLC.md"

# C9 — le site docs/ porte une autre version que README.md
F=$(make_fixture c9)
sed -i 's/"version"[[:space:]]*:[[:space:]]*"[^"]*"/"version": "v9.9+FAUX"/' "$F/docs/meta.json"
run_validate "$F"
assert_red 9 "version altérée dans docs/meta.json"

# C10 — un livrable HTML a perdu son marqueur de version
F=$(make_fixture c10)
sed -i 's/SDLC version : /SDLC-version-retiree : /' "$F/docs/SPEC.html"
run_validate "$F"
assert_red 10 "marqueur « SDLC version : » retiré de docs/SPEC.html"

# C6 — un fichier ajouté dans modele/templates/, absent de l'index de 00-CONTEXT.md §1 (M-ARCH-12)
F=$(make_fixture c6-modele)
printf '<!-- Template SDLC v1.0 -->\n# Orphelin\n' > "$F/modele/templates/99-orphelin-TEMPLATE.md"
run_validate "$F"
assert_red 6 "modele/templates/99-orphelin-TEMPLATE.md absent de 00-CONTEXT.md §1"

# C2 — un skill du modèle (modele/skills/) sans commentaire de version après son frontmatter
F=$(make_fixture c2-modele-skills)
sed -i '/<!-- Template SDLC v/d' "$F/modele/skills/help/SKILL.md"
run_validate "$F"
assert_red 2 "commentaire de version retiré de modele/skills/help/SKILL.md"

# C2, C6, C10 — répertoire du modèle vide : énumération vide → rouge, jamais vert sur rien (pre-mortem SDLC-37)
F=$(make_fixture c2-modele-vide)
rm -r "$F/modele/skills"
run_validate "$F"
assert_red 2 "modele/skills/ retiré — énumération vide"
assert_red 6 "modele/skills/ retiré — énumération vide"
assert_red 10 "modele/skills/ retiré — énumération vide"
if grep -qF "aucun fichier sous modele/templates/" <<<"$OUT"; then
  fail "garde « répertoire vide » : modele/templates/ (non vide) signalé à tort"
else
  pass "garde « répertoire vide » : seul modele/skills/ signalé"
fi

# C10 — un fichier de modele/ non cité dans un livrable HTML
F=$(make_fixture c10-modele)
mkdir -p "$F/modele/skills/zz-demo"
printf -- '---\nname: zz-demo\ndescription: x\n---\n<!-- Template SDLC v1.0 -->\n' > "$F/modele/skills/zz-demo/SKILL.md"
run_validate "$F"
assert_red 10 "modele/skills/zz-demo/SKILL.md cité dans aucun HTML"


# C11 — le CLAUDE.md bootstrappé dépasse le budget (M-PROC-49) : une ligne de
# plus dans 01 → rouge ; un octet de plus sans ligne nouvelle → rouge aussi (une
# compression qui allonge les lignes ne passe pas) ; à la mesure exacte → vert.
# Ces cas supposent budget = mesure (cliquet, M-PROC-49) : un retrait dans 01 sans
# baisse des constantes les fait échouer — c'est voulu, abaisser BUDGET_* d'abord.
F=$(make_fixture c11-ligne)
printf 'Ligne ajoutée au-delà du budget.\n' >> "$F/modele/templates/01-Claude-md-TEMPLATE.md"
run_validate "$F"
assert_red 11 "une ligne de plus dans modele/templates/01-Claude-md-TEMPLATE.md"

F=$(make_fixture c11-octet)
sed -i '$ s/$/x/' "$F/modele/templates/01-Claude-md-TEMPLATE.md"
run_validate "$F"
assert_red 11 "un octet de plus dans 01, même nombre de lignes"

F=$(make_fixture c11-exact)
run_validate "$F"
assert_green 11 "CLAUDE.md bootstrappé à la mesure exacte du budget"

# Un bump de version plus long réécrit la ligne « SDLC version : » du CLAUDE.md
# produit : C11 doit rester vert, aucune règle n'a changé (C1/C9/C10 rougissent, normal).
F=$(make_fixture c11-version)
sed -i 's/^\*\*Version courante : [^*]*\*\*/**Version courante : v2.0+SPRINT-AU-NOM-TRES-LONG**/' "$F/README.md"
run_validate "$F"
assert_green 11 "bump vers un nom de version plus long, aucune règle modifiée"

# C4 — paire 13 ↔ skill reprise installée dans ce dépôt (M-PROC-55, SDLC-33 lot 1b) :
# un ## ajouté d'un seul côté → rouge ; skill retirée → rouge (aucune exception C4).
F=$(make_fixture c4-reprise)
printf '\n## Section parasite\n' >> "$F/.claude/skills/reprise/SKILL.md"
run_validate "$F"
assert_red 4 "## ajouté à .claude/skills/reprise/SKILL.md seulement"

F=$(make_fixture c4-reprise-absente)
rm -r "$F/.claude/skills/reprise"
run_validate "$F"
assert_red 4 "skill reprise retirée du dépôt, sans exception C4"

# C12 — marqueur « Statut » en ligne 1 des specs de sprint (M-PROC-55)
# Spec visée : la première de la fixture (aucun nom en dur, résiste aux renommages).
F=$(make_fixture c12-absent)
S12=$(ls "$F"/specs/Sprints/sprint-*.md | head -1)
sed -i '1d' "$S12"
run_validate "$F"
assert_red 12 "ligne 1 « Statut : … » retirée d'une spec de sprint"

F=$(make_fixture c12-date)
S12=$(ls "$F"/specs/Sprints/sprint-*.md | head -1)
sed -i '1s/.*/Statut : clos — 20\/11\/2026/' "$S12"
run_validate "$F"
assert_red 12 "date de clôture au format JJ/MM/AAAA au lieu de AAAA-MM-JJ"

F=$(make_fixture c12-hors-motif)
printf '# Analyse sans marqueur\n' > "$F/specs/Sprints/ANALYSE-zz-sans-marqueur.md"
run_validate "$F"
assert_green 12 "fichier de specs/Sprints/ hors motif sprint-*.md, sans marqueur"

# C12 — champ « Modèle exécutant » des specs ouvertes (M-PROC-53, LL-T16)
F=$(make_fixture c12-modele-absent)
printf 'Statut : ouvert\n# Sprint ZZ — test\n' > "$F/specs/Sprints/sprint-zz-test.md"
run_validate "$F"
assert_red 12 "spec ouverte sans ligne « **Modèle exécutant :** »"

F=$(make_fixture c12-modele-placeholder)
printf 'Statut : ouvert\n# Sprint ZZ — test\n**Modèle exécutant :** [modèle de la session, ex : claude-opus-5-5]\n' > "$F/specs/Sprints/sprint-zz-test.md"
run_validate "$F"
assert_red 12 "spec ouverte dont « Modèle exécutant » est resté au placeholder du gabarit"

F=$(make_fixture c12-modele-clos)
printf 'Statut : clos — 2026-11-20\n# Sprint ZZ — test\n' > "$F/specs/Sprints/sprint-zz-test.md"
run_validate "$F"
assert_green 12 "spec close sans « Modèle exécutant » (champ exigé des seules specs ouvertes)"

F=$(make_fixture c12-modele-tbd)
printf 'Statut : ouvert\n# Sprint ZZ — test\n**Modèle exécutant :** TBD\n' > "$F/specs/Sprints/sprint-zz-test.md"
run_validate "$F"
assert_red 12 "spec ouverte dont « Modèle exécutant » vaut TBD"

F=$(make_fixture c12-modele-renseigne)
printf 'Statut : ouvert\n# Sprint ZZ — test\n**Modèle exécutant :**\tclaude-opus-5-5\n' > "$F/specs/Sprints/sprint-zz-test.md"
run_validate "$F"
assert_green 12 "spec ouverte avec « Modèle exécutant » renseigné (séparé par une tabulation)"

# ─── C3 · NON-AVEUGLEMENT ────────────────────────────────────────────────────
# C3 exemptait autrefois des fichiers entiers (C3_EXCEPTIONS) : un vrai résidu
# y passait sans alerte. Ces cas prouvent que le grain ligne voit les résidus
# en prose SANS rougir sur les citations légitimes (code inline, blocs fencés,
# titre et index de la décision M-TMPL-01).

# Résidu en prose dans un fichier autrefois exempté en entier
F=$(make_fixture c3-06-prose)
printf '\nResponsable du bootstrap : [À REMPLIR]\n' >> "$F/06-PDR-bootstrap.md"
run_validate "$F"
assert_red 3 "[À REMPLIR] en prose dans 06-PDR-bootstrap.md"

# Résidu en prose dans 07-DECISIONS-SDLC.md, sur une ligne sans M-TMPL-01
F=$(make_fixture c3-07-prose)
printf '\nDécideur : [À REMPLIR]\n' >> "$F/07-DECISIONS-SDLC.md"
run_validate "$F"
assert_red 3 "[À REMPLIR] en prose dans 07-DECISIONS-SDLC.md, hors M-TMPL-01"

# Marqueur NON échappé dans un bloc fencé : citation, doit rester vert.
# Sans cette injection, l'exclusion des fences ne serait testée sur rien
# (les fences existantes citent la forme échappée, que C3 ne matche pas).
F=$(make_fixture c3-fence)
printf '\n```bash\ngrep "[→ ADAPTER]" Claude.md\n```\n' >> "$F/06-PDR-bootstrap.md"
run_validate "$F"
assert_green 3 "[→ ADAPTER] dans un bloc fencé de 06-PDR-bootstrap.md"

# Citations légitimes en place (06 l. 40 inline, 07 titre + index M-TMPL-01)
F=$(make_fixture c3-legit)
run_validate "$F"
assert_green 3 "citations légitimes en place, sans injection"

# ─── BILAN ───────────────────────────────────────────────────────────────────

echo ""
echo "──────────────────────────────────────"
echo "$((CASES - FAILURES))/$CASES cas OK"
echo "──────────────────────────────────────"
[ "$FAILURES" -eq 0 ]
