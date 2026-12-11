Statut : clos — 2026-12-11
# Sprint SDLC-37 — Trois familles : `modele/templates/`, `modele/skills/`, skills autonomes ; README méta-projet
<!-- PDR rédigé dans le projet Claude.ai « SDLC » le 10/12/2026 sur main @ 5cbf324 · proposition source : note projet claude/proposition-skills-vs-templates.md (révision 4) · gabarit 04 v2.8 -->

**Type :** Doc
**Taille :** M
**Surface :** 11 fichiers déplacés (`git mv`), `sdlc-init.sh`, `sdlc-delta.sh`, `sdlc-validate.sh`, `tests/`, `README.md`, `CLAUDE.md`, `00-CONTEXT.md`, `06-PDR-bootstrap.md`, `specs/SPEC.md`, `docs/` (pages, `MODE-OPERATOIRE.html`, `SPEC.html`, `ROADMAP.md`), `07-DECISIONS-SDLC.md`, `CHANGELOG.md`
**Risque :** Moyen — aucun contenu de template ne change, mais tout chemin oublié dans un script fait perdre un fichier au bootstrap sans erreur visible
**Modèle exécutant :** claude-opus-5-5 — session Claude Code d'exécution ouverte le 2026-12-11 (rédaction : claude-opus-5-5)

---

## Contexte

Trois constats du 10/12/2026, sur `main` @ `5cbf324` :
1. 15 fichiers numérotés à la racine ; `specs/Sprints/ANALYSE-SKILLS-ECOSYSTEM.md` (E-18) fixe l'alerte au 16e.
2. Un template de skill ne peut contenir qu'un fichier : pas de `references/` ni de `scripts/`. P-15 (§Next, découper wrap-up en fichiers d'étapes) en a besoin.
3. Rien ne distingue ce qu'un projet adapte, ce qu'il copie tel quel, et ce qui fonctionne sans SDLC. Mesure : `06-PDR-bootstrap.md` §Groupe 3 et les marqueurs `[→ ADAPTER]` montrent que `retrospective`, `help` et `sdlc-sync` se copient sans adaptation, alors que `wrap-up` (`03` l. 331 et 479) et `reprise` (`13` l. 195) s'adaptent encore. Par ailleurs, le README ne dit pas que le dépôt est un méta-projet qui équipe des projets cibles et trie leurs remontées.

Les chiffres ci-dessus viennent de la session de conception : les re-mesurer en 4c avant de cadrer (`M-PROC-58`).

---

## Objectif

Après le sprint, un bootstrap jetable produit exactement les mêmes fichiers qu'avant le déplacement, `bash sdlc-validate.sh` et les deux suites de `tests/` passent, et le README présente le méta-projet et les trois familles.

---

## Comportement actuel → cible

| # | Actuel | Cible |
|---|---|---|
| a | 15 fichiers numérotés à la racine | Racine : `00-CONTEXT.md`, `06-PDR-bootstrap.md`, `07-DECISIONS-SDLC.md`, `12-audit-externe-TEMPLATE.md` ; le reste déplacé selon la table §Portée |
| b | Templates de skill nommés `NN-*-SKILL-TEMPLATE.md` | Skills copiés tels quels dans `modele/skills/<nom>/SKILL.md` ; skills encore à adapter restent templates dans `modele/templates/` |
| c | `sdlc-init.sh`, `sdlc-delta.sh`, `sdlc-validate.sh`, `tests/` lisent la racine | Ils lisent `modele/templates/` et `modele/skills/` ; un bootstrap jetable avant/après ne diffère que par les dates |
| d | README : modèle, invariants, boucle incident → règle ; arbre de fichiers à plat | README : section « Un méta-projet » + section « Trois familles » (textes ci-dessous) ; arbre mis à jour |
| e | Aucune décision | `M-ARCH-12` + ligne du tableau de compatibilité + « → Mise à jour » sous `M-ARCH-02` et `M-ARCH-11` |
| f | ROADMAP : P-15 en §Next | P-15 noté débloqué ; SDLC-38, SDLC-39, SDLC-40 en §Next ; candidats en §Later (voir §Portée) |

---

## Portée

**Inclus :**

1. Déplacements (`git mv`, contenu inchangé sauf chemins cités) :

| Ancien | Nouveau | Famille |
|---|---|---|
| `01-Claude-md-TEMPLATE.md` | `modele/templates/01-Claude-md-TEMPLATE.md` | template |
| `02-STANDARDS-TEMPLATE.md` | `modele/templates/02-STANDARDS-TEMPLATE.md` | template |
| `03-wrap-up-SKILL-TEMPLATE.md` | `modele/templates/03-wrap-up-SKILL-TEMPLATE.md` | template de skill (marqueurs `[→ ADAPTER]`) |
| `04-sprint-PDR-TEMPLATE.md` | `modele/templates/04-sprint-PDR-TEMPLATE.md` | template |
| `05-ROADMAP-TEMPLATE.md` | `modele/templates/05-ROADMAP-TEMPLATE.md` | template |
| `08-hooks-TEMPLATE.md` | `modele/templates/08-hooks-TEMPLATE.md` | template |
| `10-AMONT-TEMPLATE.md` | `modele/templates/10-AMONT-TEMPLATE.md` | template |
| `13-reprise-SKILL-TEMPLATE.md` | `modele/templates/13-reprise-SKILL-TEMPLATE.md` | template de skill (marqueur `[→ ADAPTER]`) |
| `04b-sdlc-sync-SKILL-TEMPLATE.md` | `modele/skills/sdlc-sync/SKILL.md` | skill du modèle |
| `09-retrospective-SKILL-TEMPLATE.md` | `modele/skills/retrospective/SKILL.md` | skill du modèle |
| `11-help-SKILL-TEMPLATE.md` | `modele/skills/help/SKILL.md` | skill du modèle |

