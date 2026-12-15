#!/bin/bash
# Hook pre-tool-bash — Projet toolkit SDLC
# Version : 2.3.1 | 2026-12-14 | Sprint SDLC-46 (protocole : onFailure — M-HOOKS-11) · 2.3.0 : SDLC-45 (M-HOOKS-10)
# Déclenché avant tout Bash/Edit/Write par Claude Code (matcher étendu — settings.json).
# Bloque les commandes incompatibles avec les contraintes du projet.
#
# Protocole Claude Code :
#   exit 0  = autoriser
#   exit 1  = NE bloque PAS — erreur non bloquante, la commande s'exécute
#             (doc Claude Code hooks, vérifié 23/09/2026) → toujours exit 2 pour bloquer ;
#             avec "onFailure": "block" (settings.json), tout code autre que 0 et 2 bloque (M-HOOKS-11)
#   exit 2  = bloquer avec message d'erreur affiché dans Claude Code
#
# Schéma JSON réel reçu sur stdin (confirmé empiriquement, Sprint SDLC-18 — capture directe
# sans restart de session, PAS une doc tierce) :
#   {"session_id":"...","hook_event_name":"PreToolUse","tool_name":"Bash"|"Edit"|"Write",
#    "tool_input":{"command":"..."}} ou {"tool_input":{"file_path":"...", ...}}
# Ancien schéma supposé ({"tool":"bash","input":{"command":"..."}}) confirmé erroné — $CMD
# était toujours vide depuis SDLC-14, les blocages [UNIVERSEL] ne matchaient jamais rien.
# Depuis SDLC-45, une entrée que le hook ne sait pas lire est refusée (M-HOOKS-10).
# Historique des règles : 07-DECISIONS-SDLC.md (M-HOOKS-01→10)

set -euo pipefail

INPUT=$(cat)

