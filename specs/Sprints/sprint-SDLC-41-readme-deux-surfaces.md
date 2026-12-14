Statut : clos — 2026-12-13
# Sprint SDLC-41 — README : la méthode à deux surfaces, les dérives corrigées, deux dépôts
<!-- PDR rédigé dans le projet Claude.ai « SDLC » le 13/12/2026 sur main @ e20f218 · révision 2 du même jour · revue source : note projet claude/revue-concepts-readme.md · gabarit 04 v2.8 · exécution à blanc sur un clone de e20f218 : critères verts (voir §Dépendances) -->

**Type :** Doc
**Taille :** M
**Surface :** `README.md` ; `docs/pages/` (`intro.md`, `deux-surfaces.md`, `concepts.md` nouvelle, `modules.md`, `flux.md`, `decisions.md`, `versions.md`) ; `docs/nav.json`, `docs/meta.json`, `docs/SPEC.html`, `docs/MODE-OPERATOIRE.html` ; `00-CONTEXT.md`, `specs/SPEC.md`, `07-DECISIONS-SDLC.md`, `docs/ROADMAP.md`, `CHANGELOG.md`
**Risque :** Faible — aucun template, skill, script ni test ne change ; mais la ligne `Version courante` du README est lue par `sdlc-init.sh`, `sdlc-delta.sh`, trois contrôles de `sdlc-validate.sh` et les deux suites de tests
**Modèle exécutant :** claude-opus-5-5 (rédaction) — Claude Code remplace par le modèle de la session d'exécution à l'ouverture

---

## Contexte

Revue du dépôt du 13/12/2026 sur `main` @ `e20f218`, dans le projet Claude.ai « SDLC » (note `claude/revue-concepts-readme.md`) :