2. Scripts et tests :
   - `sdlc-init.sh` : sources lues dans les nouveaux chemins ; destinations dans le projet cible inchangées.
   - `sdlc-delta.sh` : boucle des fichiers comparés (l. 131-138 sur `5cbf324`) et toute autre référence de chemin.
   - `sdlc-validate.sh` : C2 (en-tête de version, boucle `[0-9][0-9]*.md` l. 139) couvre `modele/templates/*.md`, `modele/skills/*/SKILL.md` et les 4 fichiers racine ; C4 (paires template ↔ skill vivant, l. 223-227 ; exceptions l. 71-72) avec les nouveaux chemins ; C5 (parité `data.get` avec `08-hooks-TEMPLATE.md`, l. 271-283) ; C6 (arbre du README ↔ disque, l. 290-301) avec les nouveaux répertoires ; tout autre contrôle qui lit un chemin déplacé.
   - `tests/sdlc-init-test.sh` : la liste attendue (`M-ARCH-11`) se lit dans `modele/skills/*/SKILL.md` et dans l'en-tête `Destination :` de `modele/templates/*-SKILL-TEMPLATE.md` ; le cas rouge permanent (`14-demo`) devient un `modele/skills/demo/SKILL.md` non déployé, puis un `modele/templates/14-demo-SKILL-TEMPLATE.md` non déployé, chacun signalé.
   - `tests/sdlc-validate-test.sh` : chemins des fixtures.
