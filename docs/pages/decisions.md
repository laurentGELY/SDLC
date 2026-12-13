# Registre des décisions

`07-DECISIONS-SDLC.md` est le registre exhaustif des décisions structurantes prises sur le modèle **lui-même**. C'est la mémoire longue du toolkit : pourquoi telle règle existe, ce qui a été écarté, et sous quelle contrainte.

> C'est `INV-2` poussé à sa conséquence ultime : même les décisions *sur le modèle* sont explicites et tracées. Rien de ce qui structure le toolkit n'est resté dans une tête.

---

## Le format M-XXXX-NN

Chaque décision porte un identifiant stable, préfixé par famille :

| Préfixe | Domaine |
|---------|---------|
| `M-SCOPE-NN` | Périmètre du modèle (amont/aval, phase optionnelle…) |
| `M-PROC-NN` | Procédures (séquences de skill, cadences…) |
| `M-ARCH-NN` | Architecture (structure de fichiers, conventions…) |
| `M-HOOKS-NN` | Hooks (PreToolUse, PreCompact…) |
| `M-TMPL-NN` | Contenu et rédaction des templates et skills |
| `D-SYNC-NN` | Synchronisations de version appliquées à un projet |

Ces identifiants sont **citables** depuis n'importe quel fichier : une règle de `CLAUDE.md` peut renvoyer à `M-PROC-28`, un template à `M-SCOPE-04`. La référence croisée est le tissu conjonctif du modèle.

## Quelques décisions structurantes

Pour donner le grain de ce que le registre contient :

- **`M-SCOPE-04`** — séparation amont (Claude.ai) / aval (Claude Code), zéro marqueur de provenance côté Claude Code. Fonde les [deux surfaces](#deux-surfaces).
- **`M-PROC-25`** — co-construction du PDR de synchronisation via `sdlc-delta.sh` pré-calculé. Fonde le workflow de [/sdlc-sync](#skill-autres).
- **`M-PROC-26`** — skill `/help` en lecture seule, zéro suggestion.
- **`M-HOOKS-08`** — hook `PreCompact` × mémoire de sprint, 7ᵉ type d'entrée `CHECKPOINT`. Voir [Hooks](#hooks).
- **`M-PROC-36`** — métriques de tokens `M1`/`M2` remontées dans `/retrospective`.
- **`M-PROC-40`** — `sdlc-validate.sh` : la cohérence du modèle se vérifie par un script, plus à l'œil.
- **`M-PROC-45`** — contrôle C9 : la documentation publique est elle aussi vérifiée.
- **`M-PROC-46`** — contrôle C10 : les deux livrables HTML de lecture humaine le sont aussi.
- **`M-PROC-49`** — contrôle C11 : le `CLAUDE.md` d'un projet neuf a un budget à cliquet ; tout ajout retire ou déplace une règle de même taille.
- **`M-PROC-54`** — élagage règle par règle : chaque retrait cite son identifiant `R-NN` et une décision.

## La règle d'or d'évolution

Avant de modifier un fichier du toolkit, la checklist d'évolution impose :

- [ ] les invariants sont vérifiés, ou la violation est explicitement justifiée dans ce registre ;
- [ ] la version est incrémentée dans l'en-tête du fichier modifié ;
- [ ] une entrée `M-XXXX-NN` est ajoutée ;
- [ ] la décision est ajoutée au tableau de compatibilité (universelle / conditionnelle) ;
- [ ] `CHANGELOG.md` et `docs/pages/versions.md` sont à jour (le README ne porte plus d'historique, `M-PROC-63`) ;
- [ ] `specs/SPEC.md §Modules` est à jour si la carte a changé.

## Pourquoi tracer les décisions sur le modèle

Un modèle de gouvernance qui évolue sans mémoire finit par se contredire : une règle ajoutée aujourd'hui annule sans le savoir une règle posée il y a trois mois. Le registre `M-XXXX` empêche cette entropie. Il rend chaque évolution **redevable** de l'histoire — et c'est ce qui permet à `/sdlc-sync` de calculer un delta propre entre deux versions, plutôt qu'un écrasement aveugle.
