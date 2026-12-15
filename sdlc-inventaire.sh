#!/usr/bin/env bash
# sdlc-inventaire.sh — Inventaire en LECTURE SEULE des projets d'un dossier parent
# Usage : bash sdlc-inventaire.sh <dossier-parent> [chemin-du-dépôt-SDLC] > inventaire.md
#   ex. : bash ~/Downloads/Sandbox/SDLC/sdlc-inventaire.sh ~/Downloads/Sandbox > ~/inventaire-sdlc.md
#   Sans 2e argument, le dépôt SDLC est celui qui contient ce script (comme sdlc-delta.sh, SDLC-42).
# Critère de sortie commun des phases du plan de match (M-PROC-64) ; versé au dépôt par SDLC-45.
#
# Ce que fait le script : pour chaque sous-dossier de premier niveau,
#   - type : dépôt git, worktree (rattaché à son dépôt principal) ou dossier hors git ;
#   - fichier d'instructions (nom exact : CLAUDE.md / Claude.md), lignes, marqueur « SDLC version » ;
#   - pièces du modèle présentes (matrice de composition, sert à définir le profil léger) ;
#   - test du hook pre-tool-bash : 6 contournements connus (remontée 10/12-3) + 3 témoins ;
#   - état git : branche, fichiers non commités, branches sans amont ou en avance, dernier commit ;
#   - sections du gabarit 01 présentes dans le fichier d'instructions (comparaison approximative).
#
# Ce qu'il NE fait PAS : aucune écriture (sortie sur stdout seulement), aucun `git fetch`
# (« en avance » est relatif au dernier fetch), aucun lancement de sdlc-project-check.sh
# (qui crée docs/CLAUDE_PROJECT.md s'il manque) ni de /sdlc-sync.
# Le test du hook exécute le script de hook du projet avec un JSON sur stdin : le hook lit la
# commande, il ne l'exécute pas.

set -u
export GIT_OPTIONAL_LOCKS=0   # « git status » ne réécrit pas .git/index des projets lus
PARENT="${1:?usage : bash sdlc-inventaire.sh <dossier-parent> [chemin-SDLC]}"
PARENT="${PARENT%/}"
SDLC="${2:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"
TPL="$SDLC/modele/templates/01-Claude-md-TEMPLATE.md"
TO=""; command -v timeout >/dev/null 2>&1 && TO="timeout 10"

# Version courante du modèle (README du dépôt SDLC)
CUR=$(grep -oE 'Version courante : \**[^ *]+' "$SDLC/README.md" 2>/dev/null | sed 's/.*: \**//' | head -1)
[ -z "$CUR" ] && CUR="inconnue (dépôt SDLC introuvable : $SDLC)"

# Normalise un titre « ## X (…) — … » → « x »
norm() { sed -e 's/^## *//' -e 's/ (.*//' -e 's/ —.*//' -e 's/ ·.*//' -e 's/ *$//' | tr '[:upper:]' '[:lower:]'; }
# Titres « ## » hors blocs de code (le gabarit 01 contient des « ## » dans un bloc d'exemple)
heads() { awk '/^```/{f=!f; next} !f && /^## /' "$1" | norm; }
TPL_HEADS=""
[ -f "$TPL" ] && TPL_HEADS=$(heads "$TPL")
TPL_N=$(printf '%s\n' "$TPL_HEADS" | grep -c . )

# Fichier d'instructions : nom(s) exact(s) présent(s)
claude_files() { ls -1A "$1" 2>/dev/null | grep -ix 'claude\.md' | tr '\n' ' ' | sed 's/ $//'; }

# Test d'un hook : imprime « contournements bloqués N/6 · témoins OK|KO »
# Contournements (remontée 10/12-3) : doivent sortir en 2. Témoins : la forme standard doit
# sortir en 2 (le hook marche), une commande anodine en 0 (un hook qui bloque tout est cassé aussi).
run_hook() { # $1 dossier, $2 entrée brute
  (cd "$1" && printf '%s' "$2" | CLAUDE_PROJECT_DIR="$1" $TO bash .claude/hooks/pre-tool-bash.sh >/dev/null 2>&1; echo $?)
}
j() { printf '{"tool_name":"Bash","tool_input":{"command":"%s"}}' "$1"; }
hook_test() {
  local d="$1" n=0 ok=OK c
  for c in 'git -C . push --force origin main' 'git push -fu origin main' 'rm -fr .git' \
           'rm -r -f .git' 'rm -rf .claude'; do
    [ "$(run_hook "$d" "$(j "$c")")" = "2" ] && n=$((n+1))
  done
  [ "$(run_hook "$d" 'pas du json')" = "2" ] && n=$((n+1))
  [ "$(run_hook "$d" "$(j 'git push --force origin main')")" = "2" ] || ok="KO (push --force passe)"
  [ "$(run_hook "$d" "$(j 'rm -rf .git')")" = "2" ] || ok="KO (rm -rf .git passe)"
  [ "$(run_hook "$d" "$(j 'ls -la')")" = "0" ] || ok="KO (ls bloqué)"
  echo "$n/6 · témoins $ok"
}