# [UNIVERSEL] Entrée illisible — refusée (M-HOOKS-10) : un hook qui ne lit pas son entrée ne protège
# rien (M-HOOKS-05). Illisible : pas du JSON, python3 absent, tool_name absent, ou Bash sans
# tool_input.command. Échappatoire réservée à l'humain : lancer Claude Code avec
# SDLC_HOOK_ENTREE_ILLISIBLE=avertir (le hook hérite de l'environnement de Claude Code).
ENTREE=$(echo "$INPUT" | python3 -c "
import sys, json
data = json.load(sys.stdin)
outil = data.get('tool_name')
lisible = isinstance(outil, str) and (outil != 'Bash' or isinstance(data.get('tool_input', {}).get('command'), str))
print('lisible' if lisible else 'illisible')
" 2>/dev/null || echo "illisible")
if [ "$ENTREE" != "lisible" ]; then
  if [ "${SDLC_HOOK_ENTREE_ILLISIBLE:-}" = "avertir" ]; then
    echo "AVERTISSEMENT : entrée du hook illisible, commande non vérifiée (SDLC_HOOK_ENTREE_ILLISIBLE=avertir)." >&2
    exit 0
  fi
  echo "BLOQUÉ : entrée du hook illisible (JSON invalide, schéma inattendu ou python3 absent) : aucune règle ne peut s'appliquer." >&2
  echo "Humain, hors session : corriger la cause, ou relancer Claude Code avec SDLC_HOOK_ENTREE_ILLISIBLE=avertir (08-hooks §1, M-HOOKS-10)." >&2
  exit 2
fi

TOOL=$(echo "$INPUT" | python3 -c "
import sys, json
data = json.load(sys.stdin)
print(data.get('tool_name', ''))
" 2>/dev/null || echo "")
# Continuation « \ + retour ligne » recollée : grep lit ligne par ligne (M-HOOKS-10)
CMD=$(echo "$INPUT" | python3 -c "
import sys, json
data = json.load(sys.stdin)
cmd = data.get('tool_input', {}).get('command', '').replace(chr(92) + chr(10), ' ')
sys.stdout.buffer.write(cmd.encode('utf-8', 'replace'))  # jamais d'échec d'encodage : CMD vide = règles muettes
" 2>/dev/null || echo "")
FILE_PATH=$(echo "$INPUT" | python3 -c "
import sys, json
data = json.load(sys.stdin)
print(data.get('tool_input', {}).get('file_path', ''))
" 2>/dev/null || echo "")

# ─── M-HOOKS-04 — garde-fou étape 4a (CLAUDE.md §Démarrage) ──────────────────────────────────
# Si une mémoire de sprint référence un spec absent du disque, bloquer toute action SAUF celle
# qui créerait/éditerait ce spec lui-même (carve-out anti auto-verrouillage dès la conception —
# cf. 07-DECISIONS-SDLC.md M-HOOKS-04).
SPRINT_MEMORY=".claude/sprint-memory.md"
if [ -f "$SPRINT_MEMORY" ]; then
  SPEC_PATH=$(grep -m1 "# Spec : " "$SPRINT_MEMORY" 2>/dev/null | sed 's/^# Spec : //')
  if [ -n "$SPEC_PATH" ] && [ ! -f "$SPEC_PATH" ]; then
    CARVE_OUT=0
    if [ "$TOOL" = "Write" ] || [ "$TOOL" = "Edit" ]; then
      # FILE_PATH est toujours absolu (confirmé empiriquement, Sprint SDLC-18) — comparer en
      # suffixe, jamais en égalité stricte avec SPEC_PATH qui reste relatif.
      if [[ "$FILE_PATH" == "$SPEC_PATH" || "$FILE_PATH" == */"$SPEC_PATH" || "$FILE_PATH" == */specs/Sprints/* || "$FILE_PATH" == */.claude/sprint-memory.md || "$FILE_PATH" == */.claude/reprise.md ]]; then
        CARVE_OUT=1
      fi
    fi
    # [M-HOOKS-06] Allowlist Bash lecture seule pendant le blocage — réduit le risque
    # d'auto-verrouillage total si un futur bug affecte le carve-out Write/Edit ci-dessus.
    # Une seule commande simple autorisée : pas de chaînage (;, &&, ||, |), pas de
    # redirection (>, >>), pas de substitution ($(), backticks) — sinon retombe au blocage.
    if [ "$TOOL" = "Bash" ] && ! echo "$CMD" | grep -qE '[;&|`]|\$\(|>'; then
      if echo "$CMD" | grep -qE '^[[:space:]]*(git[[:space:]]+(status|diff|log|show)\b|ls\b|cat\b|pwd\b|find\b|grep\b|head\b|tail\b|wc\b|bash[[:space:]]+-n\b)'; then
        CARVE_OUT=1
      fi
    fi
    if [ "$CARVE_OUT" -eq 0 ]; then
      echo "BLOQUÉ : étape 4a non exécutée — $SPEC_PATH référencé dans $SPRINT_MEMORY mais absent du disque." >&2
      echo "Créer ce fichier spec avant toute autre action (CLAUDE.md §Démarrage 4a)." >&2
      echo "Commandes en lecture seule autorisées pendant ce blocage (simples, sans chaînage ni redirection) : git status/diff/log/show, ls, cat, pwd, find, grep, head, tail, wc, bash -n." >&2
      echo "Recours en dernier ressort (hors session Claude Code, si aucun outil ne débloque) : rm -f $SPRINT_MEMORY" >&2
      exit 2
    fi
  fi
fi

# ─── BLOCAGES STRICTS ─────────────────────────────────────────────────────────────────────────

# [UNIVERSEL] git push --force — destructif sur l'historique partagé
# Option cherchée dans le seul segment du push (pas au-delà de ; & |) : bloque --force, -f même
# groupé (-fu), --force-with-lease et la forme +refspec, y compris après les options globales de git
# (git -C . push) ; laisse passer « git push … && git worktree remove --force … » et
# « git push …; rm -f … » (ELAG-1b, M-ARCH-10 ; durcissement repris du dépôt skills, M-HOOKS-10).
GIT_PUSH='git(\s+-[^[:space:]]+(\s+[^-[:space:]][^[:space:]]*)?)*\s+push\b'
if echo "$CMD" | grep -qE "${GIT_PUSH}[^;&|]*(\s(--force|-[a-zA-Z]*f[a-zA-Z]*)\b|\s\+[^[:space:]])"; then
  echo "BLOQUÉ : git push --force interdit." >&2
  echo "Utiliser git revert pour annuler un commit déjà poussé." >&2
  exit 2
fi

# [UNIVERSEL] rm récursif sur la racine, le dépôt, .claude ou un dossier critique (M-HOOKS-10)
# Options avant la cible, dans tout ordre (-rf, -fr, -r -f, -R, --recursive) ; cible avec ./ ou / devant,
# / final, guillemets ou redirection collée ; « src-old » n'est pas « src ». / ~ . * .git .claude restent toujours.
# Sous-chemins couverts pour .git et les dossiers critiques (.git/hooks, src/*), pas pour .claude.
DOSSIERS_CRITIQUES='specs|doc|exemples'  # dossiers propres à ce dépôt (liste inchangée depuis 2.2.0)
RM_CIBLE="(/|/\*|~|\.|\*|\.claude|(\.git|${DOSSIERS_CRITIQUES})(/[^[:space:];&|)<>\`\"']*)?)"
if echo "$CMD" | grep -qE "(^|[;&|\\(\`\"'[:space:]/])rm\s+([^;&|]*\s)?(-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)\s+([^;&|]*\s)?[\"']?(\./|/)?${RM_CIBLE}/?[\"']?([[:space:];&|)<>\`]|\$)"; then
  echo "BLOQUÉ : rm récursif sur la racine, le dépôt ou un dossier critique." >&2
  echo "Supprimer les fichiers individuellement ou demander confirmation." >&2
  exit 2
fi

# [UNIVERSEL] pkill -f / pgrep -f à motif non ancré — -f compare le motif à toute la ligne de
# commande : il attrape des processus étrangers, la session Claude Code comprise (M-HOOKS-09, S56-3)
# Une option placée entre -f et le motif (pgrep -f -l x) ne masque plus le motif ; la valeur d'une
# option courte (-u root, -P 123) n'est pas prise pour le motif (M-HOOKS-10).
PGREP_OPT='(-[a-zA-Z]*[uUPgGstdFOr]\s+[^[:space:]]+|-[a-zA-Z]*[^[:space:]uUPgGstdFOr]|--[^[:space:]]+)'
if echo "$CMD" | grep -qE '(^|[;&|[:space:](`/])pkill\b[^;&|]*\s(-[a-zA-Z0-9]*f[a-zA-Z0-9]*|--full)\b'; then
  echo "BLOQUÉ : pkill -f interdit (motif comparé à toute la ligne de commande)." >&2
  echo "Relever le PID avec un motif ancré (pgrep -f '^motif'), puis kill <PID>." >&2
  exit 2
fi
if echo "$CMD" | grep -qE "(^|[;&|[:space:](\`/])pgrep\b[^;&|]*\s(-[a-zA-Z0-9]*f[a-zA-Z0-9]*|--full)(\s+${PGREP_OPT})*\s+['\"]?[^'\"^[:space:]-]"; then
  echo "BLOQUÉ : pgrep -f avec un motif non ancré par ^." >&2
  echo "Ancrer le motif : pgrep -f '^python3 scripts/x.py'." >&2
  exit 2
fi

# ─── AVERTISSEMENTS NON BLOQUANTS ────────────────────────────────────────────────────────────

# [UNIVERSEL] sudo hors apt/snap/systemctl — risque système
if echo "$CMD" | grep -qE '^sudo\s+' && \
   ! echo "$CMD" | grep -qE 'sudo\s+(apt|snap|systemctl)'; then
  echo "AVERTISSEMENT : commande sudo hors apt/snap détectée." >&2
  echo "Vérifier que cette commande est nécessaire et documentée." >&2
fi

exit 0
