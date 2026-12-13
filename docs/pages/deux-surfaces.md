# Deux surfaces : piloter dans Claude.ai, exécuter dans Claude Code

Chaque projet du modèle a deux lieux de travail, qui n'ont pas le même rapport à la vérité (décision `M-SCOPE-04`). Un projet Claude.ai sert à piloter : décider quoi faire et pourquoi, écrire le PDR. Claude Code, dans le dépôt, exécute ce PDR et prouve le résultat.

---

## La ligne de partage

```text
  Claude.ai — piloter                      Claude Code — exécuter et prouver
 ┌──────────────────────────┐               ┌────────────────────────────────┐
 │ cadrage · roadmap        │               │ spec et plan re-mesurés        │
 │ état du projet           │  PDR validé   │ sur le code                    │
 │         ↓                │  par l'humain │ analyse · aval · code · test   │
 │ PDR du sprint            │ ────────────▶ │ /wrap-up · commit              │
 │                          │ ◀──────────── │                                │
 └──────────────────────────┘ fichiers du   └────────────────────────────────┘
                              dépôt resynchronisés
```

| | Claude.ai — piloter | Claude Code — exécuter |
|---|---|---|
| Rôle | décider quoi faire et pourquoi | faire, et prouver que c'est fait |
| Produit | cadrage et architecture (optionnel), PDR de chaque sprint, PDR d'alignement sur une nouvelle version du modèle | spec et plan dans le dépôt, code, tests, clôture, rétrospective, commits |
| Voit | les fichiers du dépôt synchronisés dans le projet Claude.ai | le dépôt, et ce qu'il exécute |
| Ce qu'il écrit vaut | une hypothèse | un fait cité : commande et sortie, `chemin:ligne` |

## Le PDR, contrat de passage

Le PDR suit le gabarit `modele/templates/04-sprint-PDR-TEMPLATE.md`. Côté Claude.ai, on le rédige jusqu'au pre-mortem et on peut pré-remplir le Handoff. Côté Claude Code, le démarrage de session l'écrit dans `specs/Sprints/`, complète le Handoff et rédige le plan de développement avant tout code (étapes 4a à 4d de `CLAUDE.md`).

Entre les deux, rien n'est pris pour acquis. Claude Code re-mesure les chiffres et les chemins que le PDR cite, vérifie ses dépendances, et s'arrête (`HALT-ARCH`) si une hypothèse du PDR est contredite par le code. Ce contrôle vaut pour tout PDR, quelle que soit son origine : aucun marqueur de provenance n'est nécessaire.

## Le retour

`/wrap-up` se termine par la liste des fichiers à resynchroniser dans le projet Claude.ai (Étape 6). Cette liste vit dans `docs/CLAUDE_PROJECT.md`, que `sdlc-project-check.sh` crée au bootstrap et met à jour. Le projet Claude.ai repart ainsi de l'état réel du dépôt : ROADMAP, leçons, décisions, spec.

## L'humain, à la charnière

Il valide le PDR, le transmet, donne l'aval avant le code, répond à la question de rétrospective et décide des règles à promouvoir. Aucune des deux surfaces ne fait ces choix seule.

## Ce que le modèle outille de chaque côté

Le modèle reste un harnais de gouvernance de sprint, pas un outil de gestion de produit : il outille surtout l'exécution. Côté Claude.ai, il fournit :

- `modele/templates/10-AMONT-TEMPLATE.md` pour un projet de cadrage avant le Sprint 0 (optionnel, `M-SCOPE-02`), avec la « vérification groupée » : un seul script que l'humain lance pour les faits que Claude.ai ne peut pas vérifier ;
- le format du PDR (`04`) ;
- `sdlc-delta.sh`, dont la sortie collée dans Claude.ai sert à construire un PDR d'alignement (`M-PROC-25`) ;
- pour le dépôt SDLC lui-même, des commandes qui régénèrent les chemins réels avant toute rédaction de PDR (`M-PROC-62`, `docs/CLAUDE_PROJECT.md`).

## Pourquoi cette séparation compte

Claude.ai ne peut produire qu'un plan : aussi soigné soit-il, il reste une hypothèse tant que personne ne l'a confronté au code. Confondre les deux surfaces, c'est exécuter une hypothèse comme un fait. Côté Claude Code, toute affirmation factuelle doit donc être citable (`chemin:ligne`, sortie de commande, entrée git), et les formulations invérifiables (« probablement », « devrait ») n'y valent pas preuve. Voir [Garde-fous : HALT & verdicts](#garde-fous).
