#!/bin/bash
# Hook pre-compact — Projet toolkit SDLC
# Version : 1.1.0 | 2026-12-14 | Sprint SDLC-46 — schéma trigger, chemin depuis la racine (M-HOOKS-08, M-HOOKS-11)
# Déclenché par Claude Code avant toute compaction (manuelle ou automatique).
# Écrit un checkpoint dans .claude/sprint-memory.md pour que la reprise après
# une pause forcée par tranche horaire suive le même chemin que la reprise
# après crash (M-PROC-13).
#
# Schéma reçu sur stdin (code.claude.com/docs/en/hooks, lu le 14/12/2026) :
#   {"session_id":"...","transcript_path":"...","cwd":"...","hook_event_name":"PreCompact",
#    "trigger":"manual"|"auto","custom_instructions":null}
# compaction_reason (schéma lu en SDLC-23) reste lu en repli (M-HOOKS-08).
#
# PreCompact peut bloquer via {"decision":"block"} mais ce script ne l'utilise jamais —
# toujours exit 0, y compris en cas d'échec de parsing JSON ou d'écriture fichier.

set -uo pipefail  # pas -e : un échec partiel ne doit jamais empêcher le exit 0 final

INPUT=$(cat)
# Une valeur par ligne : le chemin du transcript peut contenir des espaces
{ read -r TRIGGER; read -r TRANSCRIPT; } <<< "$(echo "$INPUT" | python3 -c "
import sys, json
data = json.load(sys.stdin)
print(data.get('trigger') or data.get('compaction_reason') or 'unknown')
print(data.get('transcript_path', '-'))
" 2>/dev/null || printf 'unknown\n-\n')"

# Chemin depuis la racine du projet : le hook tourne dans le répertoire courant de la
# session, qui peut être un sous-dossier après un cd (M-HOOKS-11)
MEMORY_FILE="${CLAUDE_PROJECT_DIR:-.}/.claude/sprint-memory.md"

# Rien à checkpointer si aucun sprint actif (fichier absent) — ne pas en créer un.
if [ -f "$MEMORY_FILE" ]; then
  TIMESTAMP=$(date +%H:%M)
  ENTRY="[$TIMESTAMP] CHECKPOINT — compaction trigger=$TRIGGER — transcript : \`$TRANSCRIPT\`"
  # Entrée la plus récente en tête, juste sous le header 2 lignes (cohérent
  # avec le format accumulatif déjà utilisé pour SESSION_BRIDGE.md, M-PROC-22).
  HEADER=$(head -2 "$MEMORY_FILE" 2>/dev/null)
  REST=$(tail -n +3 "$MEMORY_FILE" 2>/dev/null)
  { printf '%s\n' "$HEADER" "$ENTRY" "$REST"; } > "${MEMORY_FILE}.tmp" 2>/dev/null \
    && mv "${MEMORY_FILE}.tmp" "$MEMORY_FILE" 2>/dev/null
fi

exit 0