1. Le README met en avant la boucle incident → règle et présente le reste par des listes de fichiers et de skills. La preuve avant conclusion, le PDR, la clôture contre le diff, la mémoire, le budget de contexte, les tests du modèle et la synchronisation n'y sont pas expliqués.
2. La méthode de travail (on pilote dans Claude.ai, on exécute et on prouve dans Claude Code) est pratiquée à chaque sprint (`CLAUDE.md` §Rôle de ce dépôt ; `01` §Démarrage, étape 4a ; `M-PROC-25` ; `M-PROC-62` ; `03` Étape 6 ; `docs/CLAUDE_PROJECT.md`), mais le README, le site et `specs/SPEC.md` ne la présentent que comme une « phase amont optionnelle ». Un lecteur du dépôt ne la voit pas.
3. Le README range les skills autonomes dans une table « Trois familles » sans dire pourquoi ils vivent dans un autre dépôt, ni ce qui distingue ce dépôt (les patterns) du dépôt `skills` (les méthodes).
4. Erreurs de faits du README : `/sdlc-init` présenté comme un skill (c'est un script, `M-PROC-09`) ; `/reprise` absent de la table des skills ; table des fichiers reçus sans `/help`, `/reprise`, `pre-compact.sh`, `hooks-reference.md`, `settings.local.json`, `.gitignore` ; table des types de sprint sans `Revue` (doublon incomplet de `02` §Types de sprint).
5. Le §Historique des versions du README recopie `CHANGELOG.md` et `docs/pages/versions.md` (contre `M-PROC-58`) ; son résumé « Voir les 36 versions (v1.0 → v2.0+ELAG-1) » est périmé.
6. Site : `docs/pages/intro.md` affiche `v2.0+SDLC-32` et « templates numérotés `01` → `12` » ; `modules.md` (l. 65, 67-69) et `flux.md` (l. 59) citent `04b-sdlc-sync`, `09-retrospective`, `11-help`. C9 ne contrôle que `meta.json` et `versions.md`.
7. `specs/SPEC.md` §Vue d'ensemble parle de « templates numérotés (`01` à `11`) ».

Ces constats viennent de la session de conception : les re-mesurer en 4c avant de cadrer (`M-PROC-58`).

---

## Objectif

Sur GitHub, le premier écran du README montre la méthode (qui fait quoi, entre Claude.ai, vous et Claude Code), puis ce que le harnais corrige ; la suite explique les trois boucles et la frontière entre ce dépôt et le dépôt `skills`, et renvoie au site pour le détail. `bash sdlc-validate.sh` et les deux suites de `tests/` passent en `v2.0+SDLC-41`.

---

## Comportement actuel → cible

| # | Actuel | Cible |
|---|---|---|
| a | README de 271 lignes, centré sur la boucle incident → règle, historique compris | README du texte A (environ 130 lignes) : la méthode (diagramme de séquence), dix dérives et leurs parades par ordre d'importance, trois boucles, deux dépôts, essayer, origines et limites, évolution ; sans historique |
| b | Claude.ai présenté comme amont optionnel | La méthode à deux surfaces présentée comme le cadre de chaque sprint (README, `intro.md`, `deux-surfaces.md`, `specs/SPEC.md`), « → Mise à jour » sous `M-SCOPE-04` |
| c | Frontière SDLC / `skills` sans explication | Section « Deux dépôts » : ce que porte chacun, pourquoi, comment classer ; « → Mise à jour » sous `M-ARCH-12` |
| d | Aucune page du site ne détaille les mécanismes | `docs/pages/concepts.md` (texte D), entrée dans `docs/nav.json` |
| e | `intro.md` périmée ; anciens noms dans `modules.md`, `flux.md` | `intro.md` du texte B, sans version en dur ; chemins `modele/…` |
| f | Historique en trois copies ; `00-CONTEXT.md` §4 impose celle du README | `M-PROC-63` ; `00-CONTEXT.md` v2.2, `decisions.md` et `MODE-OPERATOIRE.html` alignés |
| g | Constats de la revue sans maison | ROADMAP : Fix `sdlc-delta.sh` en §Next (H1), étude du gabarit Claude.ai de pilotage en §Later (H2) |

---

## Portée

**Inclus :**

1. **Lot 1 — README** : remplacer `README.md` par le texte A.
2. **Lot 2 — site** :
   - `docs/pages/intro.md` ← texte B ; `docs/pages/deux-surfaces.md` ← texte C ; `docs/pages/concepts.md` (nouveau) ← texte D.
   - `docs/nav.json` : deux lignes du groupe « Concepts clés » (texte I1).
   - `docs/pages/modules.md`, `docs/pages/flux.md`, `docs/pages/decisions.md` : remplacements du texte I2.
3. **Lot 3 — gouvernance** :
   - `07-DECISIONS-SDLC.md` : « → Mise à jour » sous `M-SCOPE-04` (texte E1) et sous `M-ARCH-12` (texte E4), entrée `M-PROC-63` en fin de registre (texte E2), ligne au tableau de compatibilité après `M-ARCH-12` (texte E3).
   - `00-CONTEXT.md` v2.1 → v2.2 : ligne de la checklist §4 (texte I3).
   - `specs/SPEC.md` §Vue d'ensemble : premier paragraphe et bloc « Découpage à deux surfaces » (textes F1, F2).
   - `docs/MODE-OPERATOIRE.html` : phrase de l'étape 5 (texte I4) ; marqueur `SDLC version` de ce fichier et de `docs/SPEC.html` (C10).
   - `docs/meta.json` (version, date), ligne de `docs/pages/versions.md` après `+SDLC-37` (texte G), `CHANGELOG.md`.
   - `docs/ROADMAP.md` : ligne H1 en §Next après `SDLC-40`, ligne H2 en §Later avant `P-08`.
4. **Après le push (humain, hors dépôt)** : réglages GitHub du dépôt, texte J (description, site, topics).

**Exclu (explicitement) :**
- Tout template, skill, script ou test, y compris le correctif de `sdlc-delta.sh` (inscrit en §Next, H1) et les remontées `skills` 10/12-2 et 10/12-3 (sprint de tri des remontées).
- Le dépôt `skills` (son README n'est pas touché).
- Mermaid dans le site (`docs/index.html`) : les pages gardent des schémas ASCII.
- Les autres pages du site ; une refonte par mécanisme n'est pas retenue (voir Option retenue).
- `docs/CLAUDE_PROJECT.md` : l'Étape 6 du wrap-up le vérifie.
- Le gabarit d'instructions du projet Claude.ai de pilotage pour les projets cibles (étude H2) ; le catalogue des skills autonomes (SDLC-38).
- Résumé en anglais, badges : non retenus dans ce sprint, à décider par l'humain.
- Historique : entrées existantes de `07-DECISIONS-SDLC.md`, de `CHANGELOG.md` et de `docs/pages/versions.md`, `specs/Sprints/`.

---

## Textes à intégrer

Repris tels quels. Seuls changent : `[date du sprint]` (date du commit, `JJ/MM/AAAA`), et `SDLC-41` partout si le numéro est pris (voir §Dépendances). Tout autre écart se justifie par une commande dans §Corrections ajustées vs spec.

### Texte A — `README.md` (fichier entier)

~~~~markdown
# SDLC Toolkit — harnais de gouvernance pour Claude Code

**On pilote dans Claude.ai, on exécute et on prouve dans Claude Code, et chaque incident peut devenir une règle.**

Pour mener des projets avec Claude Code sur la durée (plusieurs sprints, plusieurs projets) avec des preuves plutôt que des promesses. Markdown et bash, sans autre dépendance. Extrait d'un pipeline LLM en production quotidienne, où les mêmes erreurs d'agent revenaient d'un sprint à l'autre.

**Version courante : v2.0+SDLC-41** · Licence MIT

---

## La méthode : piloter dans Claude.ai, exécuter dans Claude Code

```mermaid
%%{init: {"sequence": {"mirrorActors": false}}}%%
sequenceDiagram
    participant AI as Claude.ai
    actor V as Vous
    participant CC as Claude Code
    participant G as Dépôt git
    Note over AI: piloter : quoi faire, pourquoi
    AI->>V: PDR du sprint
    V->>CC: PDR validé
    Note over CC,G: exécuter et prouver
    CC->>G: re-mesure le PDR sur le code
    CC->>V: analyse, verdict PASS / CONCERNS / FAIL
    V->>CC: aval
    CC->>G: code et tests, sortie vue
    CC->>V: /wrap-up : bilan contre le diff, une question
    CC->>G: commit
    G-->>AI: fichiers resynchronisés
```

Claude.ai ne voit pas le code : il aide à décider quoi faire et rédige le PDR (la spec du sprint), qui reste une hypothèse. Claude Code est le seul à toucher le code : il re-mesure ce que le PDR affirme, s'arrête (`HALT-ARCH`) si le code le contredit, et ne déclare rien fait sans preuve. Vous décidez aux charnières : le PDR, l'aval avant le code, la rétrospective, les règles à adopter. Le dépôt fait le lien : `/wrap-up` liste les fichiers à resynchroniser dans le projet Claude.ai (`docs/CLAUDE_PROJECT.md`).

---

## Ce que le harnais corrige, par ordre d'importance

| # | Dérive | Parade | Où |
|---|---|---|---|
| 1 | « C'est fait », sur une impression | aval explicite avant le code ; un test est une commande dont la sortie a été vue | `01` |
| 2 | L'agent continue quand il devrait s'arrêter | cinq `HALT` nommés ; des hooks bloquent les commandes dangereuses | `01`, `08` |
| 3 | Un plan vague, plein de « TBD » | un PDR écrit avant le code, à critères vérifiables par commande | `04` |
| 4 | « Fait à 90 % » | une clôture qui confronte la spec au diff ; revue adversariale ; aucune dette sans « maison » | `03` |
| 5 | Le fil perdu à la compaction ou entre deux sessions | mémoire à trois horizons ; point de reprise écrit par un hook avant chaque compaction | `01`, `13`, `08` |
| 6 | La même erreur, trois sprints plus tard | trois occurrences en cinq sprints → proposition de règle ou de hook | `retrospective` |
| 7 | Un `CLAUDE.md` qui enfle à chaque incident | budget à cliquet, qui ne monte que sur décision : de 499 à 327 lignes | `sdlc-validate.sh` |
| 8 | Chaque projet réinvente ses garde-fous | un modèle versionné, aligné projet par projet sans écraser le réglage local | `sdlc-sync` |
| 9 | Des règles que rien ne vérifie | le modèle testé comme du code : un cas rouge par contrôle, bootstrap jetable | `tests/` |
| 10 | Une règle contournée sous pression | forme de la règle choisie d'après l'échec visé ; décisions tracées et réouvrables | `00-CONTEXT.md` §5 |

Les numéros `01`…`13` désignent les fichiers de `modele/templates/`. Le détail de chaque parade est sur le site, page « Les dix mécanismes » (`docs/pages/concepts.md`).

---

## Trois boucles

| Boucle | Rythme | Circuit | Ce qu'elle évite |
|---|---|---|---|
| Sprint | quelques heures | PDR → analyse → aval → code → test → `/wrap-up` | un « fait » sans preuve |
| Projet | tous les ~5 sprints | `/wrap-up` → `docs/LESSONS_LEARNED.md` → `/retrospective` → règle ou hook | la même erreur deux fois |
| Modèle | à chaque version | `docs/REMONTEE_SDLC.md` des projets → décision dans ce dépôt → `/sdlc-sync` | que chaque projet réapprenne seul |

La troisième boucle fait de ce dépôt un méta-projet : il ne livre pas d'application, il équipe des projets cibles et récupère ce qu'ils apprennent.

---

## Deux dépôts : les patterns ici, les méthodes dans `skills`

| | Ce dépôt : les patterns | [`laurentGELY/skills`](https://github.com/laurentGELY/skills) : les méthodes |
|---|---|---|
| Contient | le cycle et ses règles : gabarits que chaque projet adapte (`modele/templates/`), skills qui font tourner le cycle (`modele/skills/`) | des savoir-faire autonomes, par exemple `/epure` (retirer les tics d'écriture d'IA d'un texte ou d'une interface) |
| Répond à | quand agir, à quel seuil, avec quelle obligation | comment faire |
| Dépend du modèle | oui : `/wrap-up` ou `/retrospective` lisent des sections nommées de `CLAUDE.md`, `STANDARDS.md`, `docs/ROADMAP.md` | non : aucun fichier du modèle lu, fonctionne dans n'importe quel dépôt |
| S'installe par | `sdlc-init.sh`, puis `/sdlc-sync` | la marketplace Claude Code, ou la copie d'un dossier |
| Version | celle du modèle (`v2.0+SDLC-…`) | une par skill (tag `epure-1.2.0`) |

**Pourquoi deux dépôts.** La frontière suit le couplage : ce qui change ensemble vit et se teste ensemble. Un skill du modèle lit les fichiers du projet par leurs sections : il évolue avec les gabarits, il reste ici. Un skill autonome a ses propres utilisateurs, versions et décisions : ici, il mêlerait son cycle à celui du modèle et s'installerait avec un modèle dont il n'a pas besoin. Un skill qui se met à lire un fichier du modèle change donc de dépôt (`M-ARCH-12`). Le dépôt `skills` est lui-même gouverné par ce modèle, et ses remontées reviennent ici.

**Classer un nouvel élément** : faut-il le modifier pour qu'il marche dans un projet ? Gabarit (`modele/templates/`). Sinon, marche-t-il sans le modèle ? Skill autonome (`skills`). Sinon, skill du modèle (`modele/skills/`).

---

## Essayer

```bash
# Le modèle complet, dans un nouveau projet (git init déjà fait)
git clone https://github.com/laurentGELY/SDLC.git /chemin/vers/sdlc-toolkit
bash /chemin/vers/sdlc-toolkit/sdlc-init.sh "Nom du projet"
# Puis, dans Claude Code : Sprint 0 selon 06-PDR-bootstrap.md
# (prompt exact : docs/MODE-OPERATOIRE.html §Initialiser)

# Projet existant : version du modèle déjà appliquée ?
cat CLAUDE.md Claude.md STANDARDS.md 2>/dev/null | grep "SDLC version" || echo "ABSENT"
# ABSENT ou version antérieure → /sdlc-sync dans Claude Code
```

Une méthode seule, sans le modèle : dans Claude Code, `/plugin marketplace add laurentGELY/skills`, `/plugin install epure@skills`, puis `/epure:epure`.

**Ce que reçoit un projet** : `CLAUDE.md` et `STANDARDS.md` à adapter ; les skills `/wrap-up`, `/retrospective`, `/reprise`, `/diagnostic`, `/help`, `/sdlc-sync` ; les hooks `pre-tool-bash.sh` et `pre-compact.sh` ; le gabarit de PDR, la spec, la ROADMAP et les journaux (`DECISIONS`, `LESSONS_LEARNED`, `REMONTEE_SDLC`, `DIAGNOSTIC_CMDS`, `CHANGELOG`). Côté Claude.ai : `docs/CLAUDE_PROJECT.md`, la liste des fichiers à synchroniser. Table complète : `06-PDR-bootstrap.md`.

---

## D'où viennent les idées

Le modèle se compare à d'autres harnais (`docs/AUDIT-EXTERNE-*.md`, `specs/Sprints/ANALYSE-BMAD*.md`) et n'importe que ce qui tient : les `HALT`, le verdict d'aval et la revue adversariale viennent de BMad ; les critères en états observables et la graduation des leçons, de GSD ; la liste « pas de placeholders » et la forme de la règle selon l'échec, de Superpowers. Face au framework comparé, les audits relèvent ce qui est propre au modèle : la séparation des deux surfaces, la boucle d'apprentissage par projet et ses remontées, la synchronisation qui préserve le réglage local, la mémoire annotée, les gardes par hooks, le registre de décisions. `/reprise`, la maison des dettes et la garde `pkill -f` viennent d'un projet du modèle, Job search.

**Limites.** Écrit pour Claude Code, en français. Le harnais demande des décisions humaines : il ne rend pas l'agent autonome. Les hooks reconnaissent des formes de commandes, pas toutes : un filet, pas un confinement (sandbox : `08` §4). Le PDR passe de Claude.ai à Claude Code par vous, et les remontées d'un dépôt à l'autre à la main.

---

## Faire évoluer le modèle

Lire les invariants (`00-CONTEXT.md` §3), modifier, consigner la décision dans `07-DECISIONS-SDLC.md`, puis tout passer au vert. Checklist complète : `00-CONTEXT.md` §4. Un projet ne passe à la nouvelle version que par un `/sdlc-sync` décidé au cas par cas.

```bash
bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh && bash tests/sdlc-init-test.sh
```

```
sdlc-toolkit/
├── 00-CONTEXT.md · 06-PDR-bootstrap.md · 07-DECISIONS-SDLC.md · 12-audit-externe-TEMPLATE.md
├── modele/templates/ · modele/skills/     # ce que reçoivent les projets (M-ARCH-12)
├── sdlc-init.sh · sdlc-validate.sh · sdlc-delta.sh · sdlc-project-check.sh · sdlc-token-usage.sh
├── tests/                                 # suites du validateur et du bootstrap
├── CLAUDE.md · STANDARDS.md · CHANGELOG.md · .claude/ · specs/   # le modèle appliqué à ce dépôt
└── docs/                                  # site, audits externes, SPEC.html, MODE-OPERATOIRE.html
```

**Documentation** : site `docs/` (GitHub Pages ; en local `cd docs && python3 -m http.server 8000`) · `docs/SPEC.html` et `docs/MODE-OPERATOIRE.html`, à ouvrir dans un navigateur · historique des versions : `CHANGELOG.md`, résumé dans `docs/pages/versions.md`.
~~~~

### Texte B — `docs/pages/intro.md` (fichier entier)

~~~~markdown
# SDLC Toolkit

**On pilote dans Claude.ai, on exécute et on prouve dans Claude Code, et chaque incident peut devenir une règle.**

Pour mener des projets avec Claude Code sur la durée (plusieurs sprints, plusieurs projets) avec des preuves plutôt que des promesses. Markdown et bash, sans autre dépendance.

---

## La méthode

```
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
~~~~

### Texte C — `docs/pages/deux-surfaces.md` (fichier entier)

~~~~markdown
# Deux surfaces : piloter dans Claude.ai, exécuter dans Claude Code

Chaque projet du modèle a deux lieux de travail, qui n'ont pas le même rapport à la vérité (décision `M-SCOPE-04`). Un projet Claude.ai sert à piloter : décider quoi faire et pourquoi, écrire le PDR. Claude Code, dans le dépôt, exécute ce PDR et prouve le résultat.

---

## La ligne de partage

```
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
~~~~

### Texte D — `docs/pages/concepts.md` (nouveau fichier)

~~~~markdown
# Les dix mécanismes

Classés par importance : les cinq premiers jouent dans chaque sprint, les deux suivants d'un sprint à l'autre, les trois derniers sur le modèle lui-même. Ils s'appliquent côté Claude Code ; la répartition du travail avec Claude.ai est décrite dans [Deux surfaces](#deux-surfaces). Les numéros `01`…`13` désignent les fichiers de `modele/templates/`.

---

## 1. Pas de conclusion sans preuve

Chaque session suit le même contrat, écrit dans `CLAUDE.md` : analyse à partir du code réel, demande d'aval, code, test, clôture. Sans aval explicite, l'agent s'arrête après l'analyse. La demande d'aval donne un niveau de confiance et un verdict `PASS / CONCERNS / FAIL` ; un `FAIL` renvoie à l'analyse au lieu de demander l'aval.

Un plan de test sans commande exacte est invalide : « vérifier que X fonctionne » n'est pas un test. Un test ne passe au vert que si sa sortie a été vue dans la session ; un souvenir, une supposition ou une inférence ne valent pas vérification. L'exigence vaut aussi pour les faits : la description de l'utilisateur est une hypothèse à vérifier, et tout total écrit dans un livrable est relancé par sa commande au moment de l'écrire.

Le flux varie selon le travail (évolution, bug, tuning, revue) ; une correction qui tient en une phrase et moins de deux minutes, hors module partagé, se passe de PDR.

*Où :* `01` §Règles absolues, §Analyse, §Test · invariant INV-1 · voir [le cycle de sprint](#cycle-sprint).

## 2. Des arrêts nommés, des gardes mécaniques

Cinq conditions `HALT` arrêtent l'agent pendant son raisonnement et le renvoient à l'humain : dépendance absente du PDR, même échec trois fois sans diagnostic, hypothèse du PDR contredite par le code, périmètre dépassé, `timeout` atteint. Les hooks agissent à un autre moment : ils bloquent une commande avant qu'elle s'exécute. Le gabarit bloque par défaut la poussée forcée, `rm -rf` sur un dossier critique et `pkill -f` à motif non ancré. Ses autres règles sont livrées désactivées (`[ACTIVER si…]`) et ne s'activent que sur une contrainte réelle du projet, chacune avec sa décision `D-HOOK-NN`.

Le gabarit documente aussi ce qu'on apprend à ses dépens : `exit 1` ne bloque pas, seul `exit 2` bloque ; un hook bloquant se teste dans un répertoire isolé, jamais sur l'état de la session en cours ; les règles de documentation détectables vont dans un hook `pre-commit` ; le confinement réel passe par la sandbox du système.

*Où :* `01` §Règles absolues · `08-hooks-TEMPLATE.md` · voir [Garde-fous](#garde-fous) et [Hooks](#hooks).

## 3. Un PDR écrit avant le code

Chaque sprint part d'un PDR (spec de sprint) au même gabarit, le plus souvent rédigé côté Claude.ai : type, taille (`XS` < 1 h · `S` < 3 h · `M` < 1 jour · `L` au-delà), risque, modèle exécutant ; portée incluse et exclue ; option retenue et alternatives écartées ; critères d'acceptation exprimés en états observables, chacun vérifiable par commande. Les formulations qui trahissent un plan inachevé (« TBD », « gérer les cas limites », « similaire à la tâche N ») sont listées et cherchées par `grep`. Avant la première ligne de code, Claude Code écrit la spec dans le dépôt, ouvre sa mémoire de sprint et rédige son plan de développement dans la spec.

La taille dose la cérémonie : pre-mortem à partir de `M`, revue adversariale à la clôture pour `M` et `L`, signaux de dégradation et grille succès/échec pour `L` seulement.

*Où :* `04-sprint-PDR-TEMPLATE.md` · `01` §Démarrage de session (étapes 4a à 4e).

## 4. Une clôture qui confronte la spec au diff

`/wrap-up` clôt le sprint avec une seule question de fond, la rétrospective ; le reste s'exécute et se rapporte. Le bilan part de la mémoire du sprint et de `git diff`, et chaque ligne dit sa source (`[✓ git]` ou `[~ chat]`). Le verdict `ATTEINT / PARTIEL / NON ATTEINT` cite au moins un critère d'acceptation et son état dans le diff : « fait à 90 % » sans critère coché n'est pas atteint.

Pour un sprint `M` ou `L`, une revue adversariale relit le diff en trois couches : une passe à l'aveugle, confiée à un sous-agent qui ne reçoit que le diff ; une passe avec tout le contexte du projet ; un audit d'acceptation si un module partagé est touché. Un constat qui demande une décision humaine bloque le commit.

Chaque dette constatée doit avoir une maison : une garde automatique qui échouera si le risque se réalise, sinon une action datée dans `.claude/reprise.md`, sinon une ligne de ROADMAP avec un déclencheur et un observateur nommé. Une dette sans maison bloque la clôture.

*Où :* `03-wrap-up-SKILL-TEMPLATE.md` · voir [/wrap-up](#skill-wrapup).

## 5. Une mémoire à trois horizons

| Fichier | Horizon | Contenu |
|---|---|---|
| `.claude/sprint-memory.md` | le sprint | journal typé (`ANALYSE`, `DÉCISION`, `TEST`, `QUESTION`, `PIVOT`, `BLOQUANT`, `CHECKPOINT`) ; une analyse porte son niveau de confiance, une décision sa condition de validité et son coût si elle se révèle fausse |
| `docs/SESSION_BRIDGE.md` | d'une session à l'autre | contexte du dernier sprint clos ; seule la section active est lue au démarrage |
| `.claude/reprise.md` | plusieurs sprints | ce qui reste à faire pour chaque sprint ouvert, avec ses déclencheurs ; un seul fichier pour le dépôt, worktrees compris |

Avant toute compaction, un hook `PreCompact` écrit un `CHECKPOINT` dans la mémoire du sprint : la reprise suit alors le même chemin qu'après un crash. `/reprise` traite d'abord les actions en cours, vérifie les déclencheurs et propose le plan du jour sans rien exécuter avant validation.

*Où :* `01` §Mémoire de sprint · `13-reprise-SKILL-TEMPLATE.md` · `08` §PreCompact.

## 6. Un projet qui apprend

Chaque `/wrap-up` ajoute une entrée à `docs/LESSONS_LEARNED.md` et peut marquer une action risquée `[HOOK_CANDIDATE]`, avec la ligne bash qui l'aurait bloquée. Tous les cinq sprints environ, ou après un incident, `/retrospective` compte les récurrences : un pattern vu trois fois dans les cinq derniers sprints est proposé à la promotion (règle de `CLAUDE.md`, standard, hook ou règle documentée), et deux `HOOK_CANDIDATE` identiques font proposer le hook. Pour une commande dangereuse, la garde passe avant la règle écrite.

La rétrospective relit aussi les décisions dont la condition de validité n'est plus vraie, et cinq signaux d'alerte (run réel absent ou défaillant, code hérité inutilisable, LLM ou infrastructure qui s'écartent de la spec en conditions réelles, décision renversée deux fois dans un sprint, action sans déclencheur depuis plus de deux sprints) imposent une replanification avant le sprint suivant. L'humain décide de chaque promotion.

*Où :* `modele/skills/retrospective/SKILL.md` · `03` Étapes 1 et 2 · invariant INV-4 · voir [la boucle de rétroaction](#boucle).

## 7. Un budget de contexte à cliquet

`CLAUDE.md` est chargé à chaque session : chaque ligne se paie partout. Celui que produit le bootstrap a un budget en lignes et en octets, contrôlé à chaque validation ; le baisser est libre, le relever exige une décision au registre. Au plafond, une règle ajoutée en retire ou en déplace une autre de même taille. Un audit d'élagage a inventorié les règles livrées une à une (`R-NN`) ; le fichier est passé de 499 lignes (ELAG-1) à 327 (SDLC-34).

En session, les fichiers du handoff se chargent tout de suite ou après un `grep` qui confirme leur pertinence ; un gros fichier se lit par son index ; au-delà de cinq fichiers ou d'environ 10 000 tokens, la lecture part chez un sous-agent qui rend un résumé. `sdlc-token-usage.sh` mesure la consommation réelle depuis les transcriptions de Claude Code et la répartit par sprint.

*Où :* `sdlc-validate.sh` (contrôle C11) · `specs/Sprints/AUDIT-ELAGAGE-1.md` · `01` §Tokens · invariant INV-3 · voir [Contexte chirurgical](#contexte).

## 8. Un modèle partagé, le réglage local préservé

`sdlc-init.sh` installe le harnais dans un projet cible ; `/sdlc-sync` l'aligne ensuite sur chaque nouvelle version, section par section : ajouter ce qui est universel, ajouter ce qui est conditionnel si la contrainte existe dans le projet, migrer si le bénéfice est net, laisser intact le réglage local, signaler ce qui mérite de remonter. Rien ne s'applique sans aval ; l'alignement laisse une entrée `D-SYNC-NN` et un marqueur de version.

En sens inverse, chaque projet tient une file `docs/REMONTEE_SDLC.md`. Le dépôt SDLC tranche chaque remontée (adoptée, adaptée ou rejetée) dans `07-DECISIONS-SDLC.md` et renvoie un bilan au projet. Plusieurs mécanismes de cette page sont arrivés par ce chemin depuis Job search, un projet du modèle : `/reprise`, la maison des dettes, la garde `pkill -f`, l'idée d'un plafond pour `CLAUDE.md`.

*Où :* `modele/skills/sdlc-sync/SKILL.md` · `sdlc-delta.sh` · `07-DECISIONS-SDLC.md` §Tableau de compatibilité · voir [/sdlc-sync](#skill-autres).

## 9. Un harnais testé comme du code

`sdlc-validate.sh` contrôle la cohérence du modèle : versions alignées, en-têtes de version des templates, aucun marqueur d'adaptation oublié, parité entre templates et skills installés, schéma JSON des hooks, carte des fichiers, unicité des identifiants, syntaxe des scripts, site et livrables HTML à jour, budget du `CLAUDE.md`, statut des specs. Chaque contrôle cite en commentaire l'incident qui l'a motivé, ou se déclare préventif, et affiche son correctif quand il échoue. `tests/sdlc-validate-test.sh` injecte un défaut par contrôle dans une copie du dépôt et vérifie qu'il échoue.

`tests/sdlc-init-test.sh` bootstrappe un projet jetable et vérifie par comportement ce que la prose promet : `CLAUDE.md` sous le nom que Claude Code charge, un hook qui bloque réellement une poussée forcée, des skills avec leur en-tête de déclenchement. Ce test existe parce qu'un audit a trouvé qu'un projet fraîchement bootstrappé recevait un `Claude.md` que Claude Code ne charge pas sous Linux et un hook inopérant, et qu'un projet réel avait un hook inerte depuis deux mois. Les trois suites tournent à chaque `/wrap-up` du dépôt SDLC, qui applique le modèle à lui-même.

*Où :* `sdlc-validate.sh` · `tests/` · décision `M-ARCH-10`.

## 10. Des règles écrites pour tenir

La forme d'une règle se choisit d'après l'échec qu'elle vise : règle absolue doublée d'une garde quand l'agent la viole sciemment sous pression ; recette positive quand la sortie a la mauvaise forme ; champ obligatoire du gabarit quand un élément est omis ; condition sur un prédicat observable quand le comportement dépend du contexte. Pas de clause « sauf si ça compte ». La description d'un skill dit quand s'en servir, jamais comment : un résumé des étapes en tête deviendrait un raccourci que l'agent suivrait à la place du corps.

Chaque décision sur le modèle entre au registre `M-XXXX-NN` avec ce qui est retenu, ce qui est écarté et pourquoi ; les entrées récentes nomment aussi le déclencheur qui la rouvrirait. Quand le modèle exécutant change, la rétrospective demande un nouvel audit des prompts.

*Où :* `00-CONTEXT.md` §5 · `07-DECISIONS-SDLC.md` · voir [Registre des décisions](#decisions).
~~~~

### Texte E1 — `07-DECISIONS-SDLC.md`, sous `M-SCOPE-04` : après le paragraphe « M-SCOPE-02 inchangé », avant le `---`

~~~~markdown
→ Mise à jour [date du sprint] (Sprint SDLC-41) : la séparation vaut à chaque sprint, pas seulement en amont.
Pratique déjà outillée : PDR rédigés dans un projet Claude.ai puis transmis à Claude Code (`CLAUDE.md` §Rôle
de ce dépôt ; `01` §Démarrage, étape 4a), PDR d'alignement construits dans Claude.ai (`M-PROC-25`), chemins
régénérés avant rédaction (`M-PROC-62`), retour par `/wrap-up` Étape 6 et `docs/CLAUDE_PROJECT.md`. Le README
et `docs/pages/deux-surfaces.md` la présentent comme le cadre du modèle : Claude.ai pilote, Claude Code exécute
et prouve, l'humain tient la charnière. Inchangés : la phase amont (`10`) reste optionnelle (`M-SCOPE-02`), le
toolkit reste un méta-framework de gouvernance de sprint et non un outil de gestion de produit, aucun marqueur
de provenance n'est ajouté.
~~~~

### Texte E2 — `07-DECISIONS-SDLC.md`, en fin de registre (après E4), précédé d'une ligne `---`

~~~~markdown
## M-PROC-63 · Historique des versions dans `CHANGELOG.md` et `docs/pages/versions.md`, plus dans le README · v2.0+SDLC-41 · [date du sprint]

**Contexte :** le README portait un §Historique des versions qui recopiait `CHANGELOG.md` et
`docs/pages/versions.md` (trois copies du même fait, contre `M-PROC-58`) ; `00-CONTEXT.md` §4 en imposait la
mise à jour à chaque sprint. SDLC-41 réécrit le README pour qu'il présente le modèle en peu de place.

**Retenu :** le README ne porte plus d'historique et renvoie à `CHANGELOG.md` (journal complet) et à
`docs/pages/versions.md` (résumé public, contrôlé par C9). La ligne `**Version courante : …**` reste : elle est
lue par `sdlc-init.sh`, `sdlc-delta.sh`, C1, C9, C10 et les deux suites de tests. `00-CONTEXT.md` §4,
`docs/pages/decisions.md` et `docs/MODE-OPERATOIRE.html` (étape 5) sont alignés.

**Écarté :**
- **Garder l'historique replié (`<details>`)** — écarté : une copie de plus à tenir à chaque sprint, que rien ne contrôle.
- **Supprimer `docs/pages/versions.md`** — écarté : page du site public, écrite pour un lecteur externe, contrôlée par C9.

**Raison :** un fait, une source ; le README présente le modèle, le CHANGELOG en garde l'histoire.

**Impact fichiers :** `README.md`, `00-CONTEXT.md` v2.2, `docs/pages/decisions.md`, `docs/MODE-OPERATOIRE.html`.

**Déclencheur de réouverture :** un contrôle ou un script qui aurait besoin de l'historique dans le README, ou
une remontée signalant qu'un lecteur ne trouve pas l'historique depuis le README.
~~~~

### Texte E3 — `07-DECISIONS-SDLC.md`, tableau de compatibilité, après la ligne `| M-ARCH-12 |`

~~~~markdown
| M-PROC-63 | Historique des versions dans `CHANGELOG.md` et `docs/pages/versions.md` ; README sans historique | ✓ projet SDLC uniquement | — |
~~~~

### Texte E4 — `07-DECISIONS-SDLC.md`, sous `M-ARCH-12` : après sa ligne « Déclencheur de réouverture », séparé par une ligne vide

~~~~markdown
→ Mise à jour [date du sprint] (Sprint SDLC-41) : le README présente la frontière en ces termes. Ce dépôt porte
les patterns : gabarits et skills du modèle, qui disent quand agir, à quel seuil, avec quelle obligation. Le
dépôt `skills` porte les méthodes : des savoir-faire autonomes, qui disent comment faire. Même critère de
couplage, même règle de classement ; le rangement ne change pas. Le renvoi d'une règle du modèle vers un skill
autonome (catalogue des skills autonomes) reste à décider : SDLC-38.
~~~~

### Texte F1 — `specs/SPEC.md` §Vue d'ensemble : remplace le premier paragraphe (« Le SDLC toolkit est un modèle… règle permanente. »)

~~~~markdown
Le SDLC toolkit est un modèle de gouvernance reproductible pour projets
pilotés par Claude Code : des templates et des skills (`modele/templates/`,
`modele/skills/`) qui, une fois installés dans un projet cible, lui donnent
des règles permanentes d'exécution, des skills de clôture, de rétrospective,
de reprise et de synchronisation, et une boucle de rétroaction terrain → règle
permanente.
~~~~

### Texte F2 — `specs/SPEC.md` §Vue d'ensemble : remplace le bloc « **Découpage à deux surfaces** … `§Dépendances vérifiées`). »

~~~~markdown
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
~~~~

### Texte G — `docs/pages/versions.md`, après la ligne `| **+SDLC-37** |`

~~~~markdown
| **+SDLC-41** | Le README présente la méthode (on pilote dans Claude.ai, on exécute et on prouve dans Claude Code), les dix dérives que le harnais corrige, trois boucles, et la frontière entre ce dépôt (les patterns) et le dépôt `skills` (les méthodes). Le détail passe sur ce site (page « Les dix mécanismes ») ; l'historique ne vit plus que dans le CHANGELOG et sur cette page |
~~~~

### Texte H1 — `docs/ROADMAP.md` §Next, après la ligne `SDLC-40`

~~~~markdown
| Fix — `sdlc-delta.sh` lit son propre répertoire (comme `sdlc-init.sh`) au lieu de `$HOME/Downloads/Sandbox/SDLC` (l. 11) : ailleurs, la version cible vaut `INCONNU` et le cas « projet à jour » de `tests/sdlc-init-test.sh` échoue | Fix | XS | — | — | Exécutable directement · observé par : revue du README dans le projet Claude.ai SDLC, 13/12/2026 |
~~~~

### Texte H2 — `docs/ROADMAP.md` §Later, avant la ligne `P-08`

~~~~markdown
| Étude — gabarit d'instructions du projet Claude.ai de pilotage d'un projet cible : rôle de la surface, chemins régénérés (`M-PROC-62` est propre à SDLC), vérification groupée de `10`, rédaction au format `04` · constat SDLC-41 : côté Claude.ai, un projet cible n'a que `10` (avant le Sprint 0) et `docs/CLAUDE_PROJECT.md` (liste de synchronisation) | Spike | S | — | — | Un PDR rédigé dans le projet Claude.ai d'un projet cible, avec un chemin ou un identifiant faux relevé en 4d · observé par : /retrospective du projet | — |
~~~~

### Textes I — remplacements ponctuels (avant → après)

**I1 — `docs/nav.json`**, groupe « Concepts clés » : la ligne
`{ "id": "deux-surfaces", "title": "Amont / aval : deux surfaces" },`
devient les deux lignes
`{ "id": "deux-surfaces", "title": "Deux surfaces : piloter / exécuter" },`
`{ "id": "concepts", "title": "Les dix mécanismes" },`
(même indentation).

**I2 — pages du site** (début de ligne ou passage avant → après) :

~~~~text
docs/pages/modules.md
  | `03-wrap-up` | `02` (DoD), `09` (index patterns) |
→ | `03-wrap-up` | `02` (DoD), `retrospective` (index patterns) |
  | `04b-sdlc-sync` |
→ | `modele/skills/sdlc-sync` |
  | `09-retrospective` |
→ | `modele/skills/retrospective` |
  | `11-help` |
→ | `modele/skills/help` |

docs/pages/flux.md
  `09-retrospective` (étapes 1-6, dont 2b)
→ `retrospective` (alors `09` ; étapes 1-6, dont 2b)

docs/pages/decisions.md
  - [ ] `§Historique des versions` du README est à jour ;
→ - [ ] `CHANGELOG.md` et `docs/pages/versions.md` sont à jour (le README ne porte plus d'historique, `M-PROC-63`) ;
~~~~

**I3 — `00-CONTEXT.md`** : titre `· v2.1` → `· v2.2` ; dans §4, la ligne
`` - [ ] `§Historique des versions` dans `README.md` mis à jour ``
devient
`` - [ ] Ligne `Version courante` de `README.md` mise à jour ; l'historique vit dans `CHANGELOG.md` et `docs/pages/versions.md` (`M-PROC-63`) ``

**I4 — `docs/MODE-OPERATOIRE.html`**, étape 5 : la phrase
`Dans <code>README.md</code> : ligne <code>Version courante</code> et <code>§Historique des versions</code>.`
devient
`Dans <code>README.md</code> : ligne <code>Version courante</code> (l'historique vit dans <code>CHANGELOG.md</code> et <code>docs/pages/versions.md</code>, <code>M-PROC-63</code>).`
Marqueur `<!-- SDLC version : … -->` de ce fichier et de `docs/SPEC.html` : `v2.0+SDLC-41 · aligné le [date du sprint]`.

### Texte J — réglages GitHub du dépôt (humain, après le push : ⚙ à côté de « About »)

~~~~text
Description : Harnais de gouvernance pour Claude Code : piloter dans Claude.ai, exécuter et prouver dans Claude Code, transformer chaque incident en règle.
Site web : URL GitHub Pages du dépôt, si la publication de docs/ est active (Settings ▸ Pages)
Topics : claude-code, claude, ai-agents, agentic-coding, harness-engineering, sdlc, governance, llm
~~~~

---

## Option retenue — alternatives écartées

**Retenue :** un README court, construit pour le premier écran GitHub : une phrase d'accroche ; la méthode en diagramme de séquence (Claude.ai, vous, Claude Code, dépôt git) ; un tableau « dérive → parade » qui classe les dix mécanismes par importance ; les trois boucles en tableau ; la frontière avec le dépôt `skills` ; l'essai en quelques commandes, y compris un skill seul. Le détail passe sur une page du site.

**Écartées :**
- **README long, un paragraphe par mécanisme** (brouillon du 13/12, 360 lignes) : trop long pour une première lecture ; son contenu devient `concepts.md`.
- **Schéma de flux à deux sous-graphes pour la méthode** (première version de ce PDR) : lisible, mais il ne montre ni l'ordre des échanges ni le rôle de l'humain ; le diagramme de séquence montre les deux.
- **Liste des dix mécanismes** (première version) : elle nomme la solution avant le problème ; le tableau « dérive → parade » se lit d'un coup d'œil.
- **Un seul schéma pour surfaces et boucles**, **un schéma des trois boucles**, **le schéma du méta-projet en plus** : essayés en conception, illisibles ou redondants au rendu ; le tableau des boucles suffit.
- **Refonte du site par mécanisme** (cinq pages nouvelles, trois fusions) : taille L pour un gain faible tant qu'une page suffit.
- **Historique replié dans le README** : voir `M-PROC-63`.

**Sacrifices délibérés :** le README ne détaille plus chaque mécanisme ; le lecteur suit le lien vers le site ou lit `docs/pages/concepts.md` sur GitHub.

---

## Contraintes techniques / produit

- La ligne `**Version courante : v2.0+SDLC-41** · Licence MIT` reste seule sur sa ligne, en début de ligne, hors citation : `sdlc-delta.sh` la cherche par `^\*\*Version courante` ; `sdlc-init.sh`, C1, C9, C10 et `tests/` par `Version courante : `.
- Dans le README, `[→ ADAPTER]` reste en code en ligne (C3).
- Le diagramme Mermaid du texte A reste tel quel, directive `%%{init: …}%%` comprise (elle retire la répétition des acteurs en bas du diagramme ; rendu vérifié en conception avec mermaid 11).
- Pages du site : schémas en ASCII dans un bloc de code ; le site ne charge pas Mermaid.
- Les textes décrivent l'existant, aucune règle ne change. Une phrase que le dépôt contredit en 4c se corrige dans le texte, jamais dans le dépôt, et se note en §Corrections.

**Interdit :**
- Modifier un template, un skill, un script ou un test.
- Réécrire une entrée existante de `07-DECISIONS-SDLC.md` ou de `CHANGELOG.md` (E1 et E4 s'ajoutent sous `M-SCOPE-04` et `M-ARCH-12`).
- Reformater `docs/nav.json` : seules les deux lignes de I1 changent.

---

## Dépendances

**Inputs requis :**
- [x] `main` à jour, arbre propre (`git status --short` vide), commit de départ noté
- [x] État de référence : `bash sdlc-validate.sh` 12/12, `bash tests/sdlc-validate-test.sh` vert, `bash tests/sdlc-init-test.sh` vert [HYPOTHÈSE : hors du chemin `$HOME/Downloads/Sandbox/SDLC`, `tests/sdlc-init-test.sh` donne 79/80 (cas « projet à jour » : `sdlc-delta.sh` l. 11 lit ce chemin en dur) ; sur le poste habituel, 80/80. Vérifier : `ls -d ~/Downloads/Sandbox/SDLC` puis lancer la suite]
- [x] `SDLC-41` libre [HYPOTHÈSE : SDLC-38 à 40 sont réservés en §Next et aucun sprint n'a été ouvert depuis `e20f218`. Vérifier : `ls specs/Sprints | grep -oE 'SDLC-[0-9]+' | sort -t- -k2n | tail -1` et `grep -ohE 'SDLC-[0-9]+' docs/ROADMAP.md CHANGELOG.md | sort -t- -k2n | tail -1`. Si 41 est pris, prendre le suivant et remplacer `SDLC-41` dans ce PDR et ses textes]
- [x] `M-PROC-63` libre [HYPOTHÈSE. Vérifier : `grep -oE "^## M-PROC-[0-9]+" 07-DECISIONS-SDLC.md | sort -t- -k3n | tail -1` → `M-PROC-62`]

*(Exécution à blanc en conception, sur un clone de `e20f218` : textes appliqués, `bash sdlc-validate.sh` 12/12, `tests/sdlc-validate-test.sh` 39/39, `tests/sdlc-init-test.sh` 80/80 avec le chemin du poste habituel, tous les critères ci-dessous verts.)*

**Outputs produits :**
- [x] README et site qui présentent le cadre et les mécanismes
- [x] `M-PROC-63`, mises à jour de `M-SCOPE-04` et de `M-ARCH-12`
- [x] ROADMAP : Fix `sdlc-delta.sh` en §Next, étude du gabarit Claude.ai de pilotage en §Later

**Règle :** avant de démarrer, vérifier que tous les inputs requis cochés existent et sont dans l'état attendu.
Si un input manque ou a changé → signaler comme BLOQUANT avant toute analyse.

---

## Critères d'acceptation

- [x] `grep -c '^\*\*Version courante : v2.0+SDLC-41\*\* · Licence MIT$' README.md` → `1`
- [x] README : `grep -c '^## ' README.md` → `7` ; `grep -c 'sequenceDiagram' README.md` → `1` ; `grep -cE '^\| ([0-9]|10) \|' README.md` → `10` ; `grep -c '^## Deux dépôts' README.md` → `1` ; `grep -c 'https://github.com/laurentGELY/skills' README.md` → `1` ; `grep -c '^## Historique des versions' README.md` → `0` ; `wc -l < README.md` ≤ 140
- [x] `grep -c '^## [0-9]*\. ' docs/pages/concepts.md` → `10`
- [x] `python3 -c "import json;n=json.load(open('docs/nav.json'));print([i['id'] for g in n['groups'] for i in g['items']].count('concepts'))"` → `1` ; `git diff --stat docs/nav.json` → 2 insertions, 1 suppression
- [x] Liens internes des trois pages réécrites : la commande ci-dessous n'affiche que `liens cassés: []`
  ```bash
  python3 -c "
  import json,re
  ids={i['id'] for g in json.load(open('docs/nav.json'))['groups'] for i in g['items']}
  print('liens cassés:', [(f,l) for f in ['intro','deux-surfaces','concepts'] for l in re.findall(r'\]\(#([^)]+)\)', open('docs/pages/'+f+'.md',encoding='utf-8').read()) if l not in ids])"
  ```
- [x] `grep -c 'v2\.0+SDLC-3' docs/pages/intro.md` → `0` ; `grep -nE '04b-sdlc-sync|09-retrospective|11-help' docs/pages/*.md | grep -v versions.md` → vide
- [x] `grep -c '^## M-PROC-63 ' 07-DECISIONS-SDLC.md` → `1` ; `grep -c '^| M-PROC-63 |' 07-DECISIONS-SDLC.md` → `1` ; `grep -c 'Mise à jour .* (Sprint SDLC-41)' 07-DECISIONS-SDLC.md` → `2` (sous `M-SCOPE-04` et `M-ARCH-12`)
- [x] `grep -rn 'Historique des versions' 00-CONTEXT.md docs/pages/decisions.md docs/MODE-OPERATOIRE.html` → vide
- [x] `grep -c 'templates numérotés' specs/SPEC.md` → `0` ; `grep -c 'Claude.ai (piloter)' specs/SPEC.md` → `1`
- [x] `grep -c 'sdlc-delta.sh. lit son propre répertoire' docs/ROADMAP.md` → `1` ; `grep -c "gabarit d.instructions du projet Claude.ai de pilotage" docs/ROADMAP.md` → `1`
- [x] Bootstrap jetable : le `CLAUDE.md` produit porte `SDLC version : v2.0+SDLC-41` (vérifié par `tests/sdlc-init-test.sh`)
- ✅ Après push (critère humain, confirmé le 2026-12-13) : diagramme de séquence vu sur GitHub et « Sync now » fait, déclarés par l'utilisateur ; réglages du texte J relus par `gh api repos/laurentGELY/SDLC`. Le premier déploiement Pages de `502861d` servait 9 fichiers vides (code 200, 0 octet), page d'accueil blanche ; publication relancée (run 49192274537), fichiers servis identiques à `docs/`.
- [x] Tests niveau A : `bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh && bash tests/sdlc-init-test.sh` (79/80 accepté hors du poste habituel, voir §Dépendances)
- [x] CHANGELOG mis à jour

---

## Pas de placeholders

`sed '/^## Textes à intégrer/,/^## Option retenue/d' specs/Sprints/sprint-SDLC-41-readme-deux-surfaces.md | grep -En "TBD|à implémenter plus tard|gestion d'erreur appropriée|cas limites appropriés|similaire à la tâche"` → seule la ligne de ce paragraphe correspond. *(Les textes à intégrer citent ces formulations comme exemples de la règle : ils sont exclus par le `sed`.)*

---

## Risques

- **Ligne de version déplacée ou reformatée** (dans la citation, sans gras) : faible · casse `sdlc-delta.sh` et C1 sans erreur visible ailleurs ; parade : premier critère, bootstrap jetable.
- **Texte qui contredit le dépôt du jour** : moyen · les textes sont écrits sur `e20f218` ; un sprint fusionné entre-temps (SDLC-38, tri des remontées) peut en rendre une phrase fausse ; parade : re-mesures du Handoff.
- **Diagramme mal rendu par GitHub** : faible · si la directive `%%{init: …}%%` est ignorée, les acteurs se répètent en bas, sans gêne ; si le diagramme ne s'affiche pas, retirer la directive, puis en dernier recours le diagramme (le paragraphe qui le suit dit la même chose).
- **Lien vers le dépôt `skills`** : faible · dépôt public à ce jour ; le critère vérifie l'URL, l'humain vérifie le lien après push.
- **Lien interne cassé sur le site** : faible · commande des critères.

---

## Pre-mortem *(obligatoire pour taille M et L)*

> Si ce sprint échoue ou dépasse 2× l'estimation, la cause la plus probable est :

Des reformulations « pour coller au dépôt » faites pendant l'exécution, qui rallongent le README ou y réintroduisent une affirmation non vérifiée. Parade : textes repris tels quels ; chaque écart part d'une commande de re-mesure (Handoff) et se note en §Corrections avec sa sortie.

---
<!-- FIN PRD — La section Handoff est complétée par Claude Code en début de session -->

## Handoff Claude Code

> Ce PDR ne remplace pas `CLAUDE.md §Démarrage` — les 4 étapes (4a créer le
> fichier spec · 4b initialiser la mémoire sprint · 4c charger les fichiers ·
> 4d écrire le §Plan de développement) restent dues même si ce Handoff n'en
> détaille qu'une partie ci-dessous.

**Fichiers — chargement immédiat :**
- `CLAUDE.md`, `STANDARDS.md`, `docs/ROADMAP.md`, `README.md` (état actuel), `docs/nav.json`
- `07-DECISIONS-SDLC.md` : entrées `M-SCOPE-04`, `M-PROC-58`, `M-PROC-62`, `M-ARCH-12` et le tableau de compatibilité seulement
- Dépôt voisin `../skills` (lecture seule) : `README.md`, `.claude-plugin/marketplace.json`, `docs/DECISIONS.md` §D-ARCH-01

**Fichiers — chargement différé :**
- `docs/pages/{intro,deux-surfaces,modules,flux,decisions,versions}.md`, `specs/SPEC.md` §Vue d'ensemble, `00-CONTEXT.md` §4 : lire les passages remplacés
- `docs/MODE-OPERATOIRE.html`, `docs/SPEC.html` : `grep -n "SDLC version\|Historique des versions"` d'abord

**Données à collecter avant de coder** (chaque affirmation des textes A à D qui porte un chiffre ou un nom) :
- `grep -c '^- \*\*HALT-' modele/templates/01-Claude-md-TEMPLATE.md` → `5`
- `grep -c '^\[HH:MM\]' modele/templates/01-Claude-md-TEMPLATE.md` → `7` (types de la mémoire de sprint)
- `grep -n 'Taille :\*\*' modele/templates/04-sprint-PDR-TEMPLATE.md` → XS < 1h · S < 3h · M < 1 jour · L > 1 jour
- `grep -c '□ SD-' modele/skills/retrospective/SKILL.md` → `5` ; `grep -n 'Occurrences ≥ 3' modele/skills/retrospective/SKILL.md` (graduation)
- `grep -E '^BUDGET_(LIGNES|OCTETS)=' sdlc-validate.sh` → 327 lignes ; `grep -n '499' specs/Sprints/AUDIT-ELAGAGE-1.md | head -2` (mesure d'ELAG-1)
- `grep -n '# \[UNIVERSEL\]' modele/templates/08-hooks-TEMPLATE.md` → poussée forcée, `rm -rf`, `pkill -f` (blocages), `sudo` (avertissement) ; `grep -n 'exit 1  = NE bloque PAS' modele/templates/08-hooks-TEMPLATE.md`
- `grep -n '> 5 fichiers' modele/templates/01-Claude-md-TEMPLATE.md` (délégation sous-agent)
- Origines Job search : `awk '/^## M-HOOKS-09 /,/^\*\*Retenu/' 07-DECISIONS-SDLC.md | grep -c 'Job search'` → `1` (garde `pkill -f`) ; idem avec `M-PROC-56` → `1` (maison des dettes) ; `head -7 modele/templates/13-reprise-SKILL-TEMPLATE.md` (source de `/reprise`)
- Emprunts : `grep -n 'BMad' README.md` (lignes SDLC-07 à 09 de l'historique actuel, avant suppression) ; `grep -n '^## M-PROC-3[89]' 07-DECISIONS-SDLC.md` (GSD) ; `grep -n '^\*\*Source :\*\*' specs/Sprints/ANALYSE-SKILLS-ECOSYSTEM.md` pour E-06, E-09, E-13, E-14 (Superpowers) ; `grep -n 'superpowers/tests' CHANGELOG.md` (patron des tests)
- Apports propres selon les audits : `docs/AUDIT-EXTERNE-superpowers-vs-sdlc.md` §5, `docs/AUDIT-EXTERNE-gsd-vs-sdlc.md` §3.2, `docs/AUDIT-EXTERNE-gsd-lite-vs-sdlc.md` §4.2, `docs/AUDIT-EXTERNE-gstack-vs-sdlc.md` §3.3
- Fichiers reçus par un projet : bootstrap jetable, `find . -type f -not -path './.git/*' | sort`
- Section « Deux dépôts » : `grep -n 'plugin install epure@skills\|/epure:epure' ../skills/README.md` (installation et appel) ; `git -C ../skills tag -l 'epure-*'` (tag cité) ; `grep -h 'SDLC version' ../skills/CLAUDE.md` et `ls ../skills/docs/REMONTEE_SDLC.md` (dépôt gouverné par le modèle) ; `awk '/^## M-ARCH-12 /,/^\*\*Raison/' 07-DECISIONS-SDLC.md` (couplage ; déclencheur « un skill autonome qui lit un fichier SDLC ») [HYPOTHÈSE : `../skills` cloné à côté de ce dépôt ; sinon `git clone https://github.com/laurentGELY/skills ../skills`]

**Instructions spécifiques :**
- Ordre : lot 1 puis `bash sdlc-validate.sh` ; lot 2 puis commande des liens ; lot 3 puis les trois suites.
- `docs/nav.json` : remplacer une ligne, en ajouter une (I1), sans reformater.
- *Sous-agent* (`M-PROC-33`) : modèle choisi selon la nature de la tâche déléguée, pas sa taille — mécanique (re-mesures, remplacements) → modèle réduit ; jugement → modèle standard ; jamais un modèle plus capable que celui de la session courante sans aval explicite.

**Grep de vérification préalable :**
```bash
git status --short && git rev-parse --short HEAD
grep -n '^\*\*Version courante' README.md
grep -oE "^## M-PROC-[0-9]+" 07-DECISIONS-SDLC.md | sort -t- -k3n | tail -1
ls specs/Sprints | grep -oE 'SDLC-[0-9]+' | sort -t- -k2n | tail -1
grep -n '"deux-surfaces"' docs/nav.json
grep -n 'Historique des versions' 00-CONTEXT.md docs/pages/decisions.md docs/MODE-OPERATOIRE.html
bash sdlc-validate.sh | tail -3; bash tests/sdlc-validate-test.sh | tail -3; bash tests/sdlc-init-test.sh | tail -3
```

**Init mémoire sprint :**
```bash
echo "# Sprint SDLC-41 — readme-deux-surfaces · $(date +%Y-%m-%d)" > .claude/sprint-memory.md
echo "# Spec : specs/Sprints/sprint-SDLC-41-readme-deux-surfaces.md" >> .claude/sprint-memory.md
```
*(Exécuter en étape 4b du démarrage, après création du fichier spec.)*

---

## Plan de développement
*(produit par Claude Code en étape 4d, 13/12/2026 — en attente d'aval)*

**Dépendances vérifiées :**
- [x] `main` à jour, arbre propre — présent : départ `e20f218`, `git status --short` vide
- [x] État de référence — présent : validateur 12/12 · `sdlc-validate-test` 39/39 · `sdlc-init-test` 80/80
- [x] `SDLC-41` libre — dernier sprint ouvert SDLC-37, dernier réservé SDLC-40
- [x] `M-PROC-63` libre — dernier `M-PROC-62`
- [x] `../skills` présent — tag `epure-1.2.0`, aligné `v2.0+SDLC-37`, `docs/REMONTEE_SDLC.md` présent

**Re-mesures :** 5 HALT · 7 types de mémoire · 5 signaux SD · budget 327/16597 · 499 lignes à ELAG-1 ·
bootstrap jetable : fichiers annoncés par le README présents, `docs/CLAUDE_PROJECT.md` créé à part par
`sdlc-project-check.sh` (`06` étape 1b) · README transmis à côté du PDR identique au texte A.

**Essai à blanc (clone jetable de `e20f218`) :** textes appliqués par script, critères exécutables verts ·
validateur 12/12 · 39/39 · 79/80 (cas « projet à jour », attendu hors du poste habituel).

**Modules touchés :** ceux de §Surface ; aucun template, skill, script ni test. Taille : cœur (README et trois
pages) S, total avec gouvernance M (`M-PROC-28`).

**Risques identifiés :**
- Écart du PDR : `00-CONTEXT.md:32` renvoie à « `README.md` §Trois familles », titre supprimé par le texte A.
  Proposé : `Trois familles et règle de classement : `README.md` §Deux dépôts · `M-ARCH-12`.` (fichier déjà en portée).
- Rendu GitHub du diagramme : non vérifiable avant le push (critère humain).

**Plan d'exécution :**
1. ROADMAP §Now ; lot 1 (texte A), puis validateur.
2. Lot 2 (textes B, C, D, I1, I2), puis commande des liens.
3. Lot 3 (textes E à I, renvoi de `00-CONTEXT.md:32`, CHANGELOG), puis les trois suites.
4. Contrôle visuel du site en local, puis `/wrap-up`.

**Plan de test :**
- A — Ciblé : `bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh && bash tests/sdlc-init-test.sh`, puis chaque commande de §Critères d'acceptation ; `grep -c '§Trois familles' 00-CONTEXT.md` → `0`
- B — Non-régression : `git diff --stat e20f218 -- modele tests '*.sh' .claude` → vide

---

## Corrections ajustées vs spec

- `00-CONTEXT.md:32` : « §Trois familles » → « §Deux dépôts » (titre supprimé par le texte A ; validé avec l'aval).
- Texte A, §Deux dépôts : `/wrap-up` et `/reprise` sont encore des gabarits — `ls modele/skills` → `help retrospective sdlc-sync`.
- Texte A, §Essayer : cas « aucun fichier → `sdlc-init.sh` » rétabli — la commande affiche `ABSENT` aussi quand aucun fichier n'existe.
- Textes A et D : « Les numéros `01`…`13` » reformulé — `ls modele/templates` → ni `06`, `07`, `12` (racine), ni `09`, `11`.
- Textes B et C : schémas déclarés `text` — highlight.js les colorait comme du code (capture du site).
- ROADMAP : une ligne §Later de plus, versions visibles figées à SDLC-32 dans les deux livrables HTML (défaut antérieur).
