# Carte des fichiers

Le toolkit est un ensemble de **templates numérotés** (`00` → `12`) plus quelques fichiers propres au projet. Chaque numéro a un rôle et une destination dans le projet cible.

Cette carte est construite depuis l'état réel du repo (`ls *.md modele/templates modele/skills/*/SKILL.md`, depuis SDLC-37), vérifiée à chaque évolution structurelle (`00-CONTEXT.md §1`).

---

## Les templates

| # | Fichier | Rôle | Destination cible |
|---|---------|------|-------------------|
| 00 | `00-CONTEXT.md` | Contexte Claude.ai — invariants + carte | *(jamais copié)* |
| 01 | `modele/templates/01-Claude-md-TEMPLATE.md` | Règles permanentes d'exécution | `CLAUDE.md` |
| 02 | `modele/templates/02-STANDARDS-TEMPLATE.md` | DoD, types de sprint, niveaux de test | `STANDARDS.md` |
| 03 | `modele/templates/03-wrap-up-SKILL-TEMPLATE.md` | Procédure de clôture de sprint | `.claude/skills/wrap-up/` |
| 03 | `modele/templates/03-wrap-up-etapes/` | Étapes de la clôture, lues une par une | `.claude/skills/wrap-up/etapes/` |
| 04 | `modele/templates/04-sprint-PDR-TEMPLATE.md` | Spec de sprint | `specs/sprint-template.md` |
| 04b | `modele/skills/sdlc-sync/SKILL.md` | Skill `/sdlc-sync` | `.claude/skills/sdlc-sync/` |
| 05 | `modele/templates/05-ROADMAP-TEMPLATE.md` | Backlog Now/Next/Later | `docs/ROADMAP.md` |
| 06 | `06-PDR-bootstrap.md` | Guide Sprint 0 | *(référence, non copié)* |
| 07 | `07-DECISIONS-SDLC.md` | Registre des décisions sur le modèle | *(propre au projet)* |
| 08 | `modele/templates/08-hooks-TEMPLATE.md` | Hook PreToolUse Bash + settings | `.claude/hooks/` |
| 09 | `modele/skills/retrospective/SKILL.md` | Rétrospective + remontées SDLC | `.claude/skills/retrospective/` |
| 10 | `modele/templates/10-AMONT-TEMPLATE.md` | Phase amont Claude.ai | *(Project Knowledge, hors repo)* |
| 11 | `modele/skills/help/SKILL.md` | Skill `/help` — recap contexte | `.claude/skills/help/` |
| 12 | `12-audit-externe-TEMPLATE.md` | Gabarit d'audit d'un framework tiers | *(guide toolkit, non copié)* |

## Les scripts

Six scripts bash à la racine, chacun autonome :

| Script | Rôle |
|--------|------|
| `sdlc-init.sh` | Bootstrap mécanique d'un nouveau projet — lancé depuis la racine du projet cible |
| `sdlc-validate.sh` | Vérifie la cohérence du modèle lui-même (un contrôle par fonction `check_cN`) — lecture seule, exit 0 si tout est ✅ (`M-PROC-40`) |
| `sdlc-delta.sh` | Pré-calcule l'écart de version d'un projet cible pour co-construire le PDR de `/sdlc-sync` (`M-PROC-25`) |
| `sdlc-project-check.sh` | Génère `docs/CLAUDE_PROJECT.md` s'il est absent, sinon affiche le delta (fichiers de gouvernance à synchroniser dans Claude.ai) |
| `sdlc-token-usage.sh` | Mesure la consommation de tokens réelle depuis les transcripts Claude Code (`M-PROC-36`) |
| `sdlc-inventaire.sh` | Inventaire en lecture seule des projets d'un dossier parent : version du modèle, hook (contournements bloqués · témoins, déclaration relative signalée), état git, composition, remontées ouvertes (`M-PROC-64`) |

### Les contrôles de `sdlc-validate.sh`

| # | Contrôle |
|---|----------|
| C1 | Version `README.md` ↔ dernière entrée `CHANGELOG.md` |
| C2 | En-tête de version sur chaque template |
| C3 | Aucun placeholder résiduel hors fichiers de référence |
| C4 | Parité structurelle template ↔ skill vivant |
| C5 | Parité du schéma JSON du hook, template ↔ hooks actifs |
| C6 | Carte des fichiers : disque ↔ `00-CONTEXT.md` |
| C7 | Unicité des identifiants `M-XXXX-NN` |
| C8 | Syntaxe de tous les scripts shell |
| C9 | Site `docs/` à jour : `meta.json` ↔ `README.md`, `versions.md` (`M-PROC-45`) |
| C10 | Livrables HTML à jour : marqueur de version et carte des templates de `SPEC.html` et `MODE-OPERATOIRE.html` (`M-PROC-46`) |
| C11 | Budget du `CLAUDE.md` produit par `sdlc-init.sh`, en lignes et en octets (hors ligne de version) — cliquet (`M-PROC-49`) |

Le script est un **registre** : ajouter un contrôle = une fonction `check_cN` et une ligne dans `CHECKS=(…)`.

## Dépendances entre modules

Certains fichiers en référencent d'autres. Les connaître évite de casser une référence croisée.

| Module | Dépend de | Utilisé par |
|--------|-----------|-------------|
| `01-Claude-md` | `02-STANDARDS` (DoD) | Chaque session |
| `03-wrap-up` | `02` (DoD), `retrospective` (index patterns) | Fin de chaque sprint |
| `04-sprint-PDR` | `10` (si amont utilisé) | Chaque sprint |
| `modele/skills/sdlc-sync` | Tableau de compatibilité `07` | Évolution du modèle |
| `modele/skills/retrospective` | `LESSONS_LEARNED.md` du projet | ~5 sprints |
| `modele/skills/help` | `sprint-memory`, `ROADMAP`, `CLAUDE.md` | À la demande |

## Les modules partagés

Deux fichiers sont des **registres centraux** — référencés par plusieurs autres. Toute modification de l'un d'eux déclenche un niveau de test B (cohérence des références croisées) dans le même commit :

- **`07-DECISIONS-SDLC.md`** — le registre des décisions structurantes. Voir [Registre des décisions](#decisions).
- **`00-CONTEXT.md`** — la carte des fichiers elle-même.

## Fichiers humains hors Claude.ai

Deux fichiers sont des livrables de lecture humaine, non synchronisés dans Claude.ai (fichiers locaux à ouvrir dans un navigateur) :

- `docs/SPEC.html` — spec fonctionnelle : circuits, invariants, décisions `M-XXXX`.
- `docs/MODE-OPERATOIRE.html` — procédures complètes avec commandes copiables.
