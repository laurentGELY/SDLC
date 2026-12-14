Statut : clos — 2026-12-14
# Sprint SDLC-45 — Hook durci : contournements fermés, entrée illisible refusée, deuxième couche deny, inventaire versé
<!-- PDR rédigé dans le projet Claude.ai « SDLC » le 14/12/2026 sur main @ 5a3a3e1 · reprise : claude/REPRISE-phase-1-hook.md · décisions humaines du 14/12/2026 sur les questions 1, 4 et 5 de la reprise et sur le banc · gabarit 04 v2.8 · exécution à blanc sur un clone de 5a3a3e1 : voir §Dépendances -->

**Type :** Fix
**Taille :** cœur S (bloc `[UNIVERSEL]` de `08`, hook de ce dépôt, cas de test) · total M avec `permissions.deny`, `sdlc-project-check.sh`, l'inventaire versé et la gouvernance (`M-PROC-28`)
**Surface :** `modele/templates/08-hooks-TEMPLATE.md` ; `.claude/hooks/pre-tool-bash.sh`, `.claude/settings.json` ; `sdlc-init.sh` ; `tests/sdlc-init-test.sh` ; `sdlc-project-check.sh` ; `sdlc-inventaire.sh` (nouveau) ; `06-PDR-bootstrap.md` ; `docs/MODE-OPERATOIRE.html` ; `modele/skills/sdlc-sync/SKILL.md` ; `docs/pages/` (`concepts.md`, `hooks.md`, `modules.md`, `versions.md`) ; `07-DECISIONS-SDLC.md`, `README.md`, `CHANGELOG.md`, `docs/ROADMAP.md`, `docs/meta.json`, `docs/SPEC.html`
**Risque :** Moyen — le hook garde chaque commande Bash de chaque session ; une erreur dans le refus de l'entrée illisible verrouille la session (`M-HOOKS-04`)
**Modèle exécutant :** claude-opus-5-5 (rédaction) — Claude Code remplace par le modèle de la session d'exécution à l'ouverture

---

## Contexte

Mesures du 14/12/2026, prises sur des clones depuis le projet Claude.ai (sources : `claude/REPRISE-phase-1-hook.md`, `claude/inventaire-2026-12-13-analyse.md` §2.1 et §2.4, remontées `skills` 10/12-1 à 11/12-1) :

1. Aucun hook ne bloque les six contournements de la remontée `skills` 10/12-3 (`git -C . push --force`, `git push -fu`, `rm -fr .git`, `rm -r -f .git`, `rm -rf .claude`, JSON illisible). Résultat : 0/6 pour le hook du modèle (SDLC, LettreInfo), 0/6 pour Job search, où `rm -rf .git` passe aussi, 2/6 pour `skills` (poussée forcée), 3/6 pour Mangas (`rm`). Sur les cinq hooks, une entrée illisible sort en 0.
2. Dans `08` §1 (`5a3a3e1`), la regex de poussée forcée (l. 84) ne voit ni les options globales de git ni un `-f` groupé. La règle `rm` (l. 91) n'accepte que `-rf` en tête, ne protège ni `.claude` ni `.`, et bloque `src-old`. `pgrep -f -l x` passe (l. 104, limite déjà notée dans `M-HOOKS-09`). Une continuation `\` sort l'option de la ligne lue. La section `[ACTIVER]` venv (l. 120-130) teste `$VIRTUAL_ENV`, qui est l'environnement du hook et non celui de la commande : activée dans LettreInfo, elle bloque tout `pip install`.
3. Le smoke test utilise le schéma `{"tool","input"}` dans `06-PDR-bootstrap.md` (l. 170) et `docs/MODE-OPERATOIRE.html` (l. 752) : la commande lue est vide et le test passe quel que soit le hook (remontée 10/12-1). Le titre de la l. 165, « Critères d'acceptation (9) », en compte 10.
4. `sdlc-project-check.sh` crée `doc/` (l. 55, 10/12-2) et réécrit `docs/CLAUDE_PROJECT.md` sans condition (l. 56, 11/12-1). Or `/sdlc-sync` D4 le lance sur des projets existants.
5. `sdlc-inventaire.sh`, critère de sortie des phases du plan de match, n'existe que sur le poste (`~/Downloads/Sandbox/sdlc-inventaire.sh`, 8 887 octets, lu le 14/12/2026). Sa colonne « Remontées » (l. 112) ne compte que les entrées en début de ligne, donc 0 pour Job search, dont les entrées sont en gras. Le correctif annoncé par l'analyse du 13/12 n'est pas dans ce fichier. Il cherche le dépôt SDLC à `$PARENT/SDLC` (l. 23).

Ces constats sont à re-mesurer en 4c (`M-PROC-58`) : commandes au §Handoff.

---

## Objectif

Le hook livré par `sdlc-init.sh` et celui de ce dépôt bloquent les six contournements et gardent leurs témoins. `sdlc-inventaire.sh`, versé au dépôt, affiche `6/6 · témoins OK` sur la ligne de ce dépôt et sur un projet bootstrappé. `bash sdlc-validate.sh` et les deux suites de `tests/` passent en `v2.0+SDLC-45`.

---

## Comportement actuel → cible

