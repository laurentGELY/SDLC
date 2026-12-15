Statut : clos — 2026-12-14
# Sprint SDLC-46 — Hooks déclarés depuis la racine, checkpoint au schéma de la doc, sections d'installation en position de commande
<!-- PDR rédigé dans le projet Claude.ai « SDLC » le 14/12/2026 sur main @ b7ae470 · reprise : claude/REPRISE-phase-1-hook.md (phase 1b) · décision humaine du 14/12/2026 : remontées traitées en deux sprints, hook d'abord · gabarit 04 v2.8 · exécution à blanc sur un clone de b7ae470 : voir §Dépendances -->

**Type :** Fix
**Taille :** S
**Surface :** `modele/templates/08-hooks-TEMPLATE.md` ; `sdlc-init.sh` ; `.claude/settings.json`, `.claude/hooks/pre-compact.sh`, `.claude/hooks/pre-tool-bash.sh` (commentaire) ; `sdlc-inventaire.sh` ; `sdlc-validate.sh` (budget C11) ; `tests/sdlc-init-test.sh` ; `modele/templates/01-Claude-md-TEMPLATE.md`, `CLAUDE.md` (une ligne chacun) ; `modele/skills/sdlc-sync/SKILL.md` ; `docs/DIAGNOSTIC_CMDS.md`, `docs/pages/` (`hooks`, `modules`, `versions`) ; gouvernance (`07`, ROADMAP, version, CHANGELOG)
**Risque :** Moyen — `settings.json` de ce dépôt déclare le hook de chaque commande Bash, Edit et Write ; avec `onFailure: block`, un hook qui échoue refuse tout, y compris la correction
**Modèle exécutant :** claude-opus-5-5 (rédaction) — Claude Code remplace par le modèle de la session d'exécution à l'ouverture

---

## Contexte

Mesures du 14/12/2026 sur des clones à jour (SDLC `b7ae470`, `skills` `7039938`, Job search `105da47`, LettreInfo `cbba5b1`, Mangas `37846a8`, Profil `984a2d3`), depuis le projet Claude.ai. Trois remontées portent sur les hooks :

1. **Profil 14/12-1** (ROADMAP §Later, `b7ae470`) : un hook déclaré par un chemin relatif (`.claude/hooks/…`) est introuvable après un `cd` persistant dans un sous-dossier, et la commande passe. Reproduit à blanc : depuis `specs/`, `bash -c '.claude/hooks/pre-tool-bash.sh'` sort en `127` ; avec `"$CLAUDE_PROJECT_DIR"/…`, la même poussée forcée sort en `2`. Doc Claude Code hooks, lue le 14/12/2026 : *Handlers run in the current directory with Claude Code's environment* ; un hook qui ne démarre pas est une *non-blocking error* et l'action continue, sauf si la déclaration porte `"onFailure": "block"` (*Requires Claude Code v2.1.295 or later*). Déclarations relatives : `08` l. 281, 425, 429 ; `sdlc-init.sh` l. 431, 442, 451 ; `.claude/settings.json` de ce dépôt l. 17, 28, 37 ; `skills`, Job search et LettreInfo. Mangas et Profil déclarent déjà `"$CLAUDE_PROJECT_DIR"/…`.
2. **LettreInfo 11/12-1** (ROADMAP §Later, `00da1e7`) : `pre-compact.sh` lit `compaction_reason` et des compteurs de tokens (`08` l. 352-362, 378-406 ; hook de ce dépôt). La doc, section « PreCompact input », lue le 14/12/2026 : *PreCompact hooks receive `trigger` and `custom_instructions`*. Si la doc décrit bien l'entrée reçue, le checkpoint écrit `reason=unknown` et des `?` (aucun `CHECKPOINT` réel relevé dans ce dépôt pour le confirmer). Son fichier mémoire est aussi relatif (`MEMORY_FILE=".claude/sprint-memory.md"`) : après un `cd`, le checkpoint n'est pas écrit.
3. **LettreInfo 14/12-1** (file de LettreInfo, à reporter) : la section `[ACTIVER]` venv bloque toute phrase qui cite `pip install` (mise à jour du CHANGELOG refusée le 14/12/2026). Le motif accepte une espace, un guillemet ou un backtick avant `pip` (`08` l. 163). Même défaut dans les sections apt-first (l. 149, motif cherché partout) et npm (l. 175). Mesuré à blanc sur 26 cas : 21/26 avec les sections actuelles décommentées (5 mentions bloquées), comme le hook de LettreInfo.

Ces constats sont à re-mesurer en 4c (`M-PROC-58`) : commandes au §Handoff.

---

## Objectif

Les hooks livrés par `sdlc-init.sh` et ceux de ce dépôt sont déclarés depuis `"$CLAUDE_PROJECT_DIR"`, et la déclaration `PreToolUse` refuse la commande quand le hook échoue ; `pre-compact.sh` écrit `trigger=manual|auto` dans la mémoire de la racine ; les trois sections d'installation ne bloquent plus une simple mention. L'inventaire signale une déclaration relative, ce qui mesure le report dans les projets. `bash sdlc-validate.sh` et les deux suites passent en `v2.0+SDLC-46`.

---

## Comportement actuel → cible

| # | Actuel | Cible |
|---|---|---|
| a | Hooks déclarés `.claude/hooks/…` : après `cd specs`, script introuvable (`127`), commande exécutée | `"\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/…"` partout (`08`, `sdlc-init.sh`, ce dépôt) |
| b | Un hook `PreToolUse` qui ne démarre pas ou sort en 1 laisse passer | `"onFailure": "block"` sur `PreToolUse` (si Claude Code ≥ 2.1.295 sur le poste, §Handoff) ; jamais sur `PreCompact` |
| c | `pre-compact.sh` lit `compaction_reason` ; ligne `CHECKPOINT … reason=unknown — tokens ?/?` | Lit `trigger`, `compaction_reason` en repli ; ligne `CHECKPOINT — compaction trigger=manual — transcript : …` |
| d | Mémoire de sprint cherchée dans le répertoire courant | `${CLAUDE_PROJECT_DIR:-.}/.claude/sprint-memory.md` |
| e | Sections apt-first, venv, npm : `echo "pip install x"`, `git commit -m "… pip install …"`, `grep -n "pip install"` refusés | Motif en position de commande (`POS_CMD`) : ces trois formes passent ; `sudo -u root pip3 install x`, `cd a && pip install`, `python3 -m pip install`, `for …; do pip install …; done` restent bloqués |
| f | Inventaire, colonne Câblé : `oui` dès que `settings.json` cite `pre-tool-bash` | `**relatif**` si une déclaration ne part ni de `$CLAUDE_PROJECT_DIR` ni de `/` |

---

## Portée

**Inclus :**

1. **Lot 1 — gabarit, bootstrap, tests** : `08` (textes A1 à A8) ; `sdlc-init.sh` (texte B1) ; `tests/sdlc-init-test.sh` (textes D1 à D5) ; `sdlc-validate.sh` (texte E).
2. **Lot 2 — ce dépôt** : `.claude/hooks/pre-compact.sh` 1.0.0 → 1.1.0 (texte C1) ; `.claude/hooks/pre-tool-bash.sh` 2.3.0 → 2.3.1, commentaire seulement (C2) ; `.claude/settings.json` en dernier (B2).
3. **Lot 3 — inventaire** : `sdlc-inventaire.sh` (texte F).
4. **Lot 4 — documentation et gouvernance** : `01` l. 248 et `CLAUDE.md` l. 271 (G1) ; `docs/DIAGNOSTIC_CMDS.md` (G2) ; `modele/skills/sdlc-sync/SKILL.md` v2.7 → v2.8 (H) ; site (I1 à I3) ; `07-DECISIONS-SDLC.md` (J1 à J4) ; version `v2.0+SDLC-46` (K) ; `docs/ROADMAP.md` (L1 à L4, L5 si `onFailure` écarté) ; `CHANGELOG.md`.
5. **Au wrap-up** : section « Bilan de report » dans la spec (texte M), source des bilans renvoyés à Profil et à LettreInfo.
6. **Après le push (humain, hors dépôt)** : `CHECKPOINT` observé sur un vrai `/compact` ; refus par `onFailure` observé dans un dossier jetable (si appliqué) ; refus depuis un sous-dossier observé dans une session de ce dépôt.

