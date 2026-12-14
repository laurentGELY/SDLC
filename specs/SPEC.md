# SPEC — SDLC Toolkit

---

## §Vue d'ensemble

Le SDLC toolkit est un modèle de gouvernance reproductible pour projets
pilotés par Claude Code : des templates et des skills (`modele/templates/`,
`modele/skills/`) qui, une fois installés dans un projet cible, lui donnent
des règles permanentes d'exécution, des skills de clôture, de rétrospective,
de reprise et de synchronisation, et une boucle de rétroaction terrain → règle
permanente.

**Quatre invariants** (détail complet : `00-CONTEXT.md §3`) :
- **INV-1 · Vérification exécutable** — tout test = une commande exacte, jamais une estimation
- **INV-2 · Circuit fermé** — toute règle implicite devient explicite (hook, `DECISIONS.md`, ou `CLAUDE.md`)
- **INV-3 · Contexte chirurgical** — Claude Code charge uniquement les fichiers listés dans `§Handoff`, pas le repo entier
- **INV-4 · Boucle de rétroaction** — toute observation terrain a un chemin vers une règle permanente

**Découpage à deux surfaces** (M-SCOPE-04, Sprint SDLC-12, mis à jour SDLC-41) :
- **Claude.ai (piloter)** — cadrage et architecture avant le Sprint 0
  (optionnel, `modele/templates/10-AMONT-TEMPLATE.md`), puis PDR de chaque
  sprint et PDR d'alignement (`M-PROC-25`), à partir des fichiers du dépôt
  synchronisés (`docs/CLAUDE_PROJECT.md`). Ne vérifie rien contre du code réel —
  ne peut pas, n'a pas accès au repo : ce qu'il produit est une hypothèse.
- **Claude Code (exécuter et prouver)** — à partir du Sprint 0, seul endroit où
  une hypothèse peut être confrontée au code réel (`HALT-ARCH`,
  `§Dépendances vérifiées`) ; `/wrap-up` se clôt sur la liste des fichiers à
  resynchroniser dans Claude.ai.

---

## §Architecture

Flux complet, du bootstrap à l'évolution du modèle :

```
[Optionnel] Project Claude.ai amont (modele/templates/10-AMONT-TEMPLATE.md)
        ↓ alimente specs/SPEC.md + premier PDR
Sprint 0 — bootstrap (sdlc-init.sh + 06-PDR-bootstrap.md)
        ↓
CLAUDE.md gouverne chaque session (modele/templates/01-Claude-md-TEMPLATE.md §Démarrage)
        ↓
Boucle de sprint : Analyse → Demande d'aval (verdict PASS/CONCERNS/FAIL)
                    → Code → Test → /wrap-up
        ↓
/wrap-up (modele/templates/03-wrap-up-SKILL-TEMPLATE.md,
          une étape = un fichier lu dans 03-wrap-up-etapes/) :
  Étape 0 — bilan (0a mémoire sprint → 0c ancrage git → 0d bilan structuré
            → 0e revue objectif → 0f Adversarial Review si Taille M/L)
        ↓
  Étape 1 — question rétrospective → Étape 2 — Lessons Learned
        ↓
  Étape 3 — doc (CHANGELOG, nettoyage artefacts) → Étape 3.5 — vérif pré-commit
        ↓
  Étape 4 — commit → Étape 5 — amorce session suivante → Étape 6 — sync Claude.ai
        ↓ toutes les ~5 sprints ou incident
/retrospective (modele/skills/retrospective/SKILL.md) :
  Étape 1 — chargement contexte → Étape 2 — analyse patterns internes
        ↓
  Étape 2b — Significant Discovery Alert → Étape 3/4 — actions internes
             + remontées modèle SDLC → Étape 5 — index structuré des patterns
        ↓ quand le modèle SDLC évolue
/sdlc-sync (modele/skills/sdlc-sync/SKILL.md) :
  delta version → application sélective → entrée D-SYNC-XX
```

Vérifié contre l'état réel de `modele/templates/01-Claude-md-TEMPLATE.md §Démarrage`,
`modele/templates/03-wrap-up-SKILL-TEMPLATE.md` (étapes 0a-0f, 1-6 confirmées présentes, dans `modele/templates/03-wrap-up-etapes/` depuis SDLC-43) et
`modele/skills/retrospective/SKILL.md` (étapes 1-6, dont 2b confirmée
présente) au moment de la rédaction (Sprint SDLC-13, 18/06/2026).

---

## §Modules

Construit depuis `ls *.md` réel à la racine du repo toolkit
(Sprint SDLC-13, 18/06/2026 ; depuis SDLC-37, templates dans `modele/templates/` et skills
copiés tels quels dans `modele/skills/<nom>/SKILL.md` — `M-ARCH-12`) — aucune divergence trouvée avec le squelette
prévu au PDR de ce sprint.