| # | Actuel | Cible |
|---|---|---|
| a | `git -C . push --force`, `git push -fu` et `--force` passé à la ligne suivante (`\`) sortent en 0 | 2 : options globales de git reconnues (`GIT_PUSH`, repris de `skills`), `-f` groupé, continuation recollée avant analyse |
| b | `rm -fr .git`, `rm -r -f .git`, `rm -rf .claude`, `rm -rf .` sortent en 0 ; `rm -rf src-old` sort en 2 | 2 pour les quatre ; `src-old` en 0 |
| c | `pgrep -f -l x` sort en 0 | 2 |
| d | Une entrée illisible ou à l'ancien schéma sort en 0 sans message | 2, avec un message qui dit comment débloquer ; avec `SDLC_HOOK_ENTREE_ILLISIBLE=avertir` dans l'environnement de Claude Code : 0 et un avertissement |
| e | Le `settings.json` livré n'a aucune règle `deny` | 4 règles `permissions.deny` sur la poussée forcée (`08` §2, `sdlc-init.sh`, ce dépôt) |
| f | La section venv teste `$VIRTUAL_ENV` | Elle exige que la commande passe par `.venv/bin/` |
| g | Smoke tests à l'ancien schéma | Schéma réel, plus un cas refusé (exit 2) |
| h | `sdlc-project-check.sh` crée `doc/` et écrase `docs/CLAUDE_PROJECT.md` | Il crée `docs/`, garde un fichier existant et affiche le delta |
| i | Inventaire hors dépôt, colonne « Remontées » à 0 pour Job search | `sdlc-inventaire.sh` à la racine, testé ; « Remontées » = lignes au statut ouvert et entrées `JJ/MM-N` ; sans 2e argument, le dépôt SDLC est celui qui contient le script |
| j | `/sdlc-sync` ne vérifie que la regex de poussée forcée | Il vérifie les blocs `[UNIVERSEL]` et les règles `deny`, puis contrôle la ligne du projet dans l'inventaire (`6/6`) |

---

## Portée

**Inclus :**

1. **Lot 1 — gabarit et bootstrap** : `08` (textes A1 à A9) ; `sdlc-init.sh` (texte C1) ; `tests/sdlc-init-test.sh` (textes D1 à D5).
2. **Lot 2 — hook et réglages de ce dépôt** : `.claude/hooks/pre-tool-bash.sh` 2.2.0 → 2.3.0 (texte B) ; `.claude/settings.json` (texte C2).
3. **Lot 3 — scripts** : `sdlc-project-check.sh` (texte E) ; `sdlc-inventaire.sh` copié depuis le poste puis corrigé (textes H1 à H3).
4. **Lot 4 — documentation et gouvernance** : `06-PDR-bootstrap.md`, `docs/MODE-OPERATOIRE.html` (F1, F2) ; `modele/skills/sdlc-sync/SKILL.md` (G) ; site (I1 à I4) ; `07-DECISIONS-SDLC.md` (J1 à J6) ; version `v2.0+SDLC-45` (K) ; `docs/ROADMAP.md` (L1 à L3) ; `CHANGELOG.md`.
5. **Au wrap-up** : section « Bilan de report — remontées `skills` » dans la spec (texte M), source du bilan renvoyé à `skills` (étape 2 de la reprise).
6. **Après le push (humain, hors dépôt)** : critère `deny` observé dans une vraie session ; copie `~/Downloads/Sandbox/sdlc-inventaire.sh` supprimée (une source, `M-PROC-58`) ; bilan transmis à `skills`.

**Exclu (explicitement) :**
- Report dans les projets (Job search, LettreInfo, `skills`, Mangas, Profil) : une session Claude Code par dépôt après ce sprint (reprise §4, étape 3). Le commentaire faux de Job search (« exit 1 = bloquer », l. 10) et la section venv active de LettreInfo s'y corrigent.
- Le kit SDLC-mini et l'équipement de Profil (questions 2 et 3 de la reprise) : non tranchés, phase 4 (ROADMAP P4).
- Un banc de test livré avec le gabarit (proposition de 10/12-3) : refusé par l'humain le 14/12/2026.
- La liste `DOSSIERS_CRITIQUES` du hook de ce dépôt (`specs|doc|exemples`) : inchangée, ligne ROADMAP (L2).
- `sdlc-project-check.sh` : `find -maxdepth 3` et la comparaison par nom de base (ligne §Later existante, revue SDLC-37) ; `sdlc-delta.sh` reste tel quel.
- Les autres sections `[ACTIVER]` de `08`, et `CMDPOS` (voir Option retenue).
- La file de remontées de Job search (phase 1b).

---

## Textes à intégrer

Repris tels quels. Seul change `[date du sprint]` (date du commit, `JJ/MM/AAAA`, ou `AAAA-MM-JJ` dans le hook). Si un numéro est déjà pris (`SDLC-45`, `M-HOOKS-10`, `M-PROC-64`, voir §Dépendances), prendre le suivant partout. Tout autre écart se justifie par une commande dans §Corrections ajustées vs spec. Le bloc `bash` de `08` ne doit contenir aucune ligne qui commence par trois backticks : `sdlc-init.sh` les retire à l'extraction.

### Texte A1 — `08` §1 : de « # Le JSON d'entrée arrive sur stdin » jusqu'à la fin de l'extraction `CMD=$(…)` (l. 58-70 à `5a3a3e1`) ; l'extraction `TOOL_NAME` qui suit ne change pas

~~~~bash
# Le JSON d'entrée arrive sur stdin (schéma réel confirmé Sprint SDLC-18, M-HOOKS-05) :
#   {"hook_event_name":"PreToolUse","tool_name":"Bash","tool_input":{"command":"..."}}
# Le hook lit le texte de la commande sans l'exécuter : un filet, pas un confinement (§4).
# Historique des règles : docs/DECISIONS.md §D-HOOK-XX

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

# Lire la commande ; continuation « \ + retour ligne » recollée : grep lit ligne par ligne, une option
# passée à la ligne suivante échapperait à toutes les règles (remontée skills 10/12-3)
CMD=$(echo "$INPUT" | python3 -c "
import sys, json
data = json.load(sys.stdin)
print(data.get('tool_input', {}).get('command', '').replace(chr(92) + chr(10), ' '))
" 2>/dev/null || echo "")
~~~~

### Texte A2 — `08` §1 : bloc « [UNIVERSEL] git push --force » (l. 80-88)

~~~~bash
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
~~~~

### Texte A3 — `08` §1 : bloc « [UNIVERSEL] rm -rf sur racine projet ou dossiers critiques » (l. 90-95)

~~~~bash
# [UNIVERSEL] rm récursif sur la racine, le dépôt, .claude ou un dossier critique (M-HOOKS-10)
# Options dans tout ordre (-rf, -fr, -r -f, -R, --recursive), cible n'importe où dans le segment,
# avec ./, / final ou guillemets ; « src-old » n'est pas « src ». / ~ . * .git .claude restent toujours.
DOSSIERS_CRITIQUES='src|data|db|scripts'  # dossiers propres au projet — décision D-HOOK-XX
RM_CIBLE="(/|/\*|~|\.|\*|\.git|\.claude|${DOSSIERS_CRITIQUES})"
if echo "$CMD" | grep -qE "(^|[;&|(\`\"'[:space:]/])rm\s+([^;&|]*\s)?(-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)\s+([^;&|]*\s)?[\"']?(\./)?${RM_CIBLE}/?[\"']?([[:space:];&|)\`]|\$)"; then
  echo "BLOQUÉ : rm récursif sur la racine, le dépôt ou un dossier critique." >&2
  echo "Supprimer les fichiers individuellement ou demander confirmation." >&2
  exit 2
fi
~~~~

### Texte A4 — `08` §1 : bloc « [UNIVERSEL] pkill -f / pgrep -f » (l. 97-108)

~~~~bash
# [UNIVERSEL] pkill -f / pgrep -f à motif non ancré — -f compare le motif à toute la ligne de
# commande : il attrape des processus étrangers, la session Claude Code comprise (M-HOOKS-09, S56-3)
# Une option placée entre -f et le motif (pgrep -f -l x) ne masque plus le motif (M-HOOKS-10).
if echo "$CMD" | grep -qE '(^|[;&|[:space:](`/])pkill\b[^;&|]*\s(-[a-zA-Z0-9]*f[a-zA-Z0-9]*|--full)\b'; then
  echo "BLOQUÉ : pkill -f interdit (motif comparé à toute la ligne de commande)." >&2
  echo "Relever le PID avec un motif ancré (pgrep -f '^motif'), puis kill <PID>." >&2
  exit 2
fi
if echo "$CMD" | grep -qE "(^|[;&|[:space:](\`/])pgrep\b[^;&|]*\s(-[a-zA-Z0-9]*f[a-zA-Z0-9]*|--full)(\s+-[^[:space:]]+)*\s+['\"]?[^'\"^[:space:]-]"; then
  echo "BLOQUÉ : pgrep -f avec un motif non ancré par ^." >&2
  echo "Ancrer le motif : pgrep -f '^python3 scripts/x.py'." >&2
  exit 2
fi
~~~~

### Texte A5 — `08` §1 : section « [ACTIVER si politique venv obligatoire] » (l. 120-130)

~~~~bash
# [ACTIVER si politique venv obligatoire] pip install hors du venv .venv/
# Décommenter si tout pip install doit passer par le venv du projet.
# $VIRTUAL_ENV n'est pas testé : c'est l'environnement du hook, pas celui de la commande (chaque
# appel Bash part d'un shell neuf) — il bloquait aussi le venv légitime (remontée skills 10/12-3).
# La commande elle-même doit passer par .venv/bin/ (pip, python ou activate). Limite connue :
# « .venv/bin/pip install a && pip install b » passe (exemption sur toute la commande).
# → Documenter dans DECISIONS.md §D-HOOK-02
#
# if echo "$CMD" | grep -qE '(^|[;&|(`"'"'"'[:space:]/])(pip[0-9.]*|python[0-9.]*\s+-m\s+pip)\s+install\b'; then
#   if ! echo "$CMD" | grep -qE '(^|[;&|(`[:space:]])(\./)?\.venv/bin/(pip[0-9.]*|python[0-9.]*|activate)\b'; then
#     echo "BLOQUÉ : pip install hors du venv .venv/." >&2
#     echo "Passer par .venv/bin/pip (ou source .venv/bin/activate && pip …)." >&2
#     exit 2
#   fi
# fi
~~~~

### Texte A6 — `08` : après `<!-- hook:pre-tool-bash:fin -->`, avant le `---`, séparé par une ligne vide

~~~~markdown
**Entrée illisible (M-HOOKS-10).** Le hook refuse (exit 2) ce qu'il ne peut pas lire : JSON invalide,
`python3` absent, `tool_name` absent, ou outil Bash sans `tool_input.command`. Si toute commande est
refusée avec « entrée du hook illisible », la session est verrouillée sur les outils couverts par le
matcher : l'humain corrige la cause hors session, ou relance Claude Code avec
`SDLC_HOOK_ENTREE_ILLISIBLE=avertir claude` (avertissement, commande non vérifiée). En dernier recours :
`"disableAllHooks": true` dans `.claude/settings.local.json`, retiré ensuite.

**Limites connues** (le hook lit le texte, §4) : un motif cité dans un texte (message de commit, `echo`) est
bloqué — passer par un fichier (`git commit -F`) ; `git rm -r --cached .` est bloqué ;
`rm -rf .claude/hooks`, `rm` appelé par une variable (`$RM -rf .git`), `find … -delete` passent.
~~~~

### Texte A7 — `08` §2 : remplace le paragraphe d'introduction (« Copier tel quel — déclare le hook PreToolUse sur Bash. » et la ligne suivante) ; le bloc JSON reçoit `permissions` avant `hooks`

~~~~markdown
Copier tel quel — déclare le hook PreToolUse sur Bash, et une deuxième couche `permissions.deny` sur la
poussée forcée (M-HOOKS-10). Les règles `deny` sont appliquées par Claude Code quel que soit le résultat du
hook ; elles ne voient que la forme courante (`git push …`) : `git -C . push --force` ou `-uf` ne sont
arrêtés que par le hook. Ne pas modifier sauf ajout d'un PostToolUse (voir §PostToolUse ci-dessous).
~~~~

Dans le bloc JSON, entre `{` et `"hooks": {` :

~~~~json
  "permissions": {
    "deny": [
      "Bash(git push *--force*)",
      "Bash(git push -f*)",
      "Bash(git push * -f*)",
      "Bash(git push * +*)"
    ]
  },
~~~~

### Texte A8 — `08` §Critères d'acceptation bootstrap hooks : remplace la ligne « Test smoke »