3. Documentation : `README.md` (sections ci-dessous, arbre, liens), `CLAUDE.md` §Rôle (« Chaque sprint modifie un ou plusieurs fichiers… » avec les nouveaux chemins), `00-CONTEXT.md`, `06-PDR-bootstrap.md` (colonnes « Source template » et Étapes), `specs/SPEC.md`, `docs/pages/*.md`, `docs/MODE-OPERATOIRE.html`, `docs/SPEC.html`, `modele/skills/sdlc-sync/SKILL.md` (l. 63 et 67 : chemins et formulation « un skill par template »).
4. Gouvernance : `M-ARCH-12` (texte ci-dessous), tableau de compatibilité, « → Mise à jour » sous `M-ARCH-02` (la numérotation reste dans `modele/templates/`) et `M-ARCH-11` (source de la liste attendue), `CHANGELOG.md`, version `v2.0+SDLC-37`, versions des templates dont le contenu change (C2).
5. ROADMAP :
   - §Next : **SDLC-38** catalogue des skills autonomes et proposition par projet (`modele/catalogue-skills.md`, `D-SKILL-NN`, comparaison dans `/sdlc-sync`, contrôle de cohérence avec le dépôt `skills` ; décision M-ARCH-13) · **SDLC-39** contrat des sections (chaque skill du modèle déclare « Requiert : fichiers + sections » ; test tier 1 : chaque section citée existe dans son template) · **SDLC-40** sortir les adaptations de `wrap-up` et `reprise` vers des fichiers du projet, puis les déplacer dans `modele/skills/` (à articuler avec P-15).
   - P-15 : noter « débloqué par SDLC-37 (dossier par skill) ».
   - §Later : candidats skills `/audit-externe` (depuis `12`), `/pdr-check` (depuis `04` §Pas de placeholders + auto-revue), `/token-usage` (depuis `sdlc-token-usage.sh`) — skills du modèle ; `/test-hook` (depuis `08` §Test d'un hook bloquant) — skill autonome, dépôt `skills`.
   - E-18 : noter « traité par SDLC-37 ».

**Exclu (explicitement) :**
- Toute modification de contenu d'un template ou skill autre que les chemins et la formulation citée en 3.
- SDLC-38, SDLC-39, SDLC-40, P-15 (sprints suivants).
- `.claude/skills/` de ce dépôt (instances vivantes) : chemins inchangés.
- Historique : `07-DECISIONS-SDLC.md` (entrées existantes), `CHANGELOG.md` (entrées existantes), `specs/Sprints/`, `docs/AUDIT-EXTERNE-*.md`, `docs/LESSONS_LEARNED.md`, `docs/SESSION_BRIDGE.md` ne sont pas réécrits ; la table de correspondance de `M-ARCH-12` suffit.
- Le filtre de synchronisation du projet Claude.ai (réglage humain, voir Risques).
- Le dépôt `skills` (sprint 1 de ce dépôt, déjà exécuté ou en parallèle).

---

## Textes à intégrer

### README — section « Un méta-projet » (après le bloc d'en-tête)

> **Un méta-projet, pas un projet de production.** Ce dépôt ne livre pas d'application. Il équipe d'autres projets (les projets cibles) d'un harnais Claude Code : règles, méthodes, skills et hooks. Puis il récupère ce qu'ils apprennent.
>
> ```mermaid
> flowchart LR
>     S["Dépôt SDLC<br/>modèle versionné"] -- "sdlc-init.sh<br/>/sdlc-sync" --> P["Projets cibles"]
>     P -- "docs/REMONTEE_SDLC.md<br/>[SDLC_CANDIDATE]" --> T["Tri dans SDLC<br/>07-DECISIONS-SDLC.md"]
>     T -- "nouvelle version" --> S
> ```
>
> 1. `sdlc-init.sh` installe le harnais dans un projet cible ; `/sdlc-sync` l'aligne ensuite sur chaque nouvelle version.
> 2. Le projet travaille, et inscrit dans `docs/REMONTEE_SDLC.md` ce qui pourrait servir à tous les projets.
> 3. SDLC trie ces remontées : adoptée, adaptée ou rejetée, chaque fois avec une entrée dans `07-DECISIONS-SDLC.md`.
> 4. La version suivante redescend dans les projets par `/sdlc-sync`.
>
> Le dépôt applique aussi le modèle à lui-même (`.claude/`, `specs/`).

### README — section « Trois familles »

> | | Templates | Skills du modèle | Skills autonomes |
> |---|---|---|---|
> | Où | `modele/templates/` | `modele/skills/` | dépôt `laurentGELY/skills` |
> | Rôle | Point de départ à adapter | Outillage du cycle SDLC | Outil utilisable dans n'importe quel dépôt |
> | Prérequis | — | Projet bootstrappé, avec les sections nommées des templates | Aucun |
> | Installation | `sdlc-init.sh` copie, Claude Code adapte (marqueurs `[→ ADAPTER]`) | `sdlc-init.sh` copie tel quel | Voir le README du dépôt `skills` |
> | Dans le projet | Le projet possède sa copie | Ne se modifie pas | Ne se modifie pas |
> | Mise à jour | `/sdlc-sync` propose les écarts section par section ; le réglage local prime | `/sdlc-sync` remplace le skill entier | Selon le mode d'installation |
> | Exemples | `CLAUDE.md`, `STANDARDS.md`, PDR, hooks, ROADMAP, `/wrap-up`, `/reprise` | `/retrospective`, `/help`, `/sdlc-sync` | `/epure` |
>
> **Classer un nouvel élément.** Faut-il le modifier pour qu'il fonctionne dans un projet ? Template. Sinon, fonctionne-t-il dans un dépôt sans SDLC ? Skill autonome. Sinon, skill du modèle.
>
> `/wrap-up` et `/reprise` sont encore des templates : chacun garde une section à adapter par projet. Ils rejoindront `modele/skills/` quand ces réglages seront lus dans les fichiers du projet (SDLC-40).

### Entrée `M-ARCH-12` (à inscrire dans `07-DECISIONS-SDLC.md`)

> **M-ARCH-12 · Trois familles : `modele/templates/`, `modele/skills/`, skills autonomes (dépôt `skills`) · v2.0+SDLC-37 · [date du sprint]**
>
> **Contexte :** 15 fichiers numérotés à la racine (seuil E-18 au 16e) ; un template de skill ne peut pas porter de références ni de scripts (P-15 en a besoin) ; rien ne distinguait ce qu'un projet adapte, copie tel quel, ou peut utiliser sans SDLC.
>
> **Retenu :** `modele/templates/` pour tout fichier qu'un projet adapte, numéros conservés (`M-ARCH-02`), templates de skill compris tant qu'ils portent un `[→ ADAPTER]` ; `modele/skills/<nom>/SKILL.md` pour les skills copiés tels quels, qui exigent un projet bootstrappé ; skills autonomes dans un dépôt séparé (`laurentGELY/skills`), sans dépendance à SDLC. Racine : documentation du modèle (`00`, `06`, `07`) et guide toolkit `12`. Une seule boîte de remontées : `docs/REMONTEE_SDLC.md` des projets, triée ici.
>
> **Écarté :**
> - Deux familles « templates / skills génériques » : classait comme génériques des skills qui lisent 5 à 21 fichiers SDLC.
> - Un dépôt à trois sous-répertoires : mêlerait le cycle des outils autonomes (versions propres, décisions propres) au registre `M-…`.
> - Trois dépôts : séparerait templates et skills du modèle, liés par les noms de sections.
> - Statu quo à plat : seuil E-18 ; pas de références ni de scripts par skill.
> - Plugin immédiat (E-19) : déclencheur non atteint ; `modele/skills/` est ce qu'un plugin emballerait.
>
> **Raison :** frontière par couplage. Ce qui change ensemble vit et se teste ensemble ; l'installation dépend de « faut-il SDLC ? », la mise à jour par `/sdlc-sync` de « faut-il adapter ? ».
>
> **Correspondance :** table des 11 déplacements (§Portée de `specs/Sprints/sprint-SDLC-37-trois-familles.md`).
>
> **Impact fichiers :** liste effective du commit.
>
> **Déclencheur de réouverture :** un skill du modèle qu'un projet doit modifier (il redevient template) ; un skill autonome qui lit un fichier SDLC (il entre dans `modele/skills/`) ; le déclencheur de E-19.

---

## Option retenue — alternatives écartées

**Retenue :** déplacement sans changement de contenu, en un sprint, vérifié par comparaison de deux bootstraps jetables (avant / après).

**Écartées :**
- Déplacer aussi `wrap-up` et `reprise` dans `modele/skills/` — ils portent encore des `[→ ADAPTER]` : ce serait classer comme « ne se modifie pas » un fichier que le projet modifie (SDLC-40 d'abord).
- Renuméroter les templates restants — casserait les références par nom dans l'historique sans gain de lecture.
- Liens symboliques aux anciens emplacements — doublerait l'arbre lu par Claude.ai et par C6.

**Sacrifices délibérés :** l'historique cite les anciens noms ; seule la table de correspondance de `M-ARCH-12` fait le lien.

---

## Contraintes techniques / produit

- Aucun changement de contenu hors chemins cités et formulation de `sdlc-sync` l. 63/67 (`git diff -M` montre des renommages à 100 % sauf pour ces fichiers).
- Les fichiers déposés dans un projet cible gardent les mêmes destinations et le même contenu.
- Template dont le contenu change → version incrémentée (C2).
- Ce sprint modifie volontairement la convention de structure de `M-ARCH-02` : **HALT-ARCH attendu et levé pour ce seul point** par ce PDR ; toute autre contradiction de convention reste un HALT.

**Interdit :**
- Modifier une destination dans un projet cible (`.claude/skills/<nom>/SKILL.md`, `CLAUDE.md`, etc.).
- Réécrire une entrée existante de `07-DECISIONS-SDLC.md` ou de `CHANGELOG.md`.
- Tester un comportement bloquant de hook hors isolation (`08` §Test d'un hook bloquant).

---

## Dépendances

**Inputs requis :**
- [x] `main` à jour, arbre propre (`git status --short` vide)
- [x] `bash sdlc-validate.sh` et les deux suites de `tests/` vertes avant toute modification (état de référence)
- [x] Commit de référence noté pour le bootstrap « avant » (`git rev-parse HEAD`)
- *(Le dépôt `skills` n'est pas un prérequis : le README le cite par son nom.)*

**Outputs produits :**
- [x] `modele/templates/`, `modele/skills/` et `M-ARCH-12` — prérequis de SDLC-38, SDLC-39, SDLC-40 et P-15
- [x] README méta-projet + trois familles

**Règle :** avant de démarrer, vérifier que tous les inputs requis cochés existent et sont dans l'état attendu.
Si un input manque ou a changé → signaler comme BLOQUANT avant toute analyse.

---

## Critères d'acceptation

- [x] `ls [0-9]*.md` → exactement `00-CONTEXT.md 06-PDR-bootstrap.md 07-DECISIONS-SDLC.md 12-audit-externe-TEMPLATE.md`
- [x] `ls modele/templates` → les 8 fichiers de la table ; `ls modele/skills/*/SKILL.md` → `help`, `retrospective`, `sdlc-sync`
- [x] `git diff -M --stat <commit de référence>` : les 11 déplacements apparaissent comme renommages ; seuls les fichiers listés en §Portée 3 ont un contenu modifié
- [x] Bootstrap jetable avant / après identique : `git worktree add /tmp/sdlc-avant <commit de référence>`, puis deux projets jetables bootstrappés avec le même nom de projet, l'un par `/tmp/sdlc-avant/sdlc-init.sh`, l'autre par `./sdlc-init.sh` (même appel que `tests/sdlc-init-test.sh`) ; `diff -r -x .git` entre les deux → seules des lignes de date diffèrent ; sortie collée dans le spec
- [x] Projet « ancien » : le projet bootstrappé par `/tmp/sdlc-avant` passé à `bash ./sdlc-delta.sh` (nouvelle version) → aucune ligne signalant un fichier source introuvable ; sortie collée dans le spec
- [x] `bash sdlc-validate.sh` → tous les contrôles verts
- [x] `bash tests/sdlc-init-test.sh` et `bash tests/sdlc-validate-test.sh` → verts, y compris les cas rouges permanents (`demo` non déployé, dans `modele/skills/` puis dans `modele/templates/`)
- [x] `grep -rn -E "\b(01-Claude-md|02-STANDARDS|03-wrap-up|04-sprint-PDR|04b-sdlc-sync|05-ROADMAP|08-hooks|09-retrospective|10-AMONT|11-help|13-reprise)[A-Za-z-]*\.md" sdlc-*.sh tests/ README.md CLAUDE.md 00-CONTEXT.md 06-PDR-bootstrap.md specs/SPEC.md docs/pages docs/*.html modele/` → chaque occurrence restante est précédée de `modele/templates/` ou se trouve dans la table de correspondance ; liste collée dans le spec
- [x] `grep -c "Un méta-projet" README.md` → `1` ; `grep -c "Trois familles" README.md` → `1`
- [x] `grep -c "^## M-ARCH-12" 07-DECISIONS-SDLC.md` → `1`
- [x] `docs/ROADMAP.md` : SDLC-38, SDLC-39, SDLC-40 en §Next ; P-15 annoté ; 4 candidats en §Later
- [x] Tests niveau A : `bash sdlc-validate.sh && bash tests/sdlc-init-test.sh && bash tests/sdlc-validate-test.sh`
- [x] CHANGELOG mis à jour

---

## Pas de placeholders

`grep -En "TBD|à implémenter plus tard|gestion d'erreur appropriée|cas limites appropriés|similaire à la tâche" specs/Sprints/sprint-SDLC-37-trois-familles.md` → seule la ligne de ce paragraphe correspond.

---

## Risques

- **Chemin oublié dans un script** : probabilité moyenne · le bootstrap avant / après comparé par `diff -r` le révèle ; c'est le critère principal.
- **Projet Claude.ai « SDLC » qui perd les fichiers déplacés** : certain sans action humaine · son filtre GitHub liste les fichiers racine un par un ; après fusion, l'humain y ajoute `/modele/` (et retire les anciens chemins). À rappeler dans le bilan du wrap-up.
- **Projets cibles avec un `/sdlc-sync` ancien (v2.4)** : faible · `sdlc-delta.sh` s'exécute depuis ce dépôt, donc à jour ; le critère « projet ancien » le vérifie. Le texte de `/sdlc-sync` installé chez eux cite les anciens noms jusqu'à sa prochaine mise à jour.
- **Site de documentation** : moyen · `docs/MODE-OPERATOIRE.html` (30 références) et `docs/SPEC.html` (14) ; si le volume dépasse la taille M, HALT-SCOPE et report de ces deux fichiers dans un sprint de rattrapage (précédent : SDLC-30).

---

## Pre-mortem *(obligatoire pour taille M et L)*

> Si ce sprint échoue ou dépasse 2× l'estimation, la cause la plus probable est :

Un contrôle de `sdlc-validate.sh` ou un test qui énumère les fichiers par motif (`[0-9][0-9]*.md`, `*-SKILL-TEMPLATE.md`) passe au vert après le déplacement parce qu'il ne trouve plus rien à vérifier, au lieu d'échouer. Parade : pour chaque contrôle modifié, montrer le nombre d'éléments vérifiés avant et après (il ne doit pas tomber à zéro), et voir rouge le cas de test permanent.

---
<!-- FIN PRD — La section Handoff est complétée par Claude Code en début de session -->

## Handoff Claude Code

> Ce PDR ne remplace pas `CLAUDE.md §Démarrage` — les 4 étapes (4a créer le
> fichier spec · 4b initialiser la mémoire sprint · 4c charger les fichiers ·
> 4d écrire le §Plan de développement) restent dues même si ce Handoff n'en
> détaille qu'une partie ci-dessous.

**Fichiers — chargement immédiat :**
- `CLAUDE.md`, `STANDARDS.md`, `docs/ROADMAP.md`
- `sdlc-init.sh`, `sdlc-delta.sh`, `sdlc-validate.sh`, `tests/sdlc-init-test.sh`, `tests/sdlc-validate-test.sh`
- `07-DECISIONS-SDLC.md` : entrées `M-ARCH-02`, `M-ARCH-05`, `M-ARCH-11`, `M-PROC-47`, `M-PROC-59` seulement

**Fichiers — chargement différé :**
- `README.md`, `00-CONTEXT.md`, `06-PDR-bootstrap.md`, `specs/SPEC.md`, `docs/pages/*.md`, `docs/*.html` : grep des anciens noms d'abord, lire les passages trouvés
- `specs/Sprints/ANALYSE-SKILLS-ECOSYSTEM.md` §E-18 et §E-19 si une question d'architecture surgit

**Données à collecter avant de coder :**
- Re-mesurer les constats du §Contexte (nombre de fichiers numérotés, marqueurs `[→ ADAPTER]` dans `03` et `13`, absence de marqueur dans `04b`, `09`, `11`).
- Liste exhaustive des références de chemin par fichier : `grep -rn -E "[0-9]{2}b?-[A-Za-z-]+\.md" sdlc-*.sh tests/ README.md CLAUDE.md 00-CONTEXT.md 06-PDR-bootstrap.md specs/SPEC.md docs/pages docs/*.html` — à reporter dans le §Plan de développement.
- Pour chaque contrôle de `sdlc-validate.sh` et chaque test qui énumère des fichiers : nombre d'éléments vérifiés sur l'état de référence.

**Instructions spécifiques :**
- Ordre conseillé : état de référence vert → `git mv` → scripts et tests → vert → documentation → gouvernance.
- Les textes du README et de `M-ARCH-12` sont donnés en §Textes à intégrer ; ne pas les reformuler, seulement ajuster chemins et date.
- *Sous-agent* (`M-PROC-33`) : modèle choisi selon la nature de la tâche déléguée, pas sa taille — mécanique (remplacement de chemins, inventaire de références) → modèle réduit ; jugement → modèle standard ; jamais un modèle plus capable que celui de la session courante sans aval explicite.

**Grep de vérification préalable :**
```bash
git status --short
git rev-parse HEAD
ls [0-9]*.md | wc -l
grep -n "\[→ ADAPTER\]" 03-wrap-up-SKILL-TEMPLATE.md 13-reprise-SKILL-TEMPLATE.md 04b-sdlc-sync-SKILL-TEMPLATE.md 09-retrospective-SKILL-TEMPLATE.md 11-help-SKILL-TEMPLATE.md
bash sdlc-validate.sh | tail -3
bash tests/sdlc-init-test.sh | tail -3
bash tests/sdlc-validate-test.sh | tail -3
```

**Init mémoire sprint :**
```bash
echo "# Sprint SDLC-37 — trois-familles · $(date +%Y-%m-%d)" > .claude/sprint-memory.md
echo "# Spec : specs/Sprints/sprint-SDLC-37-trois-familles.md" >> .claude/sprint-memory.md
```
*(Exécuter en étape 4b du démarrage, après création du fichier spec.)*

---

## Plan de développement
*(produit par Claude Code après analyse — à compléter en étape 4d, avant tout code)*

**Dépendances vérifiées (2026-12-11) :**
- [x] `main` à jour, arbre propre — `git pull` « Already up to date », `git status --short` vide avant 4a
- [x] État de référence vert — `sdlc-validate.sh` 12/12 · `tests/sdlc-init-test.sh` 78/78 · `tests/sdlc-validate-test.sh` 32/32
- [x] Commit de référence : `5cbf32450bc86b19765a9619cf6f8f85c4493669` (= `5cbf324` du PDR, aucun écart depuis la rédaction)

**Constats du §Contexte re-mesurés (`M-PROC-58`) :**
- `ls [0-9]*.md | wc -l` → 15 ✓
- `[→ ADAPTER]` : `03` l. 7, 331, 479 · `13` l. 7, 195 · aucun dans `04b`, `09`, `11` ✓ (l. 7 = consigne d'en-tête, pas un réglage)
- Destinations déclarées (`Destination :`) : 5 templates de skill → wrap-up, sdlc-sync, retrospective, help, reprise

**Éléments énumérés par contrôle sur l'état de référence (parade du pre-mortem) :**

| Contrôle / test | Motif actuel | Éléments | Après déplacement sans correctif |
|---|---|---|---|
| C2 version | `$ROOT/[0-9][0-9]*.md` | 15 | 4 — vert à tort |
| C4 paires | liste en dur | 5 | ❌ (chemins absents) |
| C5 hooks | `$ROOT/08-hooks-TEMPLATE.md` | 1 | erreur pré-vol (exit 2) |
| C6 carte | `ls [0-9][0-9]*.md` ↔ `00-CONTEXT.md §1` | 15 | ❌ (11 entrées de carte orphelines) |
| C10 HTML | `$ROOT/[0-9][0-9]*.md` cités | 15 × 2 | 4 × 2 — vert à tort |
| `skill_dests` (init-test) | `[0-9]*-SKILL-TEMPLATE.md` | 5 | 0 — **PASS « 0 attendus »** |

**Inventaire des références aux anciens noms (motif du critère d'acceptation) :**
`sdlc-init.sh` 14 · `sdlc-delta.sh` 8 · `sdlc-validate.sh` 11 · `tests/sdlc-init-test.sh` 1 · `tests/sdlc-validate-test.sh` 7 · `README.md` 28 · `CLAUDE.md` 1 · `00-CONTEXT.md` 11 · `06-PDR-bootstrap.md` 17 · `specs/SPEC.md` 20 · `docs/pages/` 26 (modules 10, demarrage 8, deux-surfaces 2, versions 2, standards/flux/hooks 1) · `docs/MODE-OPERATOIRE.html` 27 · `docs/SPEC.html` 11.
Hors liste du PDR : dans les templates `03` l. 510 (`08-hooks-TEMPLATE.md §1`), `04b` l. 67 (`13-reprise-…`), `09` l. 186 (exemple `03-wrap-up-…`) ; `docs/CLAUDE_PROJECT.md` l. 14 (`ls [0-9][0-9]*-*.md`, commande `M-PROC-62`) + tables l. 30-61 ; historique (`STANDARDS.md` l. 2, `.claude/skills/*` en-têtes « Adapté depuis », `docs/DIAGNOSTIC_CMDS.md`, `docs/ROADMAP.md` §Historique) — non touché.

**Écarts PDR ↔ dépôt (signalés avant aval) :**
1. **C6 n'est pas « arbre du README ↔ disque »** : `sdlc-validate.sh:290-317` compare le disque à `00-CONTEXT.md §1` ; `M-PROC-47` a écarté le README de C6. Adaptation : énumérer `modele/templates/*.md` et `modele/skills/*/SKILL.md` en plus de la racine, et lire les chemins correspondants dans l'index de `00-CONTEXT.md §1`.
2. **C10 absent du PDR** mais énumère `[0-9][0-9]*.md` à la racine → tomberait de 15 à 4 en restant vert. À étendre aux deux répertoires.
3. **Bootstrap « identique sauf dates »** contredit par §Portée 3 : `04b` l. 63/67 change, donc `.claude/skills/sdlc-sync/SKILL.md` du projet change, avec sa ligne de version (C2). Les deux bootstraps tournant le même jour, les dates sont identiques. Plan : comparaison en deux temps (voir étape 4 et 8).
4. **E-18 n'est pas dans `docs/ROADMAP.md`** : il vit dans `specs/Sprints/ANALYSE-SKILLS-ECOSYSTEM.md:481` (exclu de la réécriture). Proposition : une ligne « → Mise à jour » ajoutée sous le verdict, sans réécrire l'existant.
5. **`docs/CLAUDE_PROJECT.md`** (hors Surface) porte la commande `M-PROC-62` qui régénère les chemins pour le projet Claude.ai : `ls [0-9][0-9]*-*.md` n'y listerait plus que 4 fichiers. Proposition : l'inclure (chemins + commande).
6. **`sdlc-delta.sh` lit `$HOME/Downloads/Sandbox/SDLC`, pas son propre répertoire** (l. 11) : le critère « projet ancien » lit bien l'arbre de travail courant. Il ne tourne utilement qu'après le bump (sinon « Déjà à jour », exit 0).

**Modules touchés :**
- Déplacements : 11 `git mv` (table §Portée 1)
- Scripts : `sdlc-init.sh` (10 sources + message d'erreur de `extract_hook`), `sdlc-delta.sh` (boucle l. 130-145, chemins relatifs sous `modele/`), `sdlc-validate.sh` (pré-vol l. 46, C2, C4 + `C4_EXCEPTIONS`, C5, C6, C10)
- Tests : `tests/sdlc-init-test.sh` (`skill_dests` sur les deux familles + garde « liste non vide », fixture smoke `08`, deux cas rouges `demo`), `tests/sdlc-validate-test.sh` (fixtures `01`, `09` ; cas ajoutés : C2 sur `modele/skills/`, C6 orphelin dans `modele/templates/`, C10 template de `modele/` non cité)
- Contenu de template : `04b` l. 63/67 (PDR) → v2.5 ; si accepté, `03` l. 510 → v2.5 et `09` l. 186 → v2.3 (chemin seul)
- Doc : `README.md`, `CLAUDE.md` §Rôle, `00-CONTEXT.md` §1, `06-PDR-bootstrap.md`, `specs/SPEC.md`, `docs/pages/*.md`, `docs/MODE-OPERATOIRE.html`, `docs/SPEC.html`, (+ `docs/CLAUDE_PROJECT.md` si accepté)
- Gouvernance : `07-DECISIONS-SDLC.md` (M-ARCH-12, tableau, 2 « → Mise à jour »), `CHANGELOG.md`, `docs/ROADMAP.md`, `docs/meta.json`, `docs/pages/versions.md`, (+ ANALYSE §E-18 si accepté)

**Risques identifiés :**
- Pre-mortem confirmé sur 3 points (C2, C10, `skill_dests`) — parade : afficher le nombre d'éléments vérifiés et faire échouer si zéro ; nouveaux cas rouges.
- Références courtes (« `04b` », « `11` ») en prose dans la doc et l'historique : non captées par le grep du critère ; laissées, la table de `M-ARCH-12` fait le lien (dette assumée).
- Volume HTML : 38 références, remplacement mécanique par `sed` + grep de contrôle ; si une page demande de la réécriture de prose au-delà des chemins → HALT-SCOPE.

**Plan d'exécution :**
1. Bootstrap « avant » : `git worktree add /tmp/sdlc-avant 5cbf324` ; projet jetable bootstrappé avec « Test » (appel de `tests/sdlc-init-test.sh`).
2. `git mv` des 11 fichiers (`mkdir -p modele/templates modele/skills/{help,retrospective,sdlc-sync}`).
3. Scripts + tests (init, delta, validate, deux suites), avec compteurs d'éléments.
4. **Diff n° 1** : bootstrap « après » (scripts seuls, aucun contenu changé) → `diff -r -x .git` attendu **vide**. Puis A vert.
5. Contenus : `04b` l. 63/67 (+ `03` l. 510, `09` l. 186 si accepté), bumps de version.
6. Documentation (sed de chemins + grep de contrôle par fichier ; sections README insérées verbatim).
7. Gouvernance : M-ARCH-12, tableau, « → Mise à jour » M-ARCH-02/M-ARCH-11, CHANGELOG, version `v2.0+SDLC-37` (README, meta.json, versions.md, marqueurs HTML), ROADMAP.
8. **Diff n° 2** : bootstrap après → seules les lignes des templates modifiés en 5 diffèrent (et le marqueur de version) ; `sdlc-delta.sh` sur le projet « avant » ; grep du critère ; sorties collées ici. Retrait du worktree.

**Plan de test :**
- A — Ciblé : `bash sdlc-validate.sh && bash tests/sdlc-init-test.sh && bash tests/sdlc-validate-test.sh`
- B — Non-régression : bootstrap jetable avant / après (`diff -r -x .git`, deux temps) ; `bash ./sdlc-delta.sh <projet avant>` sans ligne « MANQUANT »
- Compteurs : C2 ≥ 15 éléments, C6 ≥ 15, C10 ≥ 15 par HTML, `skill_dests` = 5 — affichés dans la sortie

**Résultats d'exécution (2026-12-11) :**

- Racine : `ls [0-9]*.md` → `00-CONTEXT.md 06-PDR-bootstrap.md 07-DECISIONS-SDLC.md 12-audit-externe-TEMPLATE.md`
- Renommages (`git diff --cached -M --name-status 5cbf324`) : 8 × R100 (`01`, `02`, `04`, `05`, `08`, `10`, `13`, `11`→`modele/skills/help/SKILL.md`) · R099 `03` · R098 `09` · R095 `04b` — contenus modifiés = chemins cités et ligne de version seulement
- Test A : `bash sdlc-validate.sh` → 12/12 (C2 15 fichiers · C6 15 · C10 15 par HTML) · `bash tests/sdlc-init-test.sh` → 80/80 (5 skills attendus : 3 + 2 ; deux cas rouges `demo` signalés) · `bash tests/sdlc-validate-test.sh` → 36/36 (4 cas ajoutés)
- Test B, diff n° 1 (après `git mv` + scripts, avant tout changement de contenu) : `diff -r -x .git avant apres1` → **vide**
- Test B, diff n° 2 (état final) : seules les lignes attendues diffèrent — version des 3 templates modifiés, leurs chemins cités, marqueur `SDLC version` de `CLAUDE.md`/`STANDARDS.md` :

```
diff -r -x .git <scratch>/avant/.claude/skills/retrospective/SKILL.md <scratch>/apres2/.claude/skills/retrospective/SKILL.md
6c6
< <!-- Template SDLC v2.2 · Destination : .claude/skills/retrospective/SKILL.md dans le repo cible -->
---
> <!-- Template SDLC v2.3 · Destination : .claude/skills/retrospective/SKILL.md dans le repo cible -->
186c186
< → Fichier cible : [ex: 03-wrap-up-SKILL-TEMPLATE.md]
---
> → Fichier cible : [ex: modele/templates/03-wrap-up-SKILL-TEMPLATE.md]
diff -r -x .git <scratch>/avant/.claude/skills/sdlc-sync/SKILL.md <scratch>/apres2/.claude/skills/sdlc-sync/SKILL.md
6c6
< <!-- Template SDLC v2.4 · Destination : .claude/skills/sdlc-sync/SKILL.md dans le repo cible -->
---
> <!-- Template SDLC v2.5 · Destination : .claude/skills/sdlc-sync/SKILL.md dans le repo cible -->
63,64c63,65
< un skill par template `NN-*-SKILL-TEMPLATE.md` du modèle, dont `/help` (`11`, copié tel quel —
< `M-ARCH-11`).
---
> un skill par skill du modèle (`modele/skills/<nom>/SKILL.md`) et par template de skill
> (`modele/templates/NN-*-SKILL-TEMPLATE.md`), dont `/help` (`modele/skills/help/SKILL.md`, copié tel quel —
> `M-ARCH-11`, `M-ARCH-12`).
67c68
< skill `.claude/skills/reprise/SKILL.md` (copié de `13-reprise-SKILL-TEMPLATE.md`, adapter seulement
---
> skill `.claude/skills/reprise/SKILL.md` (copié de `modele/templates/13-reprise-SKILL-TEMPLATE.md`, adapter seulement
diff -r -x .git <scratch>/avant/.claude/skills/wrap-up/SKILL.md <scratch>/apres2/.claude/skills/wrap-up/SKILL.md
6c6
< <!-- Template SDLC v2.4 · Destination : .claude/skills/wrap-up/SKILL.md dans le repo cible -->
---
> <!-- Template SDLC v2.5 · Destination : .claude/skills/wrap-up/SKILL.md dans le repo cible -->
510c510
< Sprint Fix hook                 → 08-hooks-TEMPLATE.md §1 à synchroniser (schéma, extractions, smoke test)
---
> Sprint Fix hook                 → modele/templates/08-hooks-TEMPLATE.md §1 à synchroniser (schéma, extractions, smoke test)
diff -r -x .git <scratch>/avant/CLAUDE.md <scratch>/apres2/CLAUDE.md
3c3
< <!-- SDLC version : v2.0+SDLC-36 · aligné le 11/12/2026 -->
---
> <!-- SDLC version : v2.0+SDLC-37 · aligné le 11/12/2026 -->
diff -r -x .git <scratch>/avant/STANDARDS.md <scratch>/apres2/STANDARDS.md
3c3
< <!-- SDLC version : v2.0+SDLC-36 · aligné le 11/12/2026 -->
---
> <!-- SDLC version : v2.0+SDLC-37 · aligné le 11/12/2026 -->
```

- Projet « ancien » (bootstrappé par `5cbf324`) → `bash ./sdlc-delta.sh` : rc 0, aucune ligne « MANQUANT » :

```
VERSIONS
  Projet   : v2.0+SDLC-36
  Toolkit  : v2.0+SDLC-37
  Toolkit  : /home/laurentg/Downloads/Sandbox/SDLC
  → Delta  : v2.0+SDLC-36 → v2.0+SDLC-37

TEMPLATES SOURCE  (/home/laurentg/Downloads/Sandbox/SDLC)
  ✅ modele/templates/01-Claude-md-TEMPLATE.md  (SDLC v2.10)
  ✅ modele/templates/02-STANDARDS-TEMPLATE.md  (SDLC v2.5)
  ✅ modele/templates/03-wrap-up-SKILL-TEMPLATE.md  (SDLC v2.5)
  ✅ modele/templates/04-sprint-PDR-TEMPLATE.md  (SDLC v2.8)
  ✅ modele/skills/sdlc-sync/SKILL.md  (SDLC v2.5)
  ✅ modele/skills/retrospective/SKILL.md  (SDLC v2.3)
  ✅ modele/skills/help/SKILL.md  (SDLC v2.1)
  ✅ modele/templates/13-reprise-SKILL-TEMPLATE.md  (SDLC v1.0)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
→ Coller ce bloc dans Claude.ai avec le message :
  'Construis le PDR SDLC-Sync pour [nom-projet]'
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

- Grep du critère : 137 occurrences, 113 préfixées `modele/templates/` ; les 24 autres :

```
sdlc-init.sh:105:  local src="${TPL_DIR}/08-hooks-TEMPLATE.md"
sdlc-init.sh:136:deploy_template "${TPL_DIR}/01-Claude-md-TEMPLATE.md"  "${TARGET_DIR}/CLAUDE.md"
sdlc-init.sh:137:deploy_template "${TPL_DIR}/02-STANDARDS-TEMPLATE.md"  "${TARGET_DIR}/STANDARDS.md"
sdlc-init.sh:178:deploy_template "${TPL_DIR}/05-ROADMAP-TEMPLATE.md" "${TARGET_DIR}/docs/ROADMAP.md"
sdlc-init.sh:302:deploy_copy "${TPL_DIR}/04-sprint-PDR-TEMPLATE.md" "${TARGET_DIR}/specs/sprint-template.md"
sdlc-init.sh:350:deploy_named "${TPL_DIR}/03-wrap-up-SKILL-TEMPLATE.md" \
sdlc-init.sh:357:deploy_copy "${TPL_DIR}/13-reprise-SKILL-TEMPLATE.md" \
sdlc-init.sh:401:deploy_copy "${TPL_DIR}/08-hooks-TEMPLATE.md" \
README.md:92:│   │   ├── 01-Claude-md-TEMPLATE.md         # → CLAUDE.md du projet cible
README.md:93:│   │   ├── 02-STANDARDS-TEMPLATE.md         # → STANDARDS.md du projet cible
README.md:94:│   │   ├── 03-wrap-up-SKILL-TEMPLATE.md     # → .claude/skills/wrap-up/SKILL.md
README.md:95:│   │   ├── 04-sprint-PDR-TEMPLATE.md        # → specs/sprint-template.md (copie tel quel)
README.md:96:│   │   ├── 05-ROADMAP-TEMPLATE.md           # → docs/ROADMAP.md
README.md:97:│   │   ├── 08-hooks-TEMPLATE.md             # → .claude/hooks/pre-tool-bash.sh + settings.json
README.md:98:│   │   ├── 10-AMONT-TEMPLATE.md             # → Project Knowledge Claude.ai (hors repo)
README.md:99:│   │   └── 13-reprise-SKILL-TEMPLATE.md     # → .claude/skills/reprise/SKILL.md
docs/MODE-OPERATOIRE.html:617:│   │   ├── 01-Claude-md-TEMPLATE.md  <span class="comment"># → CLAUDE.md du projet cible</span>
docs/MODE-OPERATOIRE.html:618:│   │   ├── 02-STANDARDS-TEMPLATE.md  <span class="comment"># → STANDARDS.md du projet cible</span>
docs/MODE-OPERATOIRE.html:619:│   │   ├── 03-wrap-up-SKILL-TEMPLATE.md
docs/MODE-OPERATOIRE.html:620:│   │   ├── 04-sprint-PDR-TEMPLATE.md
docs/MODE-OPERATOIRE.html:621:│   │   ├── 05-ROADMAP-TEMPLATE.md
docs/MODE-OPERATOIRE.html:622:│   │   ├── 08-hooks-TEMPLATE.md
docs/MODE-OPERATOIRE.html:623:│   │   ├── 10-AMONT-TEMPLATE.md      <span class="comment"># Phase amont — Project Claude.ai, hors repo</span>
docs/MODE-OPERATOIRE.html:624:│   │   └── 13-reprise-SKILL-TEMPLATE.md
```
  → `sdlc-init.sh` : préfixe porté par `${TPL_DIR}` (= `${SCRIPT_DIR}/modele/templates`) ; README et `MODE-OPERATOIRE.html` : feuilles d'arbre sous le nœud `templates/` (écart assumé au critère littéral — voir Corrections).
- Worktree `/tmp/sdlc-avant` retiré (`git worktree list` → seul le dépôt principal).


---

## Corrections ajustées vs spec
*(complété au wrap-up — §Étape 3, 2026-12-11)*

1. **C6** : le PDR le décrivait comme « arbre du README ↔ disque » ; c'est `00-CONTEXT.md §1` ↔ disque (`M-PROC-47`). Adapté sur l'index de §1, chemins `modele/…`.
2. **C10** (absent du PDR) étendu aux deux répertoires : il serait tombé de 15 à 4 fichiers en restant vert.
3. **Bootstrap « identique sauf dates »** : impossible avec la modification de `04b` exigée par §Portée 3. Deux comparaisons : n° 1 (scripts seuls) vide, n° 2 limitée aux lignes de version et chemins cités de `03`, `04b`, `09` et au marqueur `SDLC version`.
4. **Ajouts validés en session** : (a) chemins cités dans `03` l. 510 (v2.5) et `09` l. 186 (v2.3), répercutés dans le skill vivant `retrospective` ; (b) `docs/CLAUDE_PROJECT.md` (commande `M-PROC-62`, tables) ; (c) E-18 noté dans `ANALYSE-SKILLS-ECOSYSTEM.md`, pas dans la ROADMAP où il n'existe pas ; (d) références courtes (« `04b` ») laissées.
5. **Hors liste du PDR** : `00-CONTEXT.md` v2.1 (index par famille) ; `docs/meta.json` `updated` 2026-11-19 → 2026-12-11 ; un cadre ASCII réaligné (`docs/pages/deux-surfaces.md`) ; arbre de `MODE-OPERATOIRE.html` restructuré.
6. **Critère grep littéral** : 24 occurrences sans préfixe écrit (`${TPL_DIR}` dans `sdlc-init.sh`, feuilles d'arbre README et HTML). Les lignes d'historique du README et de `versions.md` ont été préfixées pour satisfaire le critère (anachronisme assumé ; le CHANGELOG, exclu du critère, garde les anciens noms).
7. **Adversarial Review** : 10 constats de la couche 1 (sous-agent, diff seul) et 2 de la couche 2 ; 9 correctifs avant commit, dont un vrai bug (`model_files` sous pipefail : un dossier vide faisait déclarer les deux vides) ; 2 différés en ROADMAP §Later (classement de `04`/`10`, `sdlc-project-check.sh`) ; 3 écartés.
8. **Tests** : 32 → 36 (validate-test, puis 39 après la revue), 78 → 80 (init-test).
