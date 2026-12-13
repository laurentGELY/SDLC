# SDLC Toolkit

**On pilote dans Claude.ai, on exécute et on prouve dans Claude Code, et chaque incident peut devenir une règle.**

Pour mener des projets avec Claude Code sur la durée (plusieurs sprints, plusieurs projets) avec des preuves plutôt que des promesses. Markdown et bash, sans autre dépendance.

---

## La méthode

```text
  Claude.ai — piloter                      Claude Code — exécuter et prouver
 ┌──────────────────────────┐               ┌────────────────────────────────┐
 │ cadrage · roadmap        │               │ spec et plan re-mesurés        │
 │ état du projet           │  PDR validé   │ sur le code                    │
 │         ↓                │  par vous     │ analyse · aval · code · test   │
 │ PDR du sprint            │ ────────────▶ │ /wrap-up · commit              │
 │                          │ ◀──────────── │                                │
 └──────────────────────────┘ fichiers du   └────────────────────────────────┘
                              dépôt resynchronisés
```

Claude.ai ne voit pas le code : le PDR qu'il aide à rédiger reste une hypothèse. Claude Code est le seul à toucher le code : il re-mesure le PDR, s'arrête si le code le contredit, et ne déclare rien fait sans preuve. Vous décidez aux charnières. Voir [Deux surfaces](#deux-surfaces).

## Ce que le harnais corrige

| # | Dérive | Parade |
|---|---|---|
| 1 | « C'est fait », sur une impression | aval explicite avant le code ; un test est une commande dont la sortie a été vue |
| 2 | L'agent continue quand il devrait s'arrêter | cinq `HALT` nommés ; des hooks bloquent les commandes dangereuses |
| 3 | Un plan vague | un PDR écrit avant le code, à critères vérifiables par commande |
| 4 | « Fait à 90 % » | une clôture qui confronte la spec au diff ; aucune dette sans « maison » |
| 5 | Le fil perdu à la compaction | mémoire à trois horizons ; point de reprise avant chaque compaction |
| 6 | La même erreur, trois sprints plus tard | trois occurrences en cinq sprints → règle ou hook proposés |
| 7 | Un `CLAUDE.md` qui enfle | budget à cliquet, qui ne monte que sur décision |
| 8 | Chaque projet réinvente ses garde-fous | un modèle versionné, aligné sans écraser le réglage local |
| 9 | Des règles que rien ne vérifie | le modèle testé comme du code |
| 10 | Une règle contournée sous pression | forme de la règle choisie d'après l'échec visé |

Détail et emplacement de chaque parade : [Les dix mécanismes](#concepts).

## Trois boucles

| Boucle | Rythme | Circuit | Ce qu'elle évite |
|---|---|---|---|
| Sprint | quelques heures | PDR → analyse → aval → code → test → `/wrap-up` | un « fait » sans preuve |
| Projet | tous les ~5 sprints | `/wrap-up` → `LESSONS_LEARNED` → `/retrospective` → règle ou hook | la même erreur deux fois |
| Modèle | à chaque version | `REMONTEE_SDLC` des projets → décision dans le dépôt SDLC → `/sdlc-sync` | que chaque projet réapprenne seul |

Voir [la boucle de rétroaction](#boucle) et [le cycle de sprint](#cycle-sprint).

## Deux dépôts

Le dépôt SDLC porte les **patterns** : le cycle, ses règles, les gabarits que chaque projet adapte et les skills qui font tourner le cycle en lisant les fichiers du projet. Le dépôt `laurentGELY/skills` porte des **méthodes** : des skills autonomes, comme `/epure`, qui ne lisent aucun fichier du modèle et fonctionnent dans n'importe quel dépôt. La frontière suit le couplage : ce qui change ensemble vit ensemble (`M-ARCH-12`). Voir [le catalogue des templates](#templates).

## Par où commencer

- **Comprendre** : [Deux surfaces](#deux-surfaces), [Les dix mécanismes](#concepts), [les quatre invariants](#invariants).
- **Installer** : [Démarrage rapide](#demarrage).
- **Aller au fond** : [/wrap-up](#skill-wrapup), [/retrospective](#skill-retro), le [registre des décisions](#decisions).