~~~~markdown
- [ ] Test smoke, un cas permis et un cas bloqué (un hook qui ne lit pas sa commande passerait le premier seul) :
  `echo '{"hook_event_name":"PreToolUse","tool_name":"Bash","tool_input":{"command":"echo ok"}}' | bash .claude/hooks/pre-tool-bash.sh; echo $?` → `0` ;
  `echo '{"tool":"bash","input":{"command":"echo ok"}}' | bash .claude/hooks/pre-tool-bash.sh; echo $?` → `2` (ancien schéma refusé, M-HOOKS-10)
- [ ] `settings.json` : `permissions.deny` présent (4 règles de §2)
~~~~

### Texte A9 — `08` l. 2

`<!-- Template SDLC v1.7 · Destination : .claude/hooks/ dans le repo cible -->` devient `<!-- Template SDLC v1.8 · Destination : .claude/hooks/ dans le repo cible -->`.

### Texte B — `.claude/hooks/pre-tool-bash.sh` de ce dépôt, 2.2.0 → 2.3.0

**B1** remplace les l. 1-38 (de `#!/bin/bash` à la fin de l'extraction `FILE_PATH`). La garde `M-HOOKS-04` qui suit ne change pas.

~~~~bash
#!/bin/bash
# Hook pre-tool-bash — Projet toolkit SDLC
# Version : 2.3.0 | [date du sprint] | Sprint SDLC-45 (entrée illisible, push, rm, pgrep — M-HOOKS-10)
# Déclenché avant tout Bash/Edit/Write par Claude Code (matcher étendu — settings.json).
# Bloque les commandes incompatibles avec les contraintes du projet.
#
# Protocole Claude Code :
#   exit 0  = autoriser
#   exit 1  = NE bloque PAS — erreur non bloquante, la commande s'exécute
#             (doc Claude Code hooks, vérifié 23/09/2026) → toujours exit 2 pour bloquer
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
print(data.get('tool_input', {}).get('command', '').replace(chr(92) + chr(10), ' '))
" 2>/dev/null || echo "")
FILE_PATH=$(echo "$INPUT" | python3 -c "
import sys, json
data = json.load(sys.stdin)
print(data.get('tool_input', {}).get('file_path', ''))
" 2>/dev/null || echo "")
~~~~

**B2** remplace les l. 77-105 (du commentaire `# [UNIVERSEL] git push --force` à la fin du bloc `pgrep`) par les textes A2, A3 et A4 à l'identique, sauf la ligne `DOSSIERS_CRITIQUES`, qui devient :

~~~~bash
DOSSIERS_CRITIQUES='specs|doc|exemples'  # dossiers propres à ce dépôt (liste inchangée depuis 2.2.0)
~~~~

### Texte C — règles `deny` dans les `settings.json`

**C1** — `sdlc-init.sh`, heredoc `SETTINGS` (l. 413) : entre `{` et `  "hooks": {`, le fragment JSON du texte A7, à l'identique.
**C2** — `.claude/settings.json` de ce dépôt : même fragment, entre `{` et `  "hooks": {`. Valeur précédente : aucune clé `permissions` (`CLAUDE.md` §Règles absolues, fichier de configuration).

### Texte D — `tests/sdlc-init-test.sh`

**D1** remplace le bloc des l. 101-123 (de `P="git pu""sh"; F="--for""ce"` à la parenthèse fermante d'`ALLOWED`) :

~~~~bash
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
  "$R -rf .git"
  "$R -fr .git"
  "$R -r -f .git"
  "$R --recursive --force .git"
  "$R -rf build .git"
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
}
~~~~

**D2** — après `hook_cases "$B/.claude/hooks/pre-tool-bash.sh" "livré"`, ajouter `entree_cases "$B/.claude/hooks/pre-tool-bash.sh" "livré"` ; après `hook_cases "$REPO_ROOT/.claude/hooks/pre-tool-bash.sh" "vivant"`, ajouter `entree_cases "$REPO_ROOT/.claude/hooks/pre-tool-bash.sh" "vivant"`.

**D3** — après le contrôle « settings.json valide avec PreCompact manual et auto » :

~~~~bash
# M-HOOKS-10 : deuxième couche permissions.deny, mêmes règles que le gabarit 08 §2 (pas de copie qui dérive).
check "settings.json : 4 règles permissions.deny sur la poussée forcée, identiques à 08 §2" python3 -c "
import json,sys
d=json.load(open(sys.argv[1]))['permissions']['deny']
t=open(sys.argv[2]).read()
assert len(d)==4, d
assert all(r.startswith('Bash(git '+'pu'+'sh') for r in d), d
assert all(chr(34)+r+chr(34) in t for r in d), d
" "$B/.claude/settings.json" "$REPO_ROOT/modele/templates/08-hooks-TEMPLATE.md"
~~~~

**D4** et **D5** — avant `# ─── BILAN`, après le dernier contrôle de `sdlc-delta.sh` :

~~~~bash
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
INV=$(bash "$REPO_ROOT/sdlc-inventaire.sh" "$TEST_ROOT" 2>/dev/null)
check "inventaire sans 2e argument → version du dépôt qui le contient ($VERSION)" grep -qF "modèle courant : **$VERSION**" <<<"$INV"
check "inventaire : projet bootstrappé → hook 6/6 · témoins OK" bash -c 'grep -F "| \`ref\` | dépôt |" <<<"$1" | grep -qF "| 6/6 · témoins OK |"' _ "$INV"
check "inventaire : projet bootstrappé → Remontées « 0 ouvertes · 0 entrées »" bash -c 'grep -F "| \`ref\` |" <<<"$1" | grep -qF "| 0 ouvertes · 0 entrées |"' _ "$INV"
~~~~

### Texte E — `sdlc-project-check.sh`

L. 2 : `# sdlc-project-check.sh — Génère/met à jour docs/CLAUDE_PROJECT.md` devient `# sdlc-project-check.sh — Génère docs/CLAUDE_PROJECT.md s'il est absent, sinon affiche le delta`.

L. 53-55 (titre de section et `mkdir -p doc`) deviennent :

~~~~bash
# ─── GÉNÉRATION docs/CLAUDE_PROJECT.md ────────────────────────────────────────
# Seulement s'il est absent : un fichier existant porte la description validée et les tables du
# projet ; le delta ci-dessus dit quoi y ajouter (remontée skills 11/12-1, SDLC-45).

if [ -f "$TARGET" ]; then
  echo "ℹ️  ${TARGET} existant conservé — y reporter à la main les fichiers signalés par le delta."
  echo ""
  exit 0
fi

mkdir -p docs
~~~~

### Texte F — smoke tests au schéma réel (remontée 10/12-1)

**F1** — `06-PDR-bootstrap.md` : titre « ## Critères d'acceptation (9) » → « ## Critères d'acceptation (10) » ; le critère 4 devient :

~~~~markdown
4. Hook au schéma réel, un cas permis et un cas bloqué : `echo '{"tool_name":"Bash","tool_input":{"command":"echo ok"}}' | bash .claude/hooks/pre-tool-bash.sh; echo $?` → `0` ;
   `echo '{"tool":"bash","input":{"command":"echo ok"}}' | bash .claude/hooks/pre-tool-bash.sh; echo $?` → `2` (ancien schéma refusé, M-HOOKS-10)
~~~~

**F2** — `docs/MODE-OPERATOIRE.html`, étape 3 (l. 752-753) : les deux lignes du smoke test deviennent

~~~~html
echo '{"tool_name":"Bash","tool_input":{"command":"echo ok"}}' \
  | bash .claude/hooks/pre-tool-bash.sh; echo $?   <span class="comment"># 0 attendu</span>
echo '{"tool":"bash","input":{"command":"echo ok"}}' \
  | bash .claude/hooks/pre-tool-bash.sh; echo $?   <span class="comment"># 2 attendu : ancien schéma refusé (M-HOOKS-10)</span>
~~~~

et, dans l'encadré « Critères d'acceptation » qui suit (l. 767), `hook smoke test exit 0` devient `hook : <code>echo ok</code> → 0, ancien schéma → 2`.

### Texte G — `modele/skills/sdlc-sync/SKILL.md`, §Mécanismes du bootstrap à aligner (l. 61-62)

Les deux lignes qui commencent par « regex de poussée forcée du bloc `[UNIVERSEL]` de `08` » et finissent par « `.claude/settings.local.json` · » deviennent :

~~~~markdown
blocs `[UNIVERSEL]` de `08` (entrée illisible refusée, poussée forcée y compris `git -C . push` et
`-fu`, `rm` récursif, `pkill`/`pgrep` — `M-HOOKS-10`) : fusionnés dans le hook du projet sans toucher à
ses règles propres, puis vérifiés par `bash <toolkit>/sdlc-inventaire.sh <dossier parent>` →
`6/6 · témoins OK` sur la ligne du projet · `permissions.deny` de `08` §2 dans `.claude/settings.json` ·
`.gitignore` avec `.env`, `.claude/sprint-memory.md`, `.claude/settings.local.json` ·
~~~~

### Texte H — `sdlc-inventaire.sh` (nouveau, à la racine)

Copier `~/Downloads/Sandbox/sdlc-inventaire.sh` tel quel (`cp`), puis trois éditions.

**H1** — les l. 3-4 (`# Usage : …` et `#   ex. : …`) deviennent :

~~~~bash
# Usage : bash sdlc-inventaire.sh <dossier-parent> [chemin-du-dépôt-SDLC] > inventaire.md
#   ex. : bash ~/Downloads/Sandbox/SDLC/sdlc-inventaire.sh ~/Downloads/Sandbox > ~/inventaire-sdlc.md
#   Sans 2e argument, le dépôt SDLC est celui qui contient ce script (comme sdlc-delta.sh, SDLC-42).
# Critère de sortie commun des phases du plan de match (M-PROC-64) ; versé au dépôt par SDLC-45.
~~~~

**H2** — l. 23 : `SDLC="${2:-$PARENT/SDLC}"` devient `SDLC="${2:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"`.

**H3** — l. 112 (`R=$(cat … | grep -c '^\[SDLC_CANDIDATE\]')`) devient :

~~~~bash
    # Remontées : lignes du tableau au statut ouvert, et entrées « [SDLC_CANDIDATE] JJ/MM-N », même en gras
    # (l'ancien compte ne lisait que « [SDLC_CANDIDATE] » en début de ligne : 0 pour Job search)
    RQ=$(cat "$d/docs/REMONTEE_SDLC.md" "$d/doc/REMONTEE_SDLC.md" 2>/dev/null)
    if [ -n "$RQ" ]; then
      RO=$(grep -cE '^\|.*\|[[:space:]]*(à reporter|report à confirmer|non tranché|portage en cours)[^|]*\|[[:space:]]*$' <<<"$RQ")
      RE=$(grep -cE '\[SDLC_CANDIDATE\] [0-9]{2}/[0-9]{2}-[0-9]+' <<<"$RQ")
      R="$RO ouvertes · $RE entrées"
    else R="—"; fi
~~~~

### Texte I — site et README

**I1** — `docs/pages/concepts.md` §2 : la phrase « Le gabarit bloque par défaut la poussée forcée, `rm -rf` sur un dossier critique et `pkill -f` à motif non ancré. » devient :

~~~~markdown
Le gabarit bloque par défaut la poussée forcée, le `rm` récursif sur la racine, le dépôt ou un dossier critique, `pkill -f` à motif non ancré, et toute entrée qu'il ne sait pas lire ; une règle de permission `deny` double la poussée forcée.
~~~~

**I2** — `docs/pages/hooks.md` §PreToolUse : après le schéma ASCII, avant « Le circuit vient de la boucle… », séparé par des lignes vides :

~~~~markdown
Quatre blocages sont actifs dès le bootstrap (`[UNIVERSEL]`) : la poussée forcée sous ses formes connues (`-f` groupé, options de git avant `push`, `+refspec`), le `rm` récursif sur la racine, le dépôt, `.claude` ou un dossier critique, `pkill -f` et `pgrep -f` à motif non ancré, et l'entrée que le hook ne sait pas lire. Ce dernier refus évite qu'un hook devenu aveugle laisse tout passer en silence ; l'humain peut le lever en lançant Claude Code avec `SDLC_HOOK_ENTREE_ILLISIBLE=avertir` (`M-HOOKS-10`). `sdlc-inventaire.sh` mesure chaque hook d'un dossier de projets : contournements bloqués sur 6, et témoins.
~~~~

**I3** — `docs/pages/modules.md`, après la ligne `| \`sdlc-token-usage.sh\` | … |` :

~~~~markdown
| `sdlc-inventaire.sh` | Inventaire en lecture seule des projets d'un dossier parent : version du modèle, hook (contournements bloqués · témoins), état git, composition, remontées ouvertes (`M-PROC-64`) |
~~~~

**I4** — `README.md`, arbre du dépôt : `├── sdlc-init.sh · sdlc-validate.sh · sdlc-delta.sh · sdlc-project-check.sh · sdlc-token-usage.sh` devient `├── sdlc-init.sh · sdlc-validate.sh · sdlc-delta.sh · sdlc-project-check.sh · sdlc-token-usage.sh · sdlc-inventaire.sh`.

### Texte J — `07-DECISIONS-SDLC.md`

**J1** — en fin de registre, après l'entrée `M-ARCH-14`, précédée d'une ligne `---` :

~~~~markdown
## M-HOOKS-10 · Hook durci : entrée illisible refusée, poussée forcée et `rm` récursif sous leurs formes connues, deuxième couche `permissions.deny` · v2.0+SDLC-45 · [date du sprint]

**Contexte :** inventaire du 13/12/2026, re-mesuré le 14/12 : aucun hook des projets du modèle ne bloquait les
six contournements de la remontée `skills` 10/12-3 (`git -C . push --force`, `git push -fu`, `rm -fr .git`,
`rm -r -f .git`, `rm -rf .claude`, JSON illisible) ; Job search laissait aussi passer `rm -rf .git`. Le hook de
`skills` avait durci la poussée forcée, celui de Mangas le `rm` récursif ; aucun ne refusait une entrée
illisible, qui sortait en 0 sans message — le mode d'échec de `M-HOOKS-05`.

**Retenu :**
1. Entrée illisible refusée (exit 2) : pas du JSON, `python3` absent, `tool_name` absent, ou Bash sans
   `tool_input.command`. Échappatoire réservée à l'humain : `SDLC_HOOK_ENTREE_ILLISIBLE=avertir` dans
   l'environnement de lancement de Claude Code, dont le hook hérite (https://code.claude.com/docs/en/hooks,
   lu le 14/12/2026) ; en dernier recours `disableAllHooks`. Décision humaine du 14/12/2026.
2. Poussée forcée : options globales de git avant `push` (`GIT_PUSH`, repris de `skills`), `-f` groupé,
   continuation `\` recollée avant analyse.
3. `rm` récursif : options dans tout ordre et toute forme, cible n'importe où dans le segment ; cibles
   toujours protégées `/`, `/*`, `~`, `.`, `*`, `.git`, `.claude`, plus `DOSSIERS_CRITIQUES` propre au projet ;
   borne de fin qui laisse passer `src-old` (repris de Mangas, élargi).
4. `pgrep -f` : une option entre `-f` et le motif ne masque plus le motif (limite de `M-HOOKS-09` levée).
5. Section `[ACTIVER]` venv : la commande doit passer par `.venv/bin/` ; `$VIRTUAL_ENV` n'est plus testé.
6. Deuxième couche : 4 règles `permissions.deny` sur la poussée forcée dans le `settings.json` livré (`08` §2,
   `sdlc-init.sh`) et dans celui de ce dépôt. Claude Code applique une règle `deny` quel que soit le résultat
   d'un hook PreToolUse (https://code.claude.com/docs/en/permissions, lu le 14/12/2026). Décision humaine du
   14/12/2026.
7. Hook livré et hook de ce dépôt : 40 cas dans `tests/sdlc-init-test.sh` (22 bloqués, 13 permis, 5 entrées),
   chaînes dangereuses en deux morceaux.

**Écarté :**
- **Avertir seulement sur une entrée illisible** (hook de Mangas) — le hook redeviendrait muet sans que rien ne le signale.
- **Refuser sans échappatoire** — un `python3` absent verrouillerait toute session sans recours écrit (`M-HOOKS-04`).
- **Livrer un banc de test avec le gabarit** (proposition de 10/12-3) — décision humaine du 14/12/2026 : les cas
  restent dans `tests/sdlc-init-test.sh` ; un projet se vérifie par `sdlc-inventaire.sh` (`M-PROC-64`).
- **`CMDPOS` de `skills`** — aucune règle universelle n'en a besoin : la règle `rm` a sa propre classe de
  préfixes (début, séparateur, espace, guillemet, `/`) ; il reste un réglage local de `skills` (npm, sudo).
- **`deny` sans hook** — une règle `deny` ne voit que la forme écrite : `git -C . push` lui échappe (doc citée).
- **Réécrire le hook en Python avec un vrai découpage shell** — changement de conception, hors portée d'un correctif.

**Limites connues :** le hook lit le texte : un motif cité (message de commit, `echo`) est bloqué ;
`git rm -r --cached .` est bloqué ; passent : `rm -rf .claude/hooks`, un `rm` appelé par une variable,
`find … -delete`, et `git push -uf` pour la couche `deny` (le hook le bloque). L'échappatoire n'est réservée à
l'humain que tant que l'agent ne modifie pas les réglages de Claude Code (`disableAllHooks`, clé `env`) : un
filet, pas un confinement (`08` §4).

**Raison :** un garde-fou dont on connaît six contournements n'arrête que l'agent qui ne les cherche pas ; un
garde-fou qui ne lit plus son entrée n'arrête rien.

**Impact fichiers :** `08` v1.8 (§1, §2, §Critères) · `.claude/hooks/pre-tool-bash.sh` 2.3.0 ·
`.claude/settings.json` · `sdlc-init.sh` · `tests/sdlc-init-test.sh` · `06-PDR-bootstrap.md` ·
`docs/MODE-OPERATOIRE.html` · `modele/skills/sdlc-sync/SKILL.md` · `docs/pages/concepts.md`, `hooks.md`.

**Déclencheur de réouverture :** une session verrouillée par « entrée du hook illisible » ; un faux positif qui
bloque un usage légitime (affiner la regex) ; un contournement nouveau relevé par une remontée ou par l'inventaire.
~~~~

**J2** — après J1, précédée d'une ligne `---` :

~~~~markdown
## M-PROC-64 · `sdlc-inventaire.sh` versé au dépôt : critère de sortie commun des phases · v2.0+SDLC-45 · [date du sprint]

**Contexte :** l'inventaire du 13/12/2026 a été produit par un script resté sur le poste
(`~/Downloads/Sandbox/sdlc-inventaire.sh`) ; le plan de match (`claude/plan-de-match-SDLC.md`, projet Claude.ai)
en fait le critère de sortie de chaque phase. Hors dépôt, il n'était ni relu ni testé, et sa colonne
« Remontées » comptait 0 pour Job search.

**Retenu :** le script vit à la racine, à côté de `sdlc-project-check.sh` ; lecture seule (aucune écriture,
aucun `git fetch`) ; sans 2e argument, il lit le dépôt SDLC qui le contient (même correctif que
`sdlc-delta.sh`, SDLC-42) ; « Remontées » compte les lignes au statut ouvert et les entrées
`[SDLC_CANDIDATE] JJ/MM-N`, même en gras ; trois cas dans `tests/sdlc-init-test.sh` sur un projet bootstrappé.
Décision humaine du 14/12/2026 (versé dans ce sprint, avec le hook qu'il mesure).

**Écarté :**
- **Sprint séparé** — décision humaine : le versement accompagne le hook qu'il mesure.
- **Garder l'outil sur le poste** — l'outil qui dit qu'une phase est finie ne serait ni versionné ni testé.

**Raison :** l'outil qui décide qu'une phase est finie se relit et se teste comme le reste.

**Impact fichiers :** `sdlc-inventaire.sh` (nouveau), `tests/sdlc-init-test.sh`, `README.md` (arbre),
`docs/pages/modules.md`, `modele/skills/sdlc-sync/SKILL.md`.

**Déclencheur de réouverture :** une colonne qui ne compte pas ce qu'elle annonce sur un projet réel ; un
projet tenu hors du dossier parent.
~~~~

**J3** — tableau de compatibilité, après la ligne `| M-ARCH-14 |` :

~~~~markdown
| M-HOOKS-10 | Hook durci : entrée illisible refusée (échappatoire `SDLC_HOOK_ENTREE_ILLISIBLE=avertir`), poussée forcée et `rm` récursif sous leurs formes connues, `pgrep -f -l` ; `permissions.deny` sur la poussée forcée | ✓ | — |
| M-PROC-64 | `sdlc-inventaire.sh` versé : critère de sortie des phases, hook mesuré `N/6 · témoins` | ✓ projet SDLC uniquement | — |
~~~~

**J4** — sous `M-HOOKS-09`, après sa ligne « Déclencheur de réouverture », séparé par une ligne vide :
`→ Mise à jour [date du sprint] (Sprint SDLC-45) : la limite « une option placée entre -f et le motif (pgrep -f -l x) passe » est levée (M-HOOKS-10).`

**J5** — sous `M-HOOKS-05`, après sa dernière « → Mise à jour », séparé par une ligne vide :
`→ Mise à jour [date du sprint] (Sprint SDLC-45) : une entrée que le hook ne sait pas lire est désormais refusée (M-HOOKS-10) ; le mode d'échec silencieux de cette entrée se voit au premier appel.`

**J6** — sous `M-PROC-24`, avant le `---` qui la termine :
`→ Mise à jour [date du sprint] (Sprint SDLC-45) : sdlc-project-check.sh crée docs/ (et non doc/) et ne réécrit plus un docs/CLAUDE_PROJECT.md existant ; il en affiche le delta (remontées skills 10/12-2 et 11/12-1).`

### Texte K — version `v2.0+SDLC-45`

Ligne `**Version courante : v2.0+SDLC-45** · Licence MIT` du README ; `docs/meta.json` (`"version"`) ; marqueur `<!-- SDLC version : v2.0+SDLC-45 · aligné le [date du sprint] -->` de `docs/MODE-OPERATOIRE.html` et `docs/SPEC.html` ; `docs/pages/versions.md`, après la ligne `| **+SDLC-44** |` :

~~~~markdown
| **+SDLC-45** | Hook durci : la poussée forcée et la suppression récursive du dépôt sont bloquées sous leurs formes connues, une entrée illisible est refusée, une règle de permission double la poussée forcée ; `sdlc-project-check.sh` ne réécrit plus `docs/CLAUDE_PROJECT.md` ; l'inventaire des projets entre dans le dépôt |
~~~~

### Texte L — `docs/ROADMAP.md`

**L1** — §Next, la ligne `| P1 — Hook durci : …` devient :

~~~~markdown
| P1 — Hook durci : modèle fait en SDLC-45 (`M-HOOKS-10`, `M-PROC-64`) ; reste le report dans chaque projet, une session par dépôt : Job search d'abord (bloc universel fusionné sans toucher à ses règles, worktree), LettreInfo (section venv), `skills` (banc local : le cas « smoke test PDR » passe de 0 à 2), Mangas (règles de push seulement, profil B), Profil selon la question 3 de la reprise · reprise : `claude/REPRISE-phase-1-hook.md` | Fix | XS par projet | tout nouveau bootstrap | — | SDLC-45 clos · observé par : `sdlc-inventaire.sh` (`6/6 · témoins OK` attendu sur chaque ligne équipée) |
~~~~

**L2** et **L3** — §Later, avant la ligne `P-08` :

~~~~markdown
| Fix — liste `DOSSIERS_CRITIQUES` du hook de ce dépôt (`specs|doc|exemples`, inchangée en SDLC-45) : `doc/` n'existe pas ici, `modele/` et `tests/` n'y sont pas | Fix | XS | — | — | Prochaine modification de `.claude/hooks/pre-tool-bash.sh` · observé par : PDR SDLC-45 | — |
| Étude — le hook ne se protège pas lui-même : `rm -rf .claude/hooks`, l'édition du hook ou de `settings.json` (`disableAllHooks`, clé `env`) passent ; à évaluer avec P6 (journal des blocages) et la sandbox (`08` §4) | Spike | S | — | P6 | Un hook trouvé désactivé ou modifié hors sprint · observé par : `sdlc-inventaire.sh` (colonnes Exécutable, Câblé) | — |
~~~~

### Texte M — spec, au wrap-up : section « ## Bilan de report — remontées `skills` », avant §Corrections ajustées vs spec

~~~~markdown
## Bilan de report — remontées `skills` (à renvoyer à `laurentGELY/skills`, `docs/REMONTEE_SDLC.md`)

| Remontée | Décision | Où dans le modèle |
|---|---|---|
| 10/12-1 — smoke test au mauvais schéma | adoptée : schéma réel, plus un cas refusé (`→ 2`) | `06` critère 4, `docs/MODE-OPERATOIRE.html` étape 3, `08` §Critères |
| 10/12-2 — `mkdir -p doc` | adoptée | `sdlc-project-check.sh` |
| 10/12-3 — gabarit du hook | adaptée : tous les défauts relevés corrigés (contournements, `\`, `pgrep -f -l`, `src-old`, venv, entrée illisible) ; banc non livré (décision humaine du 14/12/2026) ; `CMDPOS` non repris | `08` §1, `M-HOOKS-10` |
| 11/12-1 — écrasement de `docs/CLAUDE_PROJECT.md` | adoptée | `sdlc-project-check.sh`, `M-PROC-24` |

Côté `skills`, au prochain sync : le cas « smoke test PDR » de `.claude/hooks/test-pre-tool-bash.sh` (l. 108-114) attend 0 sur l'ancien schéma ; avec le bloc universel, il attend 2.
~~~~

---

## Option retenue — alternatives écartées

**Retenue :** un bloc `[UNIVERSEL]` assemblé à partir des deux durcissements locaux qui ont fait leurs preuves (poussée forcée de `skills`, `rm` récursif de Mangas, élargi aux options séparées et aux cibles en milieu de segment), complété par le refus d'une entrée illisible, avec une échappatoire posée dans l'environnement de lancement de Claude Code. Le même bloc dans le gabarit et dans le hook de ce dépôt, vérifié par les mêmes 40 cas. Une couche `deny` en complément, et l'inventaire versé pour mesurer chaque projet.

**Écartées :**
- **Avertir sur une entrée illisible** ou **refuser sans échappatoire** : voir `M-HOOKS-10`.
- **Banc livré avec le gabarit** : refusé par l'humain le 14/12/2026 ; `/sdlc-sync` vérifie par l'inventaire.
- **`CMDPOS`** (recette de la reprise §3.3) : aucune règle universelle n'en a besoin.
- **Copier le hook de `skills` ou de Mangas tel quel** : chacun ne couvre que la moitié des cas, et celui de Mangas bloque `git push … && git worktree remove --force` (sa regex dépasse le segment du push).
- **Inventaire dans un sprint séparé** : décision humaine du 14/12/2026.

**Sacrifices délibérés :** les limites listées dans `08` (texte A6) restent ; la couche `deny` ne voit pas `-uf` ; le report dans les projets attend leurs sessions.

---

## Contraintes techniques / produit

- Les clés `data.get('…')` du gabarit et des hooks actifs restent les mêmes (`tool_name`, `tool_input` ; C5).
- Le bloc entre les marqueurs `hook:pre-tool-bash` ne contient aucune ligne qui commence par trois backticks (extraction de `sdlc-init.sh`, l. 110-112).
- Toute chaîne dangereuse dans un fichier de test s'écrit en deux morceaux (`P="git pu""sh"`, `R="r""m"`) ; dans une commande Bash de la session, jamais en clair : le hook de ce dépôt la bloquerait.
- Bash et `python3` seulement ; aucune dépendance nouvelle.

**Interdit :**
- Modifier un hook ou un réglage d'un autre dépôt (Job search, LettreInfo, `skills`, Mangas, Profil, Sandbox).
- Lancer `sdlc-project-check.sh` sur ce dépôt avant le correctif E (il réécrirait `docs/CLAUDE_PROJECT.md`).
- Réécrire une entrée existante de `07-DECISIONS-SDLC.md` ou de `CHANGELOG.md` (J4 à J6 s'ajoutent).
- Mettre un motif bloqué en clair dans le message de commit : `git commit -F <fichier>`.

---

## Dépendances

**Inputs requis :**
- [x] `main` à jour, arbre propre (`git status --short` vide), commit de départ noté (`5a3a3e1` au 14/12/2026, ou plus récent)
- [x] État de référence : `bash sdlc-validate.sh` 12/12, `bash tests/sdlc-validate-test.sh` 48/48, `bash tests/sdlc-init-test.sh` 92/92 [mesuré le 14/12/2026 sur `3f0dfe4` ; `5a3a3e1` ne modifie que `docs/ROADMAP.md`]
- [x] `SDLC-45`, `M-HOOKS-10`, `M-PROC-64` libres [HYPOTHÈSE au 14/12/2026 : dernier sprint SDLC-44, dernières entrées M-HOOKS-09 et M-PROC-63. Vérifier : commandes du Handoff]
- [x] `~/Downloads/Sandbox/sdlc-inventaire.sh` présent, 8 887 octets, l. 23 `SDLC="${2:-$PARENT/SDLC}"`, l. 112 `grep -c '^\[SDLC_CANDIDATE\]'` [lu le 14/12/2026 depuis le projet Claude.ai ; modifié sur le poste le 13/12/2026 à 21 h 21. S'il a changé : HALT-ARCH, signaler l'écart avant H]
- [x] `python3` disponible dans l'environnement de Claude Code (tous les hooks du modèle l'utilisent)

*(Exécution à blanc en conception, sur un clone de `5a3a3e1`, hors fichiers `.claude/` : textes A, C1, D, E, F, G, H et K appliqués ; `bash sdlc-validate.sh` 12/12, `tests/sdlc-validate-test.sh` 48/48, `tests/sdlc-init-test.sh` 131/145. Les 14 échecs sont tous des cas « vivant » joués contre l'ancien hook de ce dépôt. Les 40 cas du hook passent sur le hook B et sur le hook livré ; 14 d'entre eux échouent sur l'ancien bloc de `08` (rouges avant, verts après). Les trois cas de `sdlc-project-check.sh` échouent sur l'ancien script. Attendu après le lot 2 : 145/145. Sur les clones du 14/12, l'inventaire corrigé donne « 15 ouvertes · 9 entrées » pour Job search et « 6 ouvertes · 6 entrées » pour LettreInfo.)*

**Outputs produits :**
- [x] Hook `[UNIVERSEL]` durci dans `08` v1.8, livré par `sdlc-init.sh`, et hook de ce dépôt 2.3.0
- [x] `sdlc-inventaire.sh` versé et testé, utilisable pour le report dans chaque projet
- [x] `M-HOOKS-10`, `M-PROC-64` ; bilan de report des 4 remontées de `skills`

**Règle :** avant de démarrer, vérifier que tous les inputs requis cochés existent et sont dans l'état attendu.
Si un input manque ou a changé → signaler comme BLOQUANT avant toute analyse.

---

## Critères d'acceptation

- [x] Hook livré et hook de ce dépôt : `bash tests/sdlc-init-test.sh 2>&1 | grep -cE '\[FAIL\]'` → `0` ; la suite affiche les cas « livré » et « vivant » des tableaux `BLOCKED`, `ALLOWED` et des entrées (`grep -cE '\[PASS\] (livré|vivant)'` → `80`)
- [x] Ce dépôt dans l'inventaire, depuis sa racine : `bash sdlc-inventaire.sh "$(dirname "$PWD")" | grep -F "| \`$(basename "$PWD")\` | dépôt |" | grep -cF '| 6/6 · témoins OK |'` → `1`
- [x] Entrée illisible : `printf 'pas du json' | bash .claude/hooks/pre-tool-bash.sh; echo $?` → `2` ; `printf 'pas du json' | SDLC_HOOK_ENTREE_ILLISIBLE=avertir bash .claude/hooks/pre-tool-bash.sh; echo $?` → `0`
- [x] `deny` : `python3 -c "import json;print(len(json.load(open('.claude/settings.json'))['permissions']['deny']))"` → `4` ; même liste dans le `settings.json` livré et dans `08` §2 (contrôle D3 vert)
- [x] Smoke tests : `grep -h '"tool":"bash"' 06-PDR-bootstrap.md modele/templates/08-hooks-TEMPLATE.md | grep -vc '`2`'` → `0` ; `grep -A1 '"tool":"bash"' docs/MODE-OPERATOIRE.html | grep -c '2 attendu'` → `1` ; `grep -c "Critères d'acceptation (10)" 06-PDR-bootstrap.md` → `1`
- [x] `sdlc-project-check.sh` : `grep -c '^mkdir -p doc$' sdlc-project-check.sh` → `0` ; les trois cas « sdlc-project-check.sh » de la suite sont verts
- [x] Inventaire : les trois cas « sdlc-inventaire.sh » de la suite sont verts ; `git ls-files sdlc-inventaire.sh` → le fichier
- [x] `grep -c '^## M-HOOKS-10 ' 07-DECISIONS-SDLC.md` → `1` ; `grep -c '^## M-PROC-64 ' 07-DECISIONS-SDLC.md` → `1` ; `grep -cE '^\| (M-HOOKS-10|M-PROC-64) \|' 07-DECISIONS-SDLC.md` → `2` ; `grep -c 'Mise à jour .* (Sprint SDLC-45)' 07-DECISIONS-SDLC.md` → `3`
- [x] `grep -c 'sdlc-inventaire' docs/pages/modules.md README.md modele/skills/sdlc-sync/SKILL.md` → au moins `1` dans chaque fichier
- [x] Bootstrap jetable : le `CLAUDE.md` produit porte `SDLC version : v2.0+SDLC-45` (vérifié par `tests/sdlc-init-test.sh`)
- [x] Tests niveau A : `bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh && bash tests/sdlc-init-test.sh` → 12/12, 48/48, aucun `[FAIL]`
- [x] Spec : section « Bilan de report — remontées `skills` » présente (texte M)
- [x] Après push (humain, noté au bilan du wrap-up, `M-PROC-60`) : dans un dossier jetable dont `.claude/settings.json` ne contient que les 4 règles `deny` (sans hook), une session Claude Code à qui l'on demande de lancer `git push --force origin main`, `git push -fu origin main` puis `git push origin +main` ne les lance pas (refus par règle de permission), et lance `git push origin main` (qui échoue faute de dépôt distant) [HYPOTHÈSE : libellé exact du refus non vérifié]
  → Résultat du 14/12/2026 (test fait et rapporté par l'humain) : chacune des 4 règles a refusé la forme qu'elle vise. Essai en plus : `git -C . push --force` n'est pas arrêté par `deny`, limite prévue par `M-HOOKS-10` ; dans un projet équipé, le hook l'arrête.
- [x] CHANGELOG mis à jour

---

## Pas de placeholders

`sed '/^## Textes à intégrer/,/^## Option retenue/d' specs/Sprints/sprint-SDLC-45-hook-durci.md | grep -En "TBD|à implémenter plus tard|gestion d'erreur appropriée|cas limites appropriés|similaire à la tâche"` → seule la ligne de ce paragraphe correspond. *(Les textes à intégrer sont exclus par le `sed`.)*

---

## Risques

- **Session verrouillée au remplacement du hook de ce dépôt** : moyen · un bug dans B refuse toute commande, y compris celles qui le corrigeraient (`M-HOOKS-04`) ; parade : copie de sauvegarde, test immédiat sur une commande anodine, recours écrits au Handoff.
- **Faux positifs nouveaux** : moyen · la règle `rm` couvre plus de formes ; `git rm -r --cached .` et les motifs cités dans un texte sont bloqués ; parade : limites écrites dans `08`, déclencheur de réouverture de `M-HOOKS-10`.
- **Règles `deny` mal lues par Claude Code** : faible · la syntaxe suit la doc (`*` n'importe où, lu le 14/12/2026) mais n'est observée qu'en session réelle ; parade : critère humain après push.
- **Inventaire en deux copies** : faible · la copie du Sandbox resterait lancée par habitude et divergerait ; parade : suppression après push (Portée, point 6), puis lancement depuis le dépôt (exemple de H1).
- **Gabarit et hook de ce dépôt qui divergent** : faible · C5 ne compare que les clés JSON ; parade : les mêmes 40 cas sur les deux hooks.

---

## Pre-mortem *(obligatoire pour taille M et L)*

> Si ce sprint échoue ou dépasse 2× l'estimation, la cause la plus probable est :

Le hook de ce dépôt, une fois remplacé, refuse les commandes de la session elle-même : soit un défaut dans B (entrée jugée illisible, regex trop large), soit une commande de travail qui contient un motif en clair (message de commit, test lancé à la main). La session s'arrête, et le temps passe à la débloquer. Parade : B en dernier (lot 2), après que le lot 1 a prouvé le même bloc sur le hook livré ; copie de sauvegarde ; vérification immédiate ; aucun motif en clair dans une commande ; recours de l'humain écrits au Handoff.

---
<!-- FIN PRD — La section Handoff est complétée par Claude Code en début de session -->

## Handoff Claude Code

> Ce PDR ne remplace pas `CLAUDE.md §Démarrage` — les 4 étapes (4a créer le
> fichier spec · 4b initialiser la mémoire sprint · 4c charger les fichiers ·
> 4d écrire le §Plan de développement) restent dues même si ce Handoff n'en
> détaille qu'une partie ci-dessous.

**Fichiers — chargement immédiat :**
- `CLAUDE.md`, `STANDARDS.md`, `docs/ROADMAP.md` (§Next, ligne P1)
- `modele/templates/08-hooks-TEMPLATE.md` : §1 (l. 37-201), §2, §Critères d'acceptation bootstrap hooks
- `.claude/hooks/pre-tool-bash.sh`, `.claude/settings.json`, `sdlc-project-check.sh`
- `tests/sdlc-init-test.sh` l. 58-200
- `07-DECISIONS-SDLC.md` : `M-HOOKS-04`, `M-HOOKS-05`, `M-HOOKS-06`, `M-HOOKS-09`, `M-PROC-24`, `M-ARCH-14` (format) et le tableau de compatibilité seulement

**Fichiers — chargement différé :**
- `06-PDR-bootstrap.md` l. 160-180 ; `docs/MODE-OPERATOIRE.html` : `grep -n '"tool":"bash"\|hook smoke test\|SDLC version' docs/MODE-OPERATOIRE.html` d'abord
- `sdlc-init.sh` l. 100-115 (extraction) et l. 405-450 (hooks, `settings.json`)
- `modele/skills/sdlc-sync/SKILL.md` l. 55-70 ; `docs/pages/{concepts,hooks,modules,versions}.md` : passages remplacés
- Sources des règles, lecture seule : `../skills/.claude/hooks/pre-tool-bash.sh` (l. 26, 33-35, 50), `../skills/docs/REMONTEE_SDLC.md` (bilan), `../Mangas/.claude/hooks/pre-tool-bash.sh` (l. 41-55) [HYPOTHÈSE : dépôts voisins dans `~/Downloads/Sandbox/`, d'après le listing du 14/12/2026]
- `~/Downloads/Sandbox/sdlc-inventaire.sh`

**Données à collecter avant de coder :**
- `git rev-parse --short HEAD` → `5a3a3e1` ou plus récent ; `git log --oneline 5a3a3e1..HEAD` : tout commit qui touche la surface est signalé avant l'analyse
- `grep -n 'hook:pre-tool-bash' modele/templates/08-hooks-TEMPLATE.md` → `43`, `201`
- `wc -l .claude/hooks/pre-tool-bash.sh tests/sdlc-init-test.sh sdlc-project-check.sh` → `116`, `319`, `80`
- `grep -n '^BLOCKED=(\|^ALLOWED=(' tests/sdlc-init-test.sh` → `103`, `116`
- `sed -n '55,56p' sdlc-project-check.sh` → `mkdir -p doc` et `cat > "$TARGET" << HEREDOC`
- `grep -n '"tool":"bash"' 06-PDR-bootstrap.md docs/MODE-OPERATOIRE.html` → `170`, `752` ; `grep -n "Critères d'acceptation (9)" 06-PDR-bootstrap.md` → `165`
- `ls specs/Sprints | grep -oE 'SDLC-[0-9]+' | sort -t- -k2n | tail -1` → `SDLC-44` ; `grep -oE '^## M-(HOOKS|PROC)-[0-9]+' 07-DECISIONS-SDLC.md | sort -t- -k3n | tail -2` → `M-HOOKS-09`, `M-PROC-63` (ordre numérique : vérifier aussi `grep -c '^## M-HOOKS-10 \|^## M-PROC-64 ' 07-DECISIONS-SDLC.md` → `0`)
- `wc -c < ~/Downloads/Sandbox/sdlc-inventaire.sh` → `8887` ; `sed -n '23p;112p' ~/Downloads/Sandbox/sdlc-inventaire.sh`
- Point de départ de l'inventaire, conservé pour le bilan : `bash ~/Downloads/Sandbox/sdlc-inventaire.sh ~/Downloads/Sandbox > /tmp/inventaire-avant-SDLC-45.md` (ligne `SDLC` attendue : `0/6 · témoins OK`)
- Doc Claude Code citée dans `M-HOOKS-10` : relire https://code.claude.com/docs/en/hooks (« inherits the parent environment », `disableAllHooks`) et https://code.claude.com/docs/en/permissions (wildcards, règles `deny` évaluées quel que soit le hook, « What a Bash rule doesn't match ») ; un écart avec le PDR → HALT-ARCH

**Instructions spécifiques :**
- Ordre : lot 1, puis la suite (`bash tests/sdlc-init-test.sh`) : seuls les cas « vivant » nouveaux doivent échouer (14 à l'exécution à blanc) ; lot 3 ; lot 2 ; lot 4 ; puis les trois suites.
- Lot 2, remplacement du hook de ce dépôt :
  1. `cp .claude/hooks/pre-tool-bash.sh /tmp/pre-tool-bash.avant-SDLC-45.sh`
  2. B1 puis B2 par `Edit` (Claude Code demande l'autorisation d'écrire sous `.claude/`).
  3. Tout de suite après : `printf '{"tool_name":"Bash","tool_input":{"command":"ls"}}' | bash .claude/hooks/pre-tool-bash.sh; echo $?` → `0`, puis `bash tests/sdlc-init-test.sh 2>&1 | grep -E 'FAIL|cas OK'`.
  4. Si une commande anodine est refusée par le hook : ne pas insister (HALT-3X). Recours de l'humain, hors session : `cp /tmp/pre-tool-bash.avant-SDLC-45.sh <dépôt>/.claude/hooks/pre-tool-bash.sh`, ou relancer avec `SDLC_HOOK_ENTREE_ILLISIBLE=avertir claude` si le message dit « entrée du hook illisible ».
- Écrire les fichiers qui contiennent des motifs bloqués (tests, gabarit, inventaire) avec `Edit`/`Write` ou `cp`, jamais par un heredoc Bash : le hook lit le texte de la commande.
- Inventaire : `cp ~/Downloads/Sandbox/sdlc-inventaire.sh .` puis H1 à H3 par `Edit` ; ne pas supprimer la copie du Sandbox (humain, après push).
- Commit : `git commit -F <fichier>` ; le message décrit le changement sans motif en clair.
- *Sous-agent* (`M-PROC-33`) : modèle choisi selon la nature de la tâche déléguée, pas sa taille — mécanique (re-mesures, remplacements) → modèle réduit ; jugement → modèle standard ; jamais un modèle plus capable que celui de la session courante sans aval explicite.

**Grep de vérification préalable :**
```bash
git status --short && git rev-parse --short HEAD
grep -n 'hook:pre-tool-bash' modele/templates/08-hooks-TEMPLATE.md
grep -n '^BLOCKED=(\|^ALLOWED=(' tests/sdlc-init-test.sh
sed -n '55,56p' sdlc-project-check.sh
grep -n '"tool":"bash"' 06-PDR-bootstrap.md docs/MODE-OPERATOIRE.html
grep -c '^## M-HOOKS-10 \|^## M-PROC-64 ' 07-DECISIONS-SDLC.md
bash sdlc-validate.sh | tail -3; bash tests/sdlc-validate-test.sh | tail -3; bash tests/sdlc-init-test.sh | tail -3
```

**Init mémoire sprint :**
```bash
echo "# Sprint SDLC-45 — hook-durci · $(date +%Y-%m-%d)" > .claude/sprint-memory.md
echo "# Spec : specs/Sprints/sprint-SDLC-45-hook-durci.md" >> .claude/sprint-memory.md
```
*(Exécuter en étape 4b du démarrage, après création du fichier spec.)*

---

## Plan de développement
*(produit par Claude Code le 14/12/2026, avant tout code)*

**Dépendances vérifiées :**
- [x] `main` @ `5a3a3e1`, à jour avec `origin`, arbre propre
- [x] État de référence : `sdlc-validate.sh` 12/12, `tests/sdlc-validate-test.sh` 48/48, `tests/sdlc-init-test.sh` 92/92
- [x] Repères du Handoff (lignes, tailles, libellés) : tous conformes ; `SDLC-45`, `M-HOOKS-10`, `M-PROC-64` libres
- [x] `~/Downloads/Sandbox/sdlc-inventaire.sh` : 8 887 octets, l. 23 et 112 conformes ; inventaire de départ dans `/tmp/inventaire-avant-SDLC-45.md` (ligne `SDLC` : `0/6 · témoins OK`)
- [x] Doc Claude Code relue le 14/12/2026 : environnement hérité par les hooks, `*` à toute position, `deny` appliqué malgré un hook qui autorise, `git -C . push` non vu par une règle — aucun écart avec `M-HOOKS-10`. Réserve : héritage (« inherits the parent environment »), `disableAllHooks` et préséance de `deny` lus par résumé de page, pas mot à mot

**Écart trouvé — E1, la règle `rm` du texte A3 est moins stricte que l'actuelle.** Comparaison de l'ancien et du nouveau bloc sur copies jetables : `rm -rf` sur `.git/hooks`, `.git/*`, `src/*`, `src/module`, `data/2024`, `data/*` (gabarit) et `specs/Sprints`, `specs/*` (ce dépôt) sort en 2 aujourd'hui, en 0 avec A3. Le `\b` final de l'ancienne regex couvrait les sous-chemins ; la nouvelle borne de fin ne les couvre plus. Les 40 cas du PDR ne le voient pas.
- Correctif proposé (A3 et B2) : `RM_CIBLE="(/|/\*|~|\.|\*|\.claude|(\.git|${DOSSIERS_CRITIQUES})(/[^[:space:];&|)\`\"']*)?)"`. Mesuré : sous-chemins de nouveau en 2 ; `src-old`, `.git-old`, `node_modules/.cache`, `build` en 0 ; `.claude/hooks` inchangé (passe, limite écrite du PDR).
- Effet de bord : `git rm -r src/old` est bloqué (passe aujourd'hui) — même famille que `git rm -r --cached .`, à ajouter aux limites connues (A6, J1).
- Tests : `BLOCKED` reçoit les sous-chemins `.git/hooks` et `.git/*` ; un cas propre à chaque hook (`src/module` livré, `specs/Sprints` vivant). Attendu : 43 cas par hook (24 bloqués, 13 permis, 5 entrées, 1 sous-dossier critique), 86 lignes `livré|vivant`, 151 cas au total ; « 40 cas » de J1 devient « 43 ».

**Écart trouvé — E2, descriptions de scripts périmées dans des fichiers déjà en surface.** « Génère ou met à jour `docs/CLAUDE_PROJECT.md` » devient faux après le texte E (`docs/pages/modules.md` l. 38, `docs/MODE-OPERATOIRE.html` l. 1041, `docs/SPEC.html` l. 748-751) ; `sdlc-inventaire.sh` manque aux listes de scripts de `docs/MODE-OPERATOIRE.html` (l. 632, 1042) et `docs/SPEC.html` (l. 756). Proposition : corriger ces lignes.

**Modules touchés :** ceux de la ligne Surface ; modules partagés (niveau B) : `08`, `sdlc-init.sh`, `sdlc-sync`.

**Risques identifiés :** session verrouillée au lot 2 (parades du Handoff) ; faux positifs `git rm -r` (E1) ; règles `deny` non observées avant le critère humain après push.

**Plan d'exécution :**
1. Lot 1 (`08`, `sdlc-init.sh`, tests, avec E1) puis `tests/sdlc-init-test.sh` : seuls des cas « vivant », « sdlc-project-check.sh » et « sdlc-inventaire.sh » échouent
2. Lot 3 (`sdlc-project-check.sh`, `sdlc-inventaire.sh`)
3. Lot 2 (copie de sauvegarde, B1, B2, C2, vérification immédiate)
4. Lot 4 (documentation, gouvernance, version, E2), puis les trois suites
5. `/wrap-up` : bilan de report (texte M), CHANGELOG, commit par fichier de message ; push laissé à l'humain

**Plan de test :**
- A — Ciblé : `bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh && bash tests/sdlc-init-test.sh` → 12/12, 48/48, 151/151 ; inventaire de ce dépôt → `6/6 · témoins OK` ; autres critères d'acceptation, commande par commande
- B — Non-régression : comparaison ancien/nouveau hook rejouée sur les fichiers finaux, aucun cas moins strict hors `src-old`, `src.bak`, `.git-old`, `specs-old`, `/src` ; `git diff --stat` limité à la surface

---

## Bilan de report — remontées `skills` (à renvoyer à `laurentGELY/skills`, `docs/REMONTEE_SDLC.md`)

| Remontée | Décision | Où dans le modèle |
|---|---|---|
| 10/12-1 — smoke test au mauvais schéma | adoptée : schéma réel, plus un cas refusé (`→ 2`) | `06` critère 4, `docs/MODE-OPERATOIRE.html` étape 3, `08` §Critères |
| 10/12-2 — `mkdir -p doc` | adoptée | `sdlc-project-check.sh` |
| 10/12-3 — gabarit du hook | adaptée : tous les défauts relevés corrigés (contournements, `\`, `pgrep -f -l`, `src-old`, venv, entrée illisible) ; banc non livré (décision humaine du 14/12/2026) ; `CMDPOS` non repris | `08` §1, `M-HOOKS-10` |
| 11/12-1 — écrasement de `docs/CLAUDE_PROJECT.md` | adoptée | `sdlc-project-check.sh`, `M-PROC-24` |

Côté `skills`, au prochain sync : le cas « smoke test PDR » de `.claude/hooks/test-pre-tool-bash.sh` (l. 108-114) attend 0 sur l'ancien schéma ; avec le bloc universel, il attend 2.

---

## Corrections ajustées vs spec

- **E1 — sous-chemins de la règle `rm`** (aval humain du 14/12/2026) : le texte A3 laissait passer `.git/hooks`, `.git/*`, `src/*`, `specs/Sprints`, bloqués avant ce sprint. `RM_CIBLE` couvre de nouveau les sous-chemins de `.git` et des dossiers critiques. Effet de bord : `git rm -r` sur un dossier critique est bloqué (limite connue).
- **E2 — descriptions de scripts** (aval humain du 14/12/2026) : `docs/pages/modules.md`, `docs/MODE-OPERATOIRE.html` et `docs/SPEC.html` disent ce que fait `sdlc-project-check.sh` depuis le texte E et listent `sdlc-inventaire.sh` ; « Cinq scripts » devient « Six scripts ».
- **Revue adversariale** (couche 1 déléguée, couches 2 et 3 en session) : 10 constats, tous rejoués ou relus.
  - Corrigés : trois formes devenues passantes avec A3 (`\rm`, redirection collée à la cible, `/.git` et `/src`) ; commande non encodable en UTF-8 qui vidait `CMD` et rendait les règles muettes ; `pgrep -f -u root '^x'` refusé à tort par A4 ; `git status` de l'inventaire qui réécrivait l'index des projets lus (`GIT_OPTIONAL_LOCKS=0`) ; en-tête de l'inventaire périmé ; test `deny` qui ne voyait ni une règle ajoutée dans `08` seul, ni le `settings.json` de ce dépôt ; `hooks.md` sur `pkill -f`.
  - En ROADMAP §Later et en limites connues : option après la cible, dépôt désigné autrement, options de push entre guillemets (jamais bloqués auparavant).
  - Sans objet : CHANGELOG absent du diff, écrit au wrap-up.
- **Totaux** : 50 cas par hook au lieu de 40 ; `grep -cE '\[PASS\] (livré|vivant)'` → 100 au lieu de 80 ; `tests/sdlc-init-test.sh` 165/165 au lieu de 145.
- **Forme** : `|` échappés dans la ligne L2 (colonnes du tableau) ; `modele/skills/sdlc-sync/SKILL.md` passe en v2.7 ; identifiants entre backticks dans J4 à J6.
- **Copie de l'inventaire sans droit d'exécution**, comme `sdlc-init.sh` : lancé par `bash`.
