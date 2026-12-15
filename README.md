# SDLC Toolkit — harnais de gouvernance pour Claude Code

**On pilote dans Claude.ai, on exécute et on prouve dans Claude Code, et chaque incident peut devenir une règle.**

Pour mener des projets avec Claude Code sur la durée (plusieurs sprints, plusieurs projets) avec des preuves plutôt que des promesses. Markdown et bash, sans autre dépendance. Extrait d'un pipeline LLM en production quotidienne, où les mêmes erreurs d'agent revenaient d'un sprint à l'autre.

**Version courante : v2.0+SDLC-46** · Licence MIT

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

Les numéros de la dernière colonne (`01`, `08`…) désignent les fichiers de `modele/templates/`. Le détail de chaque parade est sur le site, page « Les dix mécanismes » (`docs/pages/concepts.md`).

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
| Contient | le cycle et ses règles : gabarits que chaque projet adapte (`modele/templates/`), skills qui font tourner le cycle (`modele/skills/` ; `/wrap-up` et `/reprise`, qui gardent une section à adapter, sont encore des gabarits) | des savoir-faire autonomes, par exemple `/epure` (retirer les tics d'écriture d'IA d'un texte ou d'une interface) |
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
# Aucun de ces fichiers → sdlc-init.sh, comme un nouveau projet
# Fichiers sans marqueur (ABSENT) ou version antérieure → /sdlc-sync dans Claude Code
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
├── sdlc-init.sh · sdlc-validate.sh · sdlc-delta.sh · sdlc-project-check.sh · sdlc-token-usage.sh · sdlc-inventaire.sh
├── tests/                                 # suites du validateur et du bootstrap
├── CLAUDE.md · STANDARDS.md · CHANGELOG.md · .claude/ · specs/   # le modèle appliqué à ce dépôt
└── docs/                                  # site, audits externes, SPEC.html, MODE-OPERATOIRE.html
```

**Documentation** : site `docs/` (GitHub Pages ; en local `cd docs && python3 -m http.server 8000`) · `docs/SPEC.html` et `docs/MODE-OPERATOIRE.html`, à ouvrir dans un navigateur · historique des versions : `CHANGELOG.md`, résumé dans `docs/pages/versions.md`.