Table canonique (fusion sprint courant — remplace l'ex-doublon
`00-CONTEXT.md §1 Carte des fichiers`, qui renvoie ici depuis) : toute
donnée sur un module toolkit (rôle, destination, dépendances,
consommateurs) se lit et se met à jour uniquement ici.

| Module | Rôle | Destination dans le projet cible | Dépend de | Utilisé par |
|--------|------|-----------------------------------|-----------|-------------|
| `modele/templates/01-Claude-md-TEMPLATE.md` | Règles permanentes d'exécution | `CLAUDE.md` (racine) | `modele/templates/02-STANDARDS-TEMPLATE.md` (DoD référencée) | Chaque session Claude Code |
| `modele/templates/02-STANDARDS-TEMPLATE.md` | DoD, types de sprint, niveaux de test | `STANDARDS.md` (racine) | — | `03-wrap-up`, `modele/templates/04-sprint-PDR-TEMPLATE.md` |
| `modele/templates/03-wrap-up-SKILL-TEMPLATE.md` | Clôture de sprint | `.claude/skills/wrap-up/SKILL.md` | `02` (DoD), `09` (index patterns) | Fin de chaque sprint |
| `modele/templates/03-wrap-up-etapes/*.md` | Étapes de la clôture, lues une par une (`M-ARCH-14`) | `.claude/skills/wrap-up/etapes/` | `modele/templates/03-wrap-up-SKILL-TEMPLATE.md` | Fin de chaque sprint |
| `modele/templates/04-sprint-PDR-TEMPLATE.md` | Spec de sprint — copier tel quel | `specs/sprint-template.md` | `10` (optionnel, si amont utilisé) | Chaque sprint, copié tel quel |
| `modele/skills/sdlc-sync/SKILL.md` | Alignement version | `.claude/skills/sdlc-sync/SKILL.md` | Tableau de compatibilité `07-DECISIONS-SDLC.md` | Évolution du modèle |
| `modele/templates/05-ROADMAP-TEMPLATE.md` | Backlog Now/Next/Later | `docs/ROADMAP.md` | — | `/retrospective`, `/wrap-up` |
| `06-PDR-bootstrap.md` | Guide Sprint 0 | *(guide d'exécution, pas copié)* | `10` (référencé si phase amont) | Bootstrap initial uniquement |
| `07-DECISIONS-SDLC.md` | Registre décisions sur le modèle | *(propre à ce projet)* | — | *(propre au projet toolkit, jamais copié)* |
| `modele/templates/08-hooks-TEMPLATE.md` | Hooks bash PreToolUse | `.claude/hooks/` | — | Chaque commande bash en session |
| `modele/skills/retrospective/SKILL.md` | Analyse patterns | `.claude/skills/retrospective/SKILL.md` | `docs/LESSONS_LEARNED.md` et `docs/REMONTEE_SDLC.md` (file des remontées, M-PROC-61) du projet cible | Toutes les ~5 sprints |
| `modele/templates/10-AMONT-TEMPLATE.md` | Phase amont Claude.ai | Project Knowledge Claude.ai dédié (hors repo cible) | — | Project Claude.ai dédié, optionnel |
| `modele/skills/help/SKILL.md` | Recap lecture seule | `.claude/skills/help/SKILL.md` | `.claude/sprint-memory.md`, `docs/ROADMAP.md`, `CLAUDE.md` | À la demande |
| `12-audit-externe-TEMPLATE.md` | Gabarit audit externe (framework tiers vs SDLC) | *(guide toolkit, pas copié)* | — | Comparaison SDLC vs framework tiers, ponctuel |
| `modele/templates/13-reprise-SKILL-TEMPLATE.md` | Reprise des sprints ouverts — futur multi-sprints dans `.claude/reprise.md` (non versionné), marqueur `Statut` des specs (M-PROC-55) | `.claude/skills/reprise/SKILL.md` | `.claude/reprise.md`, `specs/Sprints/sprint-*.md` (ligne 1), `docs/ROADMAP.md`, `.claude/sprint-memory.md` de chaque worktree | Ouverture de session sans sprint désigné, `/reprise`, `/reprise init` |
| `00-CONTEXT.md` | Contexte Claude.ai — invariants + index des modules | *(jamais copié — propre à ce projet)* | — | Toute évolution du modèle (lu en premier) |
| `README.md` | Pitch + démarrage rapide | — | — | Première lecture humaine du toolkit |
| `CHANGELOG.md` | Historique des sprints du toolkit lui-même | — | — | `/wrap-up` (propre au toolkit) |
| `docs/index.html` + `docs/nav.json` + `docs/meta.json` | Site de documentation publique (GitHub Pages `main` → `/docs`, M-ARCH-09) | — | `docs/pages/*.md` (fetch runtime) | Publication publique, lecture externe |

**Fichiers humains hors Claude.ai** (non listés ci-dessus, non synchronisés —
`docs/SPEC.html`, `docs/MODE-OPERATOIRE.html`, voir `00-CONTEXT.md §1`).