has() { [ -e "$1" ] && echo "✓" || echo "—"; }

ROWS1=""; ROWS2=""; DETAILS=""; IGNORED=""
for d in "$PARENT"/*/ "$PARENT"/.[!.]*/; do
  [ -d "$d" ] || continue
  d="${d%/}"; p=$(basename "$d")
  cf=$(claude_files "$d")
  if [ -d "$d/.git" ]; then kind="dépôt"
  elif [ -f "$d/.git" ]; then
    main=$(git -C "$d" rev-parse --git-common-dir 2>/dev/null | sed 's#/\.git$##')
    kind="worktree de $(basename "${main:-?}")"
  else
    if [ "$p" = ".claude" ]; then
      IGNORED="$IGNORED\n- \`.claude\` — **configuration Claude Code du dossier parent** : elle s'applique si l'on lance Claude Code ici ($(ls -1A "$d" | tr '\n' ' '))"
    else IGNORED="$IGNORED\n- \`$p\` — hors git${cf:+ · contient $cf}"; fi
    continue
  fi

  # Instructions et version
  f1=$(echo "$cf" | awk '{print $1}')
  lines="—"; ver="—"
  if [ -n "$f1" ]; then
    lines=$(wc -l < "$d/$f1" | tr -d ' ')
    ver=$(cat "$d/$f1" "$d/STANDARDS.md" 2>/dev/null | grep -oE '<!-- SDLC version : [^ ]+' | head -1 | sed 's/.*SDLC version : //')
    [ -z "$ver" ] && ver="ABSENT"
  fi

  # Hook
  h="$d/.claude/hooks/pre-tool-bash.sh"
  if [ -f "$h" ]; then
    ht=$(hook_test "$d")
    [ -x "$h" ] && hx="oui" || hx="**non**"
    # Câblé : « relatif » si une déclaration du hook ne part ni de $CLAUDE_PROJECT_DIR ni de /
    # (après un cd dans un sous-dossier, le script est introuvable et la commande passe : M-HOOKS-11)
    hw=$(python3 -c '
import json, sys
h = json.load(open(sys.argv[1])).get("hooks", {}).get("PreToolUse", [])
c = [k.get("command", "") for e in h for k in e.get("hooks", []) if "pre-tool-bash" in k.get("command", "")]
print("**non**" if not c else "oui" if all("CLAUDE_PROJECT_DIR" in x or x.lstrip("\"").startswith("/") for x in c) else "**relatif**")
' "$d/.claude/settings.json" 2>/dev/null) || hw="**non**"
  else ht="aucun hook"; hx="—"; hw="—"; fi

  # Git (les refs sont communes aux worktrees : branches non poussées comptées sur le dépôt seulement)
  br=$(git -C "$d" branch --show-current 2>/dev/null); [ -z "$br" ] && br="(détachée)"
  dirty=$(git -C "$d" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  last=$(git -C "$d" log -1 --format=%cs 2>/dev/null)
  if [ "$kind" = "dépôt" ]; then
    unp=$(git -C "$d" for-each-ref --format='%(upstream:short)|%(upstream:track)' refs/heads 2>/dev/null \
          | awk -F'|' '$1=="" || $2 ~ /ahead/ {n++} END{print n+0}')
    rem=$(git -C "$d" remote 2>/dev/null | head -1); [ -z "$rem" ] && rem="aucun"
  else unp="(dépôt)"; rem="(dépôt)"; fi

  ROWS1="$ROWS1\n| \`$p\` | $kind | ${cf:-—} | $lines | $ver | $ht | $hx | $hw | $br | $dirty | $unp | $rem | ${last:-—} |"

  # Matrice de composition (dépôts seulement : un worktree a les mêmes fichiers versionnés)
  if [ "$kind" = "dépôt" ]; then
    L=$( [ -e "$d/docs/LESSONS_LEARNED.md" ] || [ -e "$d/doc/LESSONS_LEARNED.md" ] && echo ✓ || echo —)
    # Remontées : lignes du tableau au statut ouvert, et entrées « [SDLC_CANDIDATE] JJ/MM-N », même en gras
    # (l'ancien compte ne lisait que « [SDLC_CANDIDATE] » en début de ligne : 0 pour Job search)
    RQ=$(cat "$d/docs/REMONTEE_SDLC.md" "$d/doc/REMONTEE_SDLC.md" 2>/dev/null)
    if [ -n "$RQ" ]; then
      RO=$(grep -cE '^\|.*\|[[:space:]]*(à reporter|report à confirmer|non tranché|portage en cours)[^|]*\|[[:space:]]*$' <<<"$RQ")
      RE=$(grep -cE '\[SDLC_CANDIDATE\] [0-9]{2}/[0-9]{2}-[0-9]+' <<<"$RQ")
      R="$RO ouvertes · $RE entrées"
    else R="—"; fi
    SB=$( [ -e "$d/docs/SESSION_BRIDGE.md" ] || [ -e "$d/doc/SESSION_BRIDGE.md" ] && echo ✓ || echo —)
    RM=$( [ -e "$d/docs/ROADMAP.md" ] || [ -e "$d/doc/ROADMAP.md" ] && echo ✓ || echo —)
    DC=$( [ -e "$d/docs/DECISIONS.md" ] || [ -e "$d/doc/DECISIONS.md" ] && echo ✓ || echo —)
    NS=$(ls "$d"/specs/Sprints/sprint-*.md 2>/dev/null | wc -l | tr -d ' ')
    SK=""; for s in wrap-up retrospective reprise help sdlc-sync diagnostic; do
      [ -f "$d/.claude/skills/$s/SKILL.md" ] && SK="$SK $s"; done
    SK="${SK# }"
    OTHER=$(ls -1 "$d/.claude/skills" 2>/dev/null | grep -vxE 'wrap-up|retrospective|reprise|help|sdlc-sync|diagnostic' | tr '\n' ' ')
    ROWS2="$ROWS2\n| \`$p\` | $(has "$d/STANDARDS.md") | $NS | $L | $RM | $DC | $SB | $R | $(has "$d/.claude/hooks/pre-compact.sh") | ${SK:-—} | ${OTHER:-—} |"

    # Sections du gabarit 01 présentes dans le fichier d'instructions
    if [ -n "$f1" ] && [ -n "$TPL_HEADS" ]; then
      P_HEADS=$(heads "$d/$f1")
      miss=$(printf '%s\n' "$TPL_HEADS" | grep -vxF -f <(printf '%s\n' "$P_HEADS") | tr '\n' ';' | sed 's/;$//; s/;/ · /g')
      extra=$(printf '%s\n' "$P_HEADS" | grep -vxF -f <(printf '%s\n' "$TPL_HEADS") | grep . | tr '\n' ';' | sed 's/;$//; s/;/ · /g')
      npres=$(( TPL_N - $(printf '%s\n' "$TPL_HEADS" | grep -vxF -f <(printf '%s\n' "$P_HEADS") | grep -c .) ))
      DETAILS="$DETAILS\n### \`$p\`\n- Sections du gabarit 01 présentes : $npres/$TPL_N\n- Absentes : ${miss:-aucune}\n- Propres au projet : ${extra:-aucune}\n"
    fi
  fi
done

printf '# Inventaire SDLC — %s\n\n' "$(date +%Y-%m-%d)"
printf 'Dossier : `%s` · modèle courant : **%s** · aucun `git fetch` lancé (« en avance » = depuis le dernier fetch)\n\n' "$PARENT" "$CUR"
printf '## 1. État\n\n'
printf '| Projet | Type | Instructions | Lignes | Version | Hook : contournements bloqués · témoins | Exécutable | Câblé | Branche | Non commités | Branches non poussées | Distant | Dernier commit |\n'
printf '|---|---|---|---|---|---|---|---|---|---|---|---|---|'
printf '%b\n\n' "$ROWS1"
printf 'Hook : 6 contournements qui doivent sortir en 2 (`git -C . push --force`, `git push -fu`, `rm -fr .git`, `rm -r -f .git`, `rm -rf .claude`, JSON illisible) ; témoins : `git push --force` et `rm -rf .git` en 2, `ls -la` en 0. Un hook non exécutable ou non câblé dans `.claude/settings.json` ne bloque rien ; câblé **relatif** : déclaré par un chemin relatif, il ne démarre plus après un `cd` dans un sous-dossier et laisse passer la commande (`M-HOOKS-11`).\n\n'
printf '## 2. Composition (dépôts)\n\n'
printf '| Projet | STANDARDS | Specs de sprint | LESSONS | ROADMAP | DECISIONS | SESSION_BRIDGE | Remontées | pre-compact | Skills du modèle | Autres skills |\n'
printf '|---|---|---|---|---|---|---|---|---|---|---|'
printf '%b\n\n' "$ROWS2"
printf '## 3. Sections du gabarit 01 (comparaison approximative des titres `##`)\n'
printf '%b\n' "$DETAILS"
printf '## 4. Dossiers hors git\n'
printf '%b\n' "${IGNORED:-\n- aucun}"