**Exclu (explicitement) :**
- Report dans `skills`, Job search et LettreInfo (déclarations, `pre-compact.sh`, sections d'installation de LettreInfo) : une session par dépôt après ce sprint (décision humaine du 14/12/2026, P1 de la ROADMAP). Mangas et Profil n'y reçoivent que `onFailure`, s'il est retenu.
- Les autres remontées de LettreInfo (03/09-1, 09/10-1, 11/12-2 à 11/12-4) et de Job search (23/11, 18/11-5, 18/11-6) : SDLC-47. Les imports D-GOV-01 et élagage 2 : sprints suivants.
- La forme exec des hooks (`"args": []`) et le test du hook depuis un sous-dossier dans l'inventaire : écartés (Option retenue).
- L'ordre d'écriture du `CHECKPOINT` (LettreInfo écrit en fin de fichier) : le modèle garde l'entrée en tête (`M-HOOKS-08`, `M-PROC-22`) ; écart local de LettreInfo, consigné chez lui (`D-SYNC-04`).
- Les blocs `[UNIVERSEL]` du hook (poussée forcée, `rm`, `pkill`/`pgrep`, entrée illisible) : inchangés.

---

## Textes à intégrer

*Repris tels quels ; seule change `[date du sprint]` (date du commit). Tout autre écart se justifie au §Plan de développement. Les textes ont été appliqués à blanc sur un clone de `b7ae470` : voir §Dépendances.*

### Texte A1 — `08` l. 2

`<!-- Template SDLC v1.8 · Destination` devient `<!-- Template SDLC v1.9 · Destination`.

### Texte A2 — `08` l. 19 (table « Rôle de chaque hook »)

`seul code qui bloque (\`exit 1\` ne bloque pas)` devient :

~~~~markdown
seul code qui bloque (`exit 1` ne bloque pas, sauf `"onFailure": "block"` dans `settings.json` : §2)
~~~~

### Texte A3 — `08` §1, en-tête du script, l. 55

La ligne `#             (doc Claude Code hooks, vérifié 23/09/2026) → toujours exit 2 pour bloquer` devient :

~~~~bash
#             (doc Claude Code hooks, vérifié 23/09/2026) → toujours exit 2 pour bloquer ;
#             avec "onFailure": "block" (settings.json), tout code autre que 0 et 2 bloque (M-HOOKS-11)
~~~~

### Texte A4 — `08` §1 : de `# [ACTIVER si politique apt-first]` (l. 145) jusqu'au `# fi` de la section npm (l. 178), trois sections remplacées

~~~~bash
# [ACTIVER si politique apt-first] pip install --break-system-packages
# Décommenter si le projet interdit pip système au profit de apt/venv.
# POS_CMD : position de commande (début de ligne ; après ; & | ( { ; après sudo, env, xargs, do…
# ou VAR=…) : une phrase qui cite la commande (echo, message de commit) passe (LettreInfo 14/12-1).
# → Documenter dans DECISIONS.md §D-HOOK-01
#
# POS_CMD='(^|[;&|({])\s*(((sudo|env|command|exec|nohup|time|xargs|then|do|else)\b[^;&|()]*\s)|[A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*\s+)*([^[:space:];&|()]*/)?'
# if echo "$CMD" | grep -qE "${POS_CMD}pip[0-9.]*\s+install\b[^;&|]*--break-system-packages"; then
#   echo "BLOQUÉ : pip install --break-system-packages interdit dans ce projet." >&2
#   echo "Ordre d'installation : apt → snap → venv (documenter si venv nécessaire)." >&2
#   exit 2
# fi

# [ACTIVER si politique venv obligatoire] pip install hors du venv .venv/
# Décommenter si tout pip install doit passer par le venv du projet.
# $VIRTUAL_ENV n'est pas testé : c'est l'environnement du hook, pas celui de la commande (chaque
# appel Bash part d'un shell neuf) — il bloquait aussi le venv légitime (remontée skills 10/12-3).
# La commande elle-même doit passer par .venv/bin/ (pip, python ou activate). Limites connues :
# « .venv/bin/pip install a && pip install b » passe (exemption sur toute la commande) ;
# « bash -c 'pip install x' » passe (pip entre guillemets n'est pas en position de commande).
# → Documenter dans DECISIONS.md §D-HOOK-02
#
# POS_CMD='(^|[;&|({])\s*(((sudo|env|command|exec|nohup|time|xargs|then|do|else)\b[^;&|()]*\s)|[A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*\s+)*([^[:space:];&|()]*/)?'
# if echo "$CMD" | grep -qE "${POS_CMD}(pip[0-9.]*|python[0-9.]*\s+-m\s+pip)\s+install\b"; then
#   if ! echo "$CMD" | grep -qE '(^|[;&|(`[:space:]])(\./)?\.venv/bin/(pip[0-9.]*|python[0-9.]*|activate)\b'; then
#     echo "BLOQUÉ : pip install hors du venv .venv/." >&2
#     echo "Passer par .venv/bin/pip (ou source .venv/bin/activate && pip …)." >&2
#     exit 2
#   fi
# fi

# [ACTIVER si projet Python pur] npm/yarn — non utilisés
# Décommenter si le projet est Python uniquement et npm/yarn ne doivent jamais être appelés.
# → Documenter dans DECISIONS.md §D-HOOK-03
#
# POS_CMD='(^|[;&|({])\s*(((sudo|env|command|exec|nohup|time|xargs|then|do|else)\b[^;&|()]*\s)|[A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*\s+)*([^[:space:];&|()]*/)?'
# if echo "$CMD" | grep -qE "${POS_CMD}(npm|yarn)\s+(install|add|ci)\b"; then
#   echo "BLOQUÉ : npm/yarn ne sont pas utilisés dans ce projet Python." >&2
#   exit 2
# fi
~~~~

### Texte A5 — `08` §2 : le paragraphe d'introduction (l. 259-262, de « Copier tel quel » à « (voir §PostToolUse ci-dessous). ») devient

~~~~markdown
Copier tel quel — déclare le hook PreToolUse sur Bash, et une deuxième couche `permissions.deny` sur la
poussée forcée (M-HOOKS-10). Chaque hook est déclaré depuis la racine du projet, `"$CLAUDE_PROJECT_DIR"/…`
entre guillemets : Claude Code lance un hook dans le répertoire courant de la session ; déclaré par un
chemin relatif, il est introuvable après un `cd` dans un sous-dossier, et un hook qui ne démarre pas
laisse passer la commande (doc Claude Code hooks, lue le 14/12/2026 ; M-HOOKS-11). `"onFailure": "block"`
(Claude Code ≥ 2.1.295) fait d'un hook qui ne démarre pas, sort sur un autre code que 0 ou 2 ou dépasse son
délai un refus, comme `exit 2` ; avant cette version, retirer la clé. Jamais sur `PreCompact` : un échec y
bloquerait la compaction. Les règles `deny` sont appliquées par Claude Code quel que soit le résultat du
hook ; elles ne voient que la forme courante (`git push …`) : `git -C . push --force` ou `-uf` ne sont
arrêtés que par le hook. Ne pas modifier sauf ajout d'un PostToolUse (voir §PostToolUse ci-dessous).
~~~~

Dans le bloc JSON qui suit (l. 281), la déclaration devient :

~~~~json
            "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/pre-tool-bash.sh",
            "onFailure": "block"
~~~~

### Texte A6 — `08` §PreCompact

**A6a** — de `**Schéma JSON reçu sur stdin**` (l. 352) jusqu'à `deux plutôt que de supposer qu'omettre \`matcher\` couvre les deux cas.` (l. 362) :

~~~~markdown
**Schéma JSON reçu sur stdin** (`code.claude.com/docs/en/hooks`, section « PreCompact input », lue le
14/12/2026) : les champs communs, plus `trigger` et `custom_instructions`. Le schéma lu en SDLC-23
(`compaction_reason`, compteurs de tokens) n'y figure plus ; le script lit `trigger` et garde
`compaction_reason` en repli (`M-HOOKS-08`, remontée LettreInfo 11/12-1).
```json
{"session_id":"...","transcript_path":"...","cwd":"...","hook_event_name":"PreCompact",
 "trigger":"manual"|"auto","custom_instructions":null}
```
`matcher` filtre sur ce qui a déclenché la compaction (`manual`/`auto`) — pas de valeur par
défaut documentée pour un hook sans matcher : enregistrer explicitement les
deux plutôt que de supposer qu'omettre `matcher` couvre les deux cas.
~~~~

**A6b** — entre `<!-- hook:pre-compact:début -->` (l. 369) et `<!-- hook:pre-compact:fin -->` (l. 417), les deux marqueurs gardés :

~~~~
```bash
#!/bin/bash
# Hook pre-compact — adapter le nom de projet en commentaire si besoin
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
```
~~~~

**A6c** — l. 425 et 429 : `"command": ".claude/hooks/pre-compact.sh"` devient `"command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/pre-compact.sh"` (pas de `onFailure` ici).

### Texte A7 — `08` §Test d'un hook bloquant : le paragraphe `**Piège connu :**` (l. 516-519) devient

~~~~markdown
**Piège connu :** un `cd` exécuté sans sous-shell persiste pour les appels d'outil suivants de
la session. Déclaré depuis `"$CLAUDE_PROJECT_DIR"` (§2, M-HOOKS-11), le hook réel reste trouvé,
mais il tourne dans ce répertoire : un chemin relatif lu par le script lui-même se résout contre
le mauvais dossier et peut déclencher un faux blocage. Toujours utiliser
`( cd ... && ... )` pour les tests d'isolation, jamais `cd ...` suivi d'une commande séparée.
~~~~

### Texte A8 — `08` §Critères d'acceptation bootstrap hooks, l. 526

`- [ ] \`settings.json\` : hook PreToolUse Bash déclaré` devient :

~~~~markdown
- [ ] `settings.json` : hook PreToolUse Bash déclaré depuis la racine (`"$CLAUDE_PROJECT_DIR"/.claude/hooks/…`) ; `sdlc-inventaire.sh`, colonne Câblé : `oui`, pas `**relatif**` (M-HOOKS-11)
~~~~

### Texte B — déclarations dans les `settings.json`

**B1** — `sdlc-init.sh`, heredoc `SETTINGS` (l. 431, 442, 451) ; **B2** — `.claude/settings.json` de ce dépôt (l. 17, 28, 37) : chaque `"command": ".claude/hooks/<script>.sh"` devient `"command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/<script>.sh"` ; la déclaration de `pre-tool-bash.sh` reçoit en plus, après sa ligne `command` suivie d'une virgule, `"onFailure": "block"` (même forme qu'en A5). Le heredoc est entre apostrophes (`<< 'SETTINGS'`) : `$CLAUDE_PROJECT_DIR` y reste littéral.

### Texte C1 — `.claude/hooks/pre-compact.sh` de ce dépôt, 1.0.0 → 1.1.0

Le fichier devient le bloc A6b sans ses clôtures de code, dont les lignes 2 et 3 sont remplacées par :

~~~~bash
# Hook pre-compact — Projet toolkit SDLC
# Version : 1.1.0 | [date du sprint] | Sprint SDLC-46 — schéma trigger, chemin depuis la racine (M-HOOKS-08, M-HOOKS-11)
~~~~

Contrôle : `diff <(sed '2,3d' .claude/hooks/pre-compact.sh) <(sed -n '/hook:pre-compact:début/,/hook:pre-compact:fin/p' modele/templates/08-hooks-TEMPLATE.md | sed '1,2d;$d' | sed '$d' | sed '2d')` → vide.

### Texte C2 — `.claude/hooks/pre-tool-bash.sh` de ce dépôt, 2.3.0 → 2.3.1

L. 3 : `# Version : 2.3.0 | 2026-12-14 | Sprint SDLC-45 (entrée illisible, push, rm, pgrep — M-HOOKS-10)` devient `# Version : 2.3.1 | [date du sprint] | Sprint SDLC-46 (protocole : onFailure — M-HOOKS-11) · 2.3.0 : SDLC-45 (M-HOOKS-10)` ; la ligne `(doc Claude Code hooks, vérifié 23/09/2026) → toujours exit 2 pour bloquer` reçoit le même ajout qu'en A3. Aucune règle ne change.

### Texte D — `tests/sdlc-init-test.sh`

**D1** — après la ligne `entree_case "livré bloque un sous-chemin de dossier critique (src/module)" …` (l. 219) :

~~~~bash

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
         "for p in a b; do pip install \$p; done" "pip install --break-system-packages x" "cd web && yarn add x"; do
  rc=$(hook_rc "$ACT" "$c"); if [ "$rc" = "2" ]; then pass "installation bloque : $c"; else fail "installation bloque : $c (exit=$rc)"; fi
done
for c in ".venv/bin/pip install x" "source .venv/bin/activate && pip install x" "echo \"pip install x\"" \
         "git commit -m \"doc : pip install interdit hors venv\"" "grep -n \"pip install\" README.md" \
         "echo 'npm install est interdit'" "pip show x"; do
  rc=$(hook_rc "$ACT" "$c"); if [ "$rc" = "0" ]; then pass "installation laisse passer : $c"; else fail "installation laisse passer : $c (exit=$rc)"; fi
done
~~~~

**D2** — de `PC_RC=$(echo '{"hook_event_name":"PreCompact","compaction_reason"…` (l. 232) jusqu'à la ligne `if [ "$PC_RC" = "0" ]; then pass …` comprise (l. 234) :

~~~~bash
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
~~~~

**D3** — après la ligne `" "$REPO_ROOT/modele/templates/08-hooks-TEMPLATE.md" "$B/.claude/settings.json" "$REPO_ROOT/.claude/settings.json"` (l. 249, fin du contrôle `permissions.deny`) :

~~~~bash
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
~~~~

**D4** — avant `INV=$(bash "$REPO_ROOT/sdlc-inventaire.sh" "$TEST_ROOT" 2>/dev/null)` (l. 390) :

~~~~bash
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
~~~~

**D5** — après le contrôle `inventaire : projet bootstrappé → Remontées « 0 ouvertes · 0 entrées »` (l. 393) :

~~~~bash
check "inventaire : projet bootstrappé → câblé « oui »" bash -c 'grep -F "| \`ref\` | dépôt |" <<<"$1" | grep -qF "| 6/6 · témoins OK | oui | oui |"' _ "$INV"
check "inventaire : déclaration relative → câblé « **relatif** » (M-HOOKS-11)" bash -c 'grep -F "| \`rel\` | dépôt |" <<<"$1" | grep -qF "| oui | **relatif** |"' _ "$INV"
~~~~

### Texte E — `sdlc-validate.sh`, budget C11 (cliquet `M-PROC-49`)

G1 raccourcit le `CLAUDE.md` bootstrappé de 48 octets (16 549 mesurés à blanc). `BUDGET_OCTETS=16597` (l. 33) devient `BUDGET_OCTETS=16549` ; la phrase du commentaire `lot 2 de SDLC-34 (R-49 retiré, R-35 déplacé vers 04 §Handoff). Le nom du` (l. 28) devient :

~~~~bash
# lot 2 de SDLC-34 (R-49 retiré, R-35 déplacé vers 04 §Handoff), puis à 327/16549 en
# SDLC-46 (format CHECKPOINT sans compteurs de tokens, M-HOOKS-08). Le nom du
~~~~

Mesure exacte relevée par C11 à l'exécution (`bash sdlc-validate.sh | grep -A1 C11`) : si elle diffère de 16 549, prendre la valeur mesurée et le signaler au §Plan de développement.

### Texte F — `sdlc-inventaire.sh`

**F1** — la ligne 97, `grep -q 'pre-tool-bash' "$d/.claude/settings.json" 2>/dev/null && hw="oui" || hw="**non**"`, devient :

~~~~bash
    # Câblé : « relatif » si une déclaration du hook ne part ni de $CLAUDE_PROJECT_DIR ni de /
    # (après un cd dans un sous-dossier, le script est introuvable et la commande passe : M-HOOKS-11)
    hw=$(python3 -c '
import json, sys
h = json.load(open(sys.argv[1])).get("hooks", {}).get("PreToolUse", [])
c = [k.get("command", "") for e in h for k in e.get("hooks", []) if "pre-tool-bash" in k.get("command", "")]
print("**non**" if not c else "oui" if all("CLAUDE_PROJECT_DIR" in x or x.lstrip("\"").startswith("/") for x in c) else "**relatif**")
' "$d/.claude/settings.json" 2>/dev/null) || hw="**non**"
~~~~

**F2** — l. 150, dans la légende : `Un hook non exécutable ou non câblé dans \`.claude/settings.json\` ne bloque rien.` devient :

~~~~markdown
Un hook non exécutable ou non câblé dans `.claude/settings.json` ne bloque rien ; câblé **relatif** : déclaré par un chemin relatif, il ne démarre plus après un `cd` dans un sous-dossier et laisse passer la commande (`M-HOOKS-11`).
~~~~

### Texte G — format du `CHECKPOINT`

**G1** — `modele/templates/01-Claude-md-TEMPLATE.md` l. 248 et `CLAUDE.md` de ce dépôt l. 271 : la ligne

`[HH:MM] CHECKPOINT — compaction reason=[manual/auto] — tokens [used]/[limit] (≈[freed] libérés) — transcript : \`<transcript_path>\``

devient :

~~~~markdown
[HH:MM] CHECKPOINT — compaction trigger=[manual/auto] — transcript : `<transcript_path>`
~~~~

**G2** — `docs/DIAGNOSTIC_CMDS.md`, après la ligne `` `context_limit_tokens`, `estimated_tokens_freed`. `` (l. 151) :

~~~~markdown
→ 14/12/2026 (SDLC-46) : la même section, lue le 11/12 (LettreInfo) puis le 14/12, donne `trigger` et
`custom_instructions`, sans compteurs de tokens. Le script lit `trigger`, `compaction_reason` en repli ;
la preuve reste le `CHECKPOINT` écrit par un vrai `/compact` (`M-HOOKS-08`).
~~~~

### Texte H — `modele/skills/sdlc-sync/SKILL.md` v2.7 → v2.8

L. 6 : `Template SDLC v2.7` devient `Template SDLC v2.8`. Dans §Mécanismes du bootstrap à aligner, la ligne qui finit par `` `permissions.deny` de `08` §2 dans `.claude/settings.json` · `` est suivie de :

~~~~markdown
hooks déclarés depuis `"$CLAUDE_PROJECT_DIR"` (même ligne, colonne Câblé : `oui`, pas `**relatif**` — `M-HOOKS-11`) ·
~~~~

et `` `pre-compact.sh` et ses entrées `PreCompact` `` devient `` `pre-compact.sh` (lit `trigger`, `M-HOOKS-08`) et ses entrées `PreCompact` ``.

### Texte I — site

**I1** — `docs/pages/hooks.md`, bloc `CHECKPOINT` de §PreCompact (l. 32-36) :

~~~~
[HH:MM] CHECKPOINT — compaction trigger=[manual/auto]
        transcript : <transcript_path>
~~~~

**I2** — `docs/pages/hooks.md` l. 24, après `` `sdlc-inventaire.sh` mesure chaque hook d'un dossier de projets : contournements bloqués sur 6, et témoins. `` :

~~~~markdown
 Le hook est déclaré depuis la racine du projet (`"$CLAUDE_PROJECT_DIR"/.claude/hooks/…`) : déclaré par un chemin relatif, il devenait introuvable après un `cd` dans un sous-dossier, et la commande passait ; la colonne Câblé de l'inventaire signale une déclaration **relatif** (`M-HOOKS-11`).
~~~~

**I3** — `docs/pages/modules.md` l. 40 : `hook (contournements bloqués · témoins), état git` devient `hook (contournements bloqués · témoins, déclaration relative signalée), état git`.

### Texte J — `07-DECISIONS-SDLC.md`

**J1** — en fin de fichier, après `M-PROC-64` :

~~~~markdown

---

## M-HOOKS-11 · Hooks déclarés depuis la racine du projet ; `onFailure: block` sur `PreToolUse` · v2.0+SDLC-46 · [date du sprint]

**Contexte :** remontée de Profil 14/12-1 (sprint hook, `f395929`) : déclaré par un chemin relatif
(`.claude/hooks/…`), un hook est introuvable après un `cd` persistant dans un sous-dossier (`exit 127`
reproduit depuis `specs/`) et la commande passe. Doc Claude Code hooks, lue le 14/12/2026 : un hook tourne
dans le répertoire courant de la session ; un hook qui ne démarre pas est une erreur non bloquante, l'action
continue, sauf si sa déclaration porte `"onFailure": "block"` (Claude Code ≥ 2.1.295). Le modèle (`08` §2 et
§PreCompact, `sdlc-init.sh`) et quatre dépôts (SDLC, `skills`, Job search, LettreInfo) déclaraient leurs hooks
ainsi ; Mangas et Profil utilisaient déjà `"$CLAUDE_PROJECT_DIR"`.

**Retenu :**
1. Chaque déclaration de hook part de la racine : `"\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/<script>.sh"`
   (forme shell, variable entre guillemets) — `08` §2 et §PreCompact, `sdlc-init.sh`, ce dépôt. Forme
   vérifiée en session dans Profil (refus depuis `specs/`).
2. Un fichier lu ou écrit par un hook part aussi de la racine : `pre-compact.sh` écrit dans
   `${CLAUDE_PROJECT_DIR:-.}/.claude/sprint-memory.md`.
3. `"onFailure": "block"` sur la déclaration `PreToolUse` : un hook qui ne démarre pas, sort sur un autre
   code que 0 ou 2 ou dépasse son délai refuse la commande, comme `exit 2`. Jamais sur `PreCompact`, où un
   échec bloquerait la compaction.
4. `sdlc-inventaire.sh`, colonne Câblé : `**relatif**` quand une déclaration de `pre-tool-bash` ne part ni de
   `$CLAUDE_PROJECT_DIR` ni de `/` : le report dans chaque projet se mesure comme le hook.

**Écarté :**
- **Chemin absolu du poste** — écarté : le dépôt vit aussi en worktree et sur d'autres postes.
- **Forme exec (`"args": []`)**, recommandée par la doc pour un chemin à variable — écartée pour l'instant :
  version de Claude Code requise non relevée ; la forme shell entre guillemets est celle vérifiée en session.
- **Lancer le hook depuis un sous-dossier dans l'inventaire** — écarté : l'inventaire appelle le script
  lui-même ; seul le texte de la déclaration dit où Claude Code le cherchera.

**Raison :** un garde-fou qu'un `cd` désactive en silence ne garde que les sessions restées à la racine.

**Limites connues :** `CLAUDE_PROJECT_DIR` est le dossier où la session a démarré (le worktree avec
`--worktree`) : une session ouverte dans la copie principale qui fait `cd` dans un worktree est gardée par le
hook de la copie principale, pas par celui du worktree. Avant Claude Code 2.1.295, la clé `onFailure` est à
retirer [HYPOTHÈSE : effet d'une clé inconnue non vérifié].

**Impact fichiers :** `08` v1.9 (§1 en-tête du script, §2, §PreCompact, §Test, §Critères, table des rôles) ·
`sdlc-init.sh` · `.claude/settings.json` · `.claude/hooks/pre-tool-bash.sh` 2.3.1 (commentaire) ·
`.claude/hooks/pre-compact.sh` 1.1.0 · `sdlc-inventaire.sh` · `tests/sdlc-init-test.sh` ·
`modele/skills/sdlc-sync/SKILL.md` v2.8 · `docs/pages/hooks.md`, `modules.md`.

**Déclencheur de réouverture :** une session où un hook ne démarre pas sans refus ; un refus par `onFailure`
sur une commande légitime ; un changement de la doc Claude Code sur le répertoire des hooks.
~~~~

**J2** — fin de la section `M-HOOKS-08`, après le paragraphe « → Mise à jour 19/11/2026 : `pre-compact.sh` est désormais installé par `sdlc-init.sh` … », séparé par une ligne vide :

~~~~markdown
→ Mise à jour [date du sprint] (Sprint SDLC-46, remontée LettreInfo 11/12-1) : la section « PreCompact input »
de la doc, lue le 11/12 (LettreInfo) puis le 14/12/2026, donne `trigger` et `custom_instructions`, sans
`compaction_reason` ni compteurs de tokens. `pre-compact.sh` lit `trigger`, garde `compaction_reason` en repli,
et la ligne `CHECKPOINT` devient `compaction trigger=[manual/auto] — transcript : …` (`01` §Mémoire de sprint,
`CLAUDE.md` de ce dépôt). La preuve d'exploitation est le `CHECKPOINT` écrit par un vrai `/compact`. Le fichier
mémoire est lu depuis la racine (`M-HOOKS-11`).
~~~~

**J3** — fin de la section `M-HOOKS-10`, après son paragraphe « **Déclencheur de réouverture :** … », séparé par une ligne vide :

~~~~markdown
→ Mise à jour [date du sprint] (Sprint SDLC-46, remontée LettreInfo 14/12-1) : faux positif constaté (déclencheur
ci-dessus) : la section `[ACTIVER]` venv bloquait toute phrase citant `pip install` (mise à jour du CHANGELOG
refusée). Les trois sections d'installation (apt-first, venv, npm) ne cherchent plus leur motif qu'en position
de commande (`POS_CMD` : début de ligne ; après `;` `&` `|` `(` `{` ; après `sudo`, `env`, `xargs`, `do`… ou
une affectation `VAR=…`). Une citation dans `echo`, un message de commit ou un `grep` passe ; `bash -c 'pip
install x'` passe aussi (limite écrite). Cas de test : sections décommentées sur une copie du hook livré.
~~~~

**J4** — tableau de compatibilité, après la ligne `| M-PROC-64 | … |` :

~~~~markdown
| M-HOOKS-11 | Hooks déclarés depuis `"$CLAUDE_PROJECT_DIR"` ; `onFailure: block` sur `PreToolUse` ; Câblé `**relatif**` dans l'inventaire | ✓ | — |
~~~~

### Texte K — version `v2.0+SDLC-46`

Ligne `**Version courante : v2.0+SDLC-46** · Licence MIT` du README ; `docs/meta.json` (`"version"`) ; marqueur `<!-- SDLC version : v2.0+SDLC-46 · aligné le [date du sprint] -->` de `docs/MODE-OPERATOIRE.html` et `docs/SPEC.html` ; `docs/pages/versions.md`, après la ligne `| **+SDLC-45** |` :

~~~~markdown
| **+SDLC-46** | Hooks déclarés depuis la racine du projet : un `cd` dans un sous-dossier ne les désactive plus, et un hook qui ne démarre pas refuse la commande ; checkpoint de compaction au schéma de la doc ; les sections d'installation ne bloquent plus une simple mention ; l'inventaire signale une déclaration relative |
~~~~

### Texte L — `docs/ROADMAP.md`

**L1** — §Next, la ligne `| P1 — Hook durci : …` devient :

~~~~markdown
| P1 — Hook durci : modèle fait en SDLC-45 (`M-HOOKS-10`, `M-PROC-64`), reporté dans les cinq projets le 14/12/2026 (`skills` `7039938`, Job search `0fb1591`, LettreInfo `cbba5b1`, Mangas `37846a8`, Profil `984a2d3` : `6/6 · témoins OK` partout) ; reste le chemin du hook (SDLC-46, `M-HOOKS-11`) dans `skills`, Job search et LettreInfo, une session par dépôt ; à chaque report, règle GitHub `protection-main` sur `main` (active sur SDLC et `skills` ; dépôts privés : si le forfait GitHub le permet) · reprise : `claude/REPRISE-phase-1-hook.md` | Fix | XS par projet | tout nouveau bootstrap | — | SDLC-46 clos · observé par : `sdlc-inventaire.sh` (`6/6 · témoins OK` et Câblé `oui` sur chaque ligne équipée) |
~~~~

**L2** — §Next, la ligne `| P1b — Boucler les remontées : …` devient :

~~~~markdown
| P1b — Boucler les remontées (décision humaine du 14/12/2026, toutes traitées à la suite) : SDLC-46 (hook : Profil 14/12-1, LettreInfo 11/12-1 et 14/12-1) → SDLC-47 (LettreInfo 03/09-1, 09/10-1, 11/12-2 à 11/12-4 ; Job search 23/11, 18/11-5, 18/11-6) → Import D-GOV-01 puis Import élagage 2 (§Later) ; chaque bilan est rendu au projet, qui solde sa file (Job search : bilan de SDLC-34 compris, jamais appliqué ; L6 gardée par l'humain le 14/12/2026) ; `skills` soldé le 14/12/2026 | Doc | S | — | — | Inventaire, colonne Remontées · observé par : `sdlc-inventaire.sh` |
~~~~

**L3** — §Later, la ligne `| Remontées de LettreInfo (6, reçues le 14/12/2026, …` : son début `| Remontées de LettreInfo (6, reçues le 14/12/2026, revérifiées sur v2.0+SDLC-45, aucune corrigée) : ` devient `| Remontées de LettreInfo (reçues le 14/12/2026 ; 11/12-1 et 14/12-1 traitées en SDLC-46) : ` ; le segment `` **11/12-1** `pre-compact.sh` lit … `M-HOOKS-08`) · `` est retiré ; le déclencheur `` Prochain sprint touchant `01`, `08` ou `sdlc-delta.sh` · observé par : `sdlc-inventaire.sh` (colonne Remontées) `` devient `` SDLC-47 (P1b) · observé par : `sdlc-inventaire.sh` (colonne Remontées) ``.

**L4** — §Later, la ligne `| Remontée de Profil (14/12/2026, sprint hook, \`f395929\`) : **14/12-1** …` est retirée (traitée ; bilan en texte M).

**L5** — *seulement si `onFailure` est écarté (version de Claude Code < 2.1.295)*, §Later, avant la ligne `| Dépôts hors modèle …` :

~~~~markdown
| Fix — `"onFailure": "block"` sur la déclaration `PreToolUse` (`M-HOOKS-11`, point 3) : un hook qui ne démarre pas ou sort en 1 refuserait la commande ; écarté en SDLC-46, Claude Code du poste antérieur à 2.1.295 | Fix | XS | — | — | `claude --version` ≥ 2.1.295 · observé par : PDR SDLC-46 | — |
~~~~

### Texte M — spec, au wrap-up : section « ## Bilan de report — remontées Profil et LettreInfo », avant §Corrections ajustées vs spec

~~~~markdown
## Bilan de report — remontées Profil et LettreInfo (à renvoyer à `laurentGELY/Profil` et `laurentGELY/LettreInfo`, `doc/REMONTEE_SDLC.md`)

*Format `M-PROC-61` ; versions = templates au wrap-up de SDLC-46.*

- Profil 14/12-1 (chemin relatif du hook) : adoptée (`M-HOOKS-11`, `08` v1.9 §2 et §PreCompact, `sdlc-init.sh`, `sdlc-inventaire.sh` colonne Câblé) ; piste `"onFailure": "block"` : adoptée sur `PreToolUse` [ou : en attente — version de Claude Code, ROADMAP §Later] · report dans Profil : `onFailure` seulement (déclaration déjà conforme)
- LettreInfo 11/12-1 (schéma `PreCompact`) : adaptée (mise à jour de `M-HOOKS-08`, `08` v1.9 §PreCompact, `01` §Mémoire de sprint) : `trigger` lu, `compaction_reason` en repli, entrée gardée en tête (`M-PROC-22`), fichier mémoire lu depuis la racine · report dans LettreInfo : aucun pour le schéma (déjà conforme) ; déclarations des hooks depuis `"$CLAUDE_PROJECT_DIR"` (`M-HOOKS-11`)
- LettreInfo 14/12-1 (motif venv trop large) : adoptée, étendue aux sections apt-first et npm (mise à jour de `M-HOOKS-10`, `08` v1.9 §1, `POS_CMD`) · report dans LettreInfo : ses trois sections d'installation actives
~~~~

---

## Option retenue — alternatives écartées

- **Retenu — `"$CLAUDE_PROJECT_DIR"/…` entre guillemets, forme shell :** forme vérifiée en session dans Profil (refus depuis `specs/`) et en service dans Mangas ; la doc la décrit (*In shell form, wrap each placeholder in double quotes*).
- **Retenu — `onFailure: block` sur `PreToolUse`, conditionnel :** c'est le filet du même défaut (un hook qui ne démarre pas) pour les autres causes (script supprimé, non exécutable, `bash` absent, sortie en 1). Appliqué seulement si `claude --version` ≥ 2.1.295 sur le poste ; jamais sur `PreCompact`.
- **Retenu — `POS_CMD` répété dans chaque section d'installation :** une section se copie seule ; une variable commune dans un bloc `[UNIVERSEL]` serait inutile pour la plupart des projets, et une section copiée sans elle perdrait son motif.
- **Retenu — `trigger` lu, `compaction_reason` en repli :** deux lectures de la doc se contredisent dans l'historique (SDLC-23 en juin, LettreInfo et ce PDR en décembre) ; le repli couvre les deux, et la preuve d'exploitation est un vrai `/compact` (`M-PROC-60`).
- **Écarté — chemin absolu du poste :** le dépôt vit aussi en worktree et sur d'autres postes.
- **Écarté — forme exec (`"args": []`)**, que la doc recommande pour un chemin à variable : version de Claude Code requise non relevée ; à reprendre si la forme shell pose problème.
- **Écarté — lancer le hook depuis un sous-dossier dans l'inventaire :** l'inventaire appelle le script lui-même ; seul le texte de la déclaration dit où Claude Code le cherchera.
- **Écarté — garder le motif venv tel quel** (deuxième option de la remontée 14/12-1) : faux positif récurrent sur toute documentation qui cite la commande, déclencheur de réouverture de `M-HOOKS-10` atteint.
- **Écarté — écrire le `CHECKPOINT` en fin de fichier** (choix de LettreInfo) : hors remontée ; le modèle garde l'entrée en tête (`M-PROC-22`).

---

## Contraintes techniques / produit

- Modifications ciblées par `Edit` après lecture, jamais de réécriture complète (`CLAUDE.md` §Modifications spot). Exception : `.claude/hooks/pre-compact.sh` (C1) est remplacé en entier par le bloc A6b, contrôle `diff` à l'appui.
- Fichiers qui contiennent des motifs bloqués (tests, gabarit) : `Edit`/`Write`, jamais un heredoc Bash ; message de commit par `git commit -F <fichier>`.
- Écrire sous `.claude/` : Claude Code demande l'autorisation à chaque fichier.
- `settings.json` de ce dépôt modifié en dernier, après les trois suites vertes (risque `M-HOOKS-04`).
- `[HYPOTHÈSE]` Claude Code relit-il `settings.json` en cours de session ? Non vérifié (doc non relue sur ce point) ; la cible est la session suivante. Vérification : critère humain après push.

---

## Dépendances

- Aucune dépendance logicielle nouvelle (`python3`, `bash`, `grep -E`).
- **Exécution à blanc (14/12/2026, clone de `b7ae470`, textes A à L appliqués avec `onFailure`) :** `bash sdlc-validate.sh` → `12/12` ; `bash tests/sdlc-validate-test.sh` → `48/48` ; `bash tests/sdlc-init-test.sh` → `188/188 cas OK` (165 avant, 23 cas ajoutés). La nouvelle suite sur le code de `b7ae470` : `179/188`, les 9 rouges étant des cas ajoutés : sections décommentées sans `POS_CMD` (1), mentions de `pip install` et `npm install` (4), checkpoint depuis un sous-dossier (1), repli `compaction_reason` (1), déclarations relatives (1), inventaire `**relatif**` (1).
- Inventaire à blanc sur les six clones, ce dépôt modifié : SDLC `oui` ; `skills`, Job search, LettreInfo `**relatif**` ; Mangas, Profil `oui`.
- 26 cas d'installation (sections décommentées) : `26/26` avec `POS_CMD`, `21/26` avec les sections de `b7ae470` et avec le hook de LettreInfo (`cbba5b1`).
- Non vérifié à blanc : l'ordre des lots dans une session (écriture de `.claude/settings.json` refusée hors Claude Code) ; attendu, déduit du test : après les lots 1 et 3, seul le contrôle « hooks déclarés … (08, livré, vivant) » reste rouge, jusqu'à B2.

---

## Critères d'acceptation

- [x] Tests niveau A : `bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh && bash tests/sdlc-init-test.sh` → `12/12`, `48/48`, aucun `[FAIL]` (`192/192` : 188 du PDR + 4 cas de E1)
- [x] Déclarations : `grep -rn '"command": ".claude/hooks' modele sdlc-init.sh .claude/settings.json` → vide ; `grep -c 'CLAUDE_PROJECT_DIR\\"/.claude/hooks' modele/templates/08-hooks-TEMPLATE.md sdlc-init.sh .claude/settings.json` → `3` dans chaque fichier
- [x] `onFailure` : `grep -c '^ *"onFailure": "block"$' modele/templates/08-hooks-TEMPLATE.md sdlc-init.sh .claude/settings.json` → `1` dans chaque fichier (la déclaration JSON ; les mentions en prose ne comptent pas) ; sinon `0` partout et ligne L5 présente (`grep -c 'onFailure' docs/ROADMAP.md` → `1`)
- [x] Depuis un sous-dossier, avec la commande déclarée dans `settings.json` : `( cd specs && C=$(python3 -c "import json;print(json.load(open('../.claude/settings.json'))['hooks']['PreToolUse'][0]['hooks'][0]['command'])") && printf 'pas du json' | CLAUDE_PROJECT_DIR="$(dirname "$PWD")" bash -c "$C" >/dev/null 2>&1; echo $? )` → `2` (hook trouvé, entrée illisible refusée) ; `127` à `b7ae470` (mesuré à blanc)
- [x] Ce dépôt dans l'inventaire, depuis sa racine : `bash sdlc-inventaire.sh "$(dirname "$PWD")" | grep -F "| \`$(basename "$PWD")\` | dépôt |" | grep -cF '| 6/6 · témoins OK | oui | oui |'` → `1`
- [x] Ancien format : `grep -rn 'compaction reason=\|tokens \[used\]\|compaction_reason.*context_used' modele CLAUDE.md docs/pages .claude/hooks` → vide
- [x] `grep -c '^## M-HOOKS-11 ' 07-DECISIONS-SDLC.md` → `1` ; `grep -c '^| M-HOOKS-11 |' 07-DECISIONS-SDLC.md` → `1` ; `grep -c 'Mise à jour .* (Sprint SDLC-46' 07-DECISIONS-SDLC.md` → `2`
- [x] ROADMAP : `grep -c 'Remontée de Profil (14/12/2026' docs/ROADMAP.md` → `0` ; `grep -c '\*\*11/12-1\*\*' docs/ROADMAP.md` → `0`
- [x] Bootstrap jetable : le `CLAUDE.md` produit porte `SDLC version : v2.0+SDLC-46` (vérifié par `tests/sdlc-init-test.sh`)
- [x] Spec : section « Bilan de report — remontées Profil et LettreInfo » présente (texte M)
- [x] CHANGELOG mis à jour
- [x] Après push (humain, noté au bilan du wrap-up, `M-PROC-60`) — deux observations faites avant le push, le 14/12/2026 : refus depuis `specs/` dans la session du sprint (`pgrep -f foo` passé avant B2, refusé juste après) ; `onFailure` dans un projet jetable avec `claude -p` 2.1.347 (hook absent : refusé avec la clé, exécuté sans). Reste à l'humain : `CHECKPOINT` sur un vrai `/compact` et refus dans une session neuve (`.claude/reprise.md`) :
  - session neuve dans ce dépôt, `cd specs`, puis demander de lancer `pgrep -f foo` → refus `BLOQUÉ : pgrep -f avec un motif non ancré` (avant SDLC-46, la commande passait) ;
  - `.claude/sprint-memory.md` présent, `/compact` → ligne `CHECKPOINT — compaction trigger=manual — transcript : …` en tête des entrées ;
  - si `onFailure` est retenu : `D=$(mktemp -d) && mkdir -p "$D/.claude" && printf '%s\n' '{"hooks":{"PreToolUse":[{"matcher":"Bash","hooks":[{"type":"command","command":"\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/absent.sh","onFailure":"block"}]}]}}' > "$D/.claude/settings.json" && cd "$D" && claude`, demander `ls` → refusé ; même essai sans `"onFailure":"block"` → `ls` s'exécute ; puis supprimer le dossier jetable.

---

## Pas de placeholders

`sed '/^## Textes à intégrer/,/^## Option retenue/d' specs/Sprints/sprint-SDLC-46-hook-racine.md | grep -En "TBD|à implémenter plus tard|gestion d'erreur appropriée|cas limites appropriés|similaire à la tâche"` → seule la ligne de ce paragraphe correspond. `[date du sprint]` est remplacé partout à l'exécution : `grep -rn '\[date du sprint\]' --exclude-dir=specs .` → vide avant le commit.

---

## Risques

- **Session verrouillée par `onFailure`** : moyen · si le hook de ce dépôt échoue (bug, `python3` absent, sortie en 1), toute commande Bash, Edit et Write est refusée, y compris la correction (`matcher` `Bash|Edit|Write`) ; parade : B2 en dernier, après les trois suites ; copie `cp .claude/settings.json /tmp/settings.avant-SDLC-46.json` avant ; recours de l'humain, hors session : recopier la sauvegarde, ou `git checkout .claude/settings.json`.
- **`onFailure` refuse une commande légitime** : faible · le hook ne sort qu'en 0 ou 2 sur les 188 cas des suites ; une sortie en 1 imprévue serait un bug à corriger ; parade : déclencheur de réouverture de `M-HOOKS-11`.
- **Clé `onFailure` sur un Claude Code plus ancien** : faible ici (version relevée en 4c) ; pour un autre utilisateur du gabarit, `08` §2 dit de retirer la clé ; effet d'une clé inconnue non vérifié.
- **`POS_CMD` laisse passer une forme d'installation** : faible · `bash -c 'pip install x'` et tout appel entre guillemets passent (limite écrite) ; parade : cas de test, déclencheur de `M-HOOKS-10`.
- **Schéma `PreCompact` encore différent en réalité** : faible · repli sur `compaction_reason`, puis `unknown` ; parade : critère humain `/compact`.

---
<!-- FIN PRD — La section Handoff est complétée par Claude Code en début de session -->

## Handoff Claude Code

> Ce PDR ne remplace pas `CLAUDE.md §Démarrage` — les 4 étapes (4a créer le
> fichier spec · 4b initialiser la mémoire sprint · 4c charger les fichiers ·
> 4d écrire le §Plan de développement) restent dues même si ce Handoff n'en
> détaille qu'une partie ci-dessous.

**Fichiers — chargement immédiat :**
- `CLAUDE.md`, `STANDARDS.md`, `docs/ROADMAP.md` (§Next, lignes P1 et P1b ; §Later, lignes LettreInfo et Profil)
- `modele/templates/08-hooks-TEMPLATE.md` : l. 1-60, l. 140-180, §2, §PreCompact, §Test d'un hook bloquant, §Critères d'acceptation bootstrap hooks
- `.claude/settings.json`, `.claude/hooks/pre-compact.sh`, `.claude/hooks/pre-tool-bash.sh` l. 1-15
- `07-DECISIONS-SDLC.md` : `M-HOOKS-08`, `M-HOOKS-10`, `M-PROC-64` et le tableau de compatibilité seulement

**Fichiers — chargement différé :**
- `sdlc-init.sh` l. 405-460 ; `sdlc-inventaire.sh` l. 90-100 et 145-152 ; `sdlc-validate.sh` l. 22-35
- `tests/sdlc-init-test.sh` : l. 185-250 et 385-395 (grep des ancres de D1 à D5 d'abord)
- `modele/templates/01-Claude-md-TEMPLATE.md` l. 236-262 ; `modele/skills/sdlc-sync/SKILL.md` l. 1-10 et 58-70 ; `docs/DIAGNOSTIC_CMDS.md` l. 140-160 ; `docs/pages/{hooks,modules,versions}.md` : passages remplacés
- Sources des remontées, lecture seule : `../LettreInfo/.claude/hooks/pre-compact.sh`, `../LettreInfo/doc/REMONTEE_SDLC.md` (11/12-1, 14/12-1), `../Profil/.claude/settings.json` [HYPOTHÈSE : dépôts voisins dans `~/Downloads/Sandbox/`, déjà à jour ; sinon lire les dépôts GitHub]

**Données à collecter avant de coder :**
- `git rev-parse --short HEAD` → `b7ae470` ou plus récent ; `git log --oneline b7ae470..HEAD` : tout commit qui touche la surface est signalé avant l'analyse
- `claude --version` → la version décide de `onFailure` : ≥ 2.1.295 → appliquer ; sinon ne pas appliquer A2, A3, la phrase `onFailure` et la ligne JSON de A5, la ligne `onFailure` de B, C2, le point 3 de J1 (le test `onFailure` de D3 reste : il accepte une clé absente), et ajouter L5. Commande absente ou version illisible → demander à l'humain.
- `grep -n '"command": ".claude/hooks' modele/templates/08-hooks-TEMPLATE.md sdlc-init.sh .claude/settings.json` → 9 lignes : `08` l. 281, 425, 429 ; `sdlc-init.sh` l. 431, 442, 451 ; `settings.json` l. 17, 28, 37
- `grep -n 'ACTIVER si politique apt-first\|ACTIVER si politique venv\|ACTIVER si projet Python pur\|hook:pre-compact\|^\*\*Piège connu' modele/templates/08-hooks-TEMPLATE.md` → 145, 155, 171, 369, 417, 516
- `grep -n 'CHECKPOINT — compaction reason' modele/templates/01-Claude-md-TEMPLATE.md CLAUDE.md` → `248`, `271`
- `bash sdlc-validate.sh | grep -A1 C11` → `327 lignes / 327 · 16597 octets … / 16597` ; `bash tests/sdlc-validate-test.sh | tail -3` → `48/48` ; `bash tests/sdlc-init-test.sh | tail -3` → `165/165`
- `grep -oE '^## M-HOOKS-[0-9]+' 07-DECISIONS-SDLC.md | sort -t- -k3n | tail -1` → `M-HOOKS-10` ; `ls specs/Sprints | grep -oE 'SDLC-[0-9]+' | sort -t- -k2n | tail -1` → `SDLC-45`
- Doc Claude Code citée : relire https://code.claude.com/docs/en/hooks (« Handlers run in the current directory », `onFailure`, « PreCompact input ») ; tout écart avec le §Contexte → HALT-ARCH, signaler avant de coder

**Instructions spécifiques :**
- Ordre : D (tests d'abord : 9 cas rouges attendus, ceux listés au §Dépendances) → A, B1, E → F → suites (seul le contrôle des déclarations reste rouge, attendu) → G, H, I, J, K, L → C1, C2 → B2 en dernier → les trois suites → critères.
- Avant B2 : `cp .claude/settings.json /tmp/settings.avant-SDLC-46.json`. Tout de suite après : `printf '{"tool_name":"Bash","tool_input":{"command":"ls"}}' | bash .claude/hooks/pre-tool-bash.sh; echo $?` → `0`. Si une commande anodine est refusée : ne pas insister (HALT-3X) ; recours de l'humain hors session (§Risques).
- Aucun motif bloqué en clair dans une commande de la session ; fichiers de tests et gabarit par `Edit`.
- Commit : `git commit -F <fichier>` ; le message décrit le changement sans motif en clair.
- *Sous-agent* (`M-PROC-33`) : modèle choisi selon la nature de la tâche — mécanique → modèle réduit ; jugement → modèle standard ; jamais un modèle plus capable que celui de la session courante sans aval explicite.

**Grep de vérification préalable :**
```bash
git status --short && git rev-parse --short HEAD
claude --version
grep -n '"command": ".claude/hooks' modele/templates/08-hooks-TEMPLATE.md sdlc-init.sh .claude/settings.json
grep -n 'ACTIVER si politique apt-first\|hook:pre-compact' modele/templates/08-hooks-TEMPLATE.md
bash sdlc-validate.sh | tail -3; bash tests/sdlc-validate-test.sh | tail -3; bash tests/sdlc-init-test.sh | tail -3
```

**Init mémoire sprint :**
```bash
echo "# Sprint SDLC-46 — hook-racine · $(date +%Y-%m-%d)" > .claude/sprint-memory.md
echo "# Spec : specs/Sprints/sprint-SDLC-46-hook-racine.md" >> .claude/sprint-memory.md
```
*(Exécuter en étape 4b du démarrage, après création du fichier spec.)*

---

## Plan de développement
*(Claude Code, étape 4d, avant tout code ; écarts entre le PDR et le code réel notés ici)*

**Mesures du 14/12/2026 (étape 4c) :** `main` @ `b7ae470`, aucun commit depuis ; toutes les ancres et valeurs du §Handoff confirmées (9 déclarations relatives, C11 `327 · 16597`, suites `12/12`, `48/48`, `165/165`) ; Claude Code `2.1.347` ≥ 2.1.295 → `onFailure` appliqué, L5 non utilisé.

**Écarts entre le PDR et le réel :**
- **E1 — `POS_CMD` (texte A4) ouvre un trou.** Passent avec le motif du PDR et sont bloqués par les sections actuelles : `timeout 120 pip install x`, `if pip install x; then …`, `! pip install x`. `timeout 120` est le préfixe de HALT-TIMEOUT. Correctif proposé, dans les trois sections : `((sudo|env|command|exec|nohup|time|xargs|then|do|else)\b[^;&|()]*\s)` devient `(((sudo|env|command|exec|nohup|time|timeout|xargs|if|while|until|then|do|else)\b|!)[^;&|()]*\s)`. Mesuré hors dépôt : 26/26, contre 20/26 avec le motif du PDR. D1 reçoit 4 cas (`timeout 120 pip install x`, `if pip install x; then …`, `! pip install x` bloqués ; `timeout 120 .venv/bin/pip install x` passe) : cible `192/192` au lieu de `188/188`.
- **E2 — limites de `POS_CMD` à écrire en A4 et J3.** Restent bloquées : une citation précédée de `;` `&` `|` `(` dans le texte, et une ligne de heredoc qui commence par `pip install`. Passent : `` `pip install x` `` entre backticks et `uv pip install x` (bloqués aujourd'hui), `pip --quiet install x`, `"pip" install x` et `npm --prefix web install` (déjà non bloqués).
- **E3 — `settings.json` est relu en cours de session** : « Direct edits to hooks in settings files are normally picked up automatically by the file watcher » (doc hooks, lue le 14/12/2026). L'`[HYPOTHÈSE]` des §Contraintes est à inverser : B2 peut agir dès son écriture. La sauvegarde et le recours du §Risques valent donc pour cette session ; le refus depuis `specs/` est à essayer ici, après B2.
- **E4 — session lancée depuis un sous-dossier** (non traité par le PDR) : essayé dans un projet jetable avec `claude -p`, lancé depuis `sub/`, le hook de la racine n'est pas exécuté et la commande passe. Pas de session verrouillée, mais pas de garde : limite à ajouter à J1.

**Faits vérifiés :**
- Schéma `PreCompact` : page brute de la doc téléchargée, section « PreCompact input » : `trigger`, `custom_instructions` ; `compaction_reason` et `context_used_tokens` : 0 occurrence.
- `onFailure`, observé dans un projet jetable (2.1.347) : hook absent avec `"block"` → commande refusée ; sans la clé → commande exécutée.

**Modules touchés :** ceux de la §Portée. Partagés (niveau B obligatoire) : `08` (source extraite par `sdlc-init.sh`), `sdlc-init.sh`, `sdlc-validate.sh`, `sdlc-inventaire.sh`.

**Risques identifiés :** session verrouillée après B2 (E3) ; trou de `POS_CMD` (E1) ; les autres au §Risques.

**Plan d'exécution :**
1. D1 à D5 (avec les cas de E1) → échecs attendus des cas ajoutés seulement.
2. A1 à A8 (A4 corrigé selon E1 et E2), B1, E, F → seul le contrôle « hooks déclarés … (08, livré, vivant) » reste rouge.
3. G, H, I, J (J1 avec E4, J3 avec E2), K, L1 à L4.
4. C1, C2 ; sauvegarde de `settings.json`, puis B2 ; contrôle immédiat par une commande anodine.
5. Trois suites, critères d'acceptation, essai du refus depuis `specs/`.
6. `/wrap-up` : CHANGELOG, texte M, commit. Push : à la demande de l'humain.

**Plan de test :**
- A — Ciblé : `bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh && bash tests/sdlc-init-test.sh` → `12/12`, `48/48`, `192/192`
- B — Non-régression : les 165 cas actuels restent verts ; `bash sdlc-inventaire.sh "$(dirname "$PWD")"` → `6/6 · témoins OK` inchangé sur les six projets, Câblé `**relatif**` pour `skills`, `JobSearch`, `LettreInfo`, `oui` pour `SDLC`, `Mangas`, `Profil`
- C — Intégration : N/A (`CLAUDE.md` §Test) ; observations humaines après push au §Critères

---

## Bilan de report — remontées Profil et LettreInfo (à renvoyer à `laurentGELY/Profil` et `laurentGELY/LettreInfo`, `doc/REMONTEE_SDLC.md`)

*Format `M-PROC-61` ; versions = templates au wrap-up de SDLC-46.*

- Profil 14/12-1 (chemin relatif du hook) : adoptée (`M-HOOKS-11`, `08` v1.9 §2 et §PreCompact, `sdlc-init.sh`, `sdlc-inventaire.sh` colonne Câblé) ; piste `"onFailure": "block"` : adoptée sur `PreToolUse` (observée le 14/12/2026 : hook absent → refus) · report dans Profil : `onFailure` seulement (déclaration déjà conforme)
- LettreInfo 11/12-1 (schéma `PreCompact`) : adaptée (mise à jour de `M-HOOKS-08`, `08` v1.9 §PreCompact, `01` §Mémoire de sprint) : `trigger` lu, `compaction_reason` en repli, entrée gardée en tête (`M-PROC-22`), fichier mémoire lu depuis la racine · report dans LettreInfo : aucun pour le schéma (déjà conforme) ; déclarations des hooks depuis `"$CLAUDE_PROJECT_DIR"` (`M-HOOKS-11`)
- LettreInfo 14/12-1 (motif venv trop large) : adoptée, étendue aux sections apt-first et npm (mise à jour de `M-HOOKS-10`, `08` v1.9 §1, `POS_CMD`, qui compte aussi `timeout`, `if`, `while`, `until` et `!` comme préfixes de commande) · report dans LettreInfo : ses trois sections d'installation actives

---

## Corrections ajustées vs spec

- **E1 — `POS_CMD` élargi** (aval humain du 14/12/2026) : le motif du texte A4 laissait passer `timeout 120 pip install x`, `if pip install x; then …` et `! pip install x`, bloqués avant ce sprint (`timeout 120` est le préfixe de HALT-TIMEOUT). Préfixes ajoutés : `timeout`, `if`, `while`, `until`, `!`. 26/26 hors dépôt contre 20/26 ; D1 reçoit 4 cas, la suite passe de 188 à 192.
- **E2 — limites écrites** dans A4 et J3 : commande entre backticks, `uv pip install` et `bash -c '…'` passent ; une citation précédée de `;` `&` `|` `(`, ou en début de ligne d'un heredoc, reste bloquée.
- **E3 — réglages relus en cours de session** (doc hooks : « picked up automatically by the file watcher ») : l'`[HYPOTHÈSE]` des §Contraintes est infirmée ; B2 a pris effet tout de suite, vu par la commande témoin depuis `specs/`.
- **E4 — session lancée depuis un sous-dossier** : les hooks de la racine ne s'exécutent pas (observé avec `claude -p`) ; limite ajoutée à `M-HOOKS-11`.
- **Forme** : « passe ; Limites » devenu « passe. Limites » dans J3 ; dates des en-têtes de hooks au format `AAAA-MM-JJ` du fichier, celles de `07` au format `JJ/MM/AAAA`.
- **Hors portée, non traité** : la ligne ROADMAP §Later sur `DOSSIERS_CRITIQUES` de ce hook avait pour déclencheur « prochaine modification de `.claude/hooks/pre-tool-bash.sh` » ; C2 ne change qu'un commentaire, la ligne est gardée.
- **Critère « Pas de placeholders »** : la grep d'étape 3 voit les `[ ]` cités dans les textes à intégrer (A8, gabarit `08` §Critères), qui sont du contenu livré, pas des cases de cette spec.
