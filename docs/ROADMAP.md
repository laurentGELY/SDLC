# ROADMAP — SDLC Toolkit · v1.0

---

## ▶ Now — Sprint actif

| Item | Type | Taille | Statut |
|------|------|--------|--------|
| — | — | — | — En attente |

**Règle :** un seul item actif à la fois dans §Now.

---

## ⏭ Next — Prêt à démarrer

> Items dont les bloquants sont levés et le périmètre est défini.
> Peut démarrer dès que §Now est terminé.
> Ordre fixé par le plan de match du 13/12/2026 (`claude/plan-de-match-SDLC.md`, projet Claude.ai) : P1 → P1b → P2 → P3 ici, puis P4 à P7 en §Later ; SDLC-38 à 40 suivent leurs renvois.

| Item | Type | Taille | Débloque | Bloqué par | Déclencheur |
|------|------|--------|----------|------------|-------------|
| P1 — Hook durci : règles de push du hook de `skills` (`CMDPOS`, `GIT_PUSH`) + règles `rm` du hook de Mangas + JSON illisible (arbitrage `M-HOOKS-04` / `M-HOOKS-05`) ; cas ajoutés à `BLOCKED` / `ALLOWED` de `tests/sdlc-init-test.sh` ; remontées `skills` 10/12-1 (smoke test de `06` et `MODE-OPERATOIRE.html`), 10/12-2 et 11/12-1 (`sdlc-project-check.sh`) ; puis report dans chaque projet, Job search d'abord · reprise : `claude/REPRISE-phase-1-hook.md` | Fix | S + XS par projet | tout nouveau bootstrap ; `/sdlc-sync` sans écrasement de `docs/CLAUDE_PROJECT.md` | — | Inventaire du 13/12 : aucun hook ne bloque les 6 contournements de 10/12-3, Job search laisse passer `rm -rf .git` · observé par : `sdlc-inventaire.sh` |
| P1b — Boucler les remontées : appliquer le bilan de SDLC-34 (§Bilan de report, §Annexe) à `doc/REMONTEE_SDLC.md` de Job search (15 lignes encore ouvertes au 13/12) ; bilan de report des 4 remontées de `skills` | Doc | XS | — | P1 (pour `skills`) | Inventaire du 13/12, colonne Remontées · observé par : `sdlc-inventaire.sh` |
| P2 — Clôture fiable (`claude/audit-externe-joydai-skills-vs-sdlc.md`) : travail non poussé signalé avant « Sync now » (J-01, `03-wrap-up-etapes/4-cloture.md` Étape 6), index vérifié avant commit (J-02, `3-documentation.md` §3.5), code 124 lu sans pipe dans `HALT-TIMEOUT` à nombre de lignes constant (J-03, `01`), §0f déclenché aussi par un diff sensible (J-05, `0f-revue-adversariale.md`) | Fix | XS | — | — | Inventaire du 13/12 : 38 fichiers non commités dans LettreInfo, 12 branches non poussées dans Job search · observé par : `sdlc-inventaire.sh` |
| P3 — Le pilote mesure : avec un espace de travail, le projet Claude.ai clone et mesure en lecture seule avant d'écrire un PDR ; seul Claude Code modifie ; README et `docs/pages/deux-surfaces.md` corrigés ; décision `M-ARCH` · reprend l'« Étude — gabarit d'instructions du projet Claude.ai » (§Later) | Doc | S | PDR rédigés sur des faits mesurés | — | 13/12 : clone, `sdlc-validate.sh` et test du hook exécutés depuis le projet Claude.ai SDLC · observé par : chat SDLC du 13/12 |
| SDLC-38 — Catalogue des skills autonomes et proposition par projet : `modele/catalogue-skills.md`, `D-SKILL-NN`, comparaison dans `/sdlc-sync`, contrôle de cohérence avec le dépôt `skills` ; décision M-ARCH-13 | Feature | M | — | — | `M-ARCH-12` livré (SDLC-37) : `ls modele/skills` non vide · observé par : SDLC-37 |
| SDLC-39 — Contrat des sections : chaque skill du modèle déclare « Requiert : fichiers + sections » ; test tier 1 : chaque section citée existe dans son template | Feature | M | — | trancher le contrat par section ou par contenu (P5, J-09) | `M-ARCH-12` livré (SDLC-37) · observé par : SDLC-37 |
| SDLC-40 — Sortir les adaptations de `wrap-up` et `reprise` vers des fichiers du projet, puis les déplacer dans `modele/skills/` (dans `03`, dans les étapes `0-bilan`, `3-documentation` et `4-cloture` depuis SDLC-43) · à articuler avec P4 (SDLC-mini) | Refactor | M | `/wrap-up` et `/reprise` en skills du modèle | — | `cat modele/templates/03-wrap-up-SKILL-TEMPLATE.md modele/templates/03-wrap-up-etapes/*.md modele/templates/13-reprise-SKILL-TEMPLATE.md | grep -c "\[→ ADAPTER\]"` > 0 · observé par : SDLC-37 |

**Règle de passage Next → Now :** bloquants levés + spec rédigée ou rédigeable en < 30 min.

---

## 🗂 Later — Backlog

> Items identifiés mais non prioritaires ou bloqués.

| Item | Type | Taille | Débloque | Bloqué par | Déclencheur | Expiration |
|------|------|--------|----------|------------|-------------|------------|
| P4 — Rapatrier SDLC-mini dans le dépôt SDLC : kit `sdlc-mini.zip` (`mini-1.0`, dérivé de v2.0+ELAG-1, appliqué à Mangas) versionné avec le modèle, connu de `sdlc-init.sh` et `/sdlc-sync`, avec un canal de remontée minimal ; décider de Profil (complet ou mini) · à articuler avec SDLC-40 | Feature | M | petits projets alignés sur le modèle | P1 (hook commun) | Fin de P1 · observé par : plan de match | — |
| P5 — Récupérer l'élagage de Job search : `CLAUDE.md` court + `.claude/rules/` (96 + 97 lignes au 13/12, contre 327 pour `01`), glossaire, décisions découpées et archivées ; LettreInfo (`CLAUDE.md` de 483 lignes) premier bénéficiaire · regroupe Import élagage 2, M-PROC-52 et ECO-6 (ci-dessous) | Refactor | M | SDLC-39 (Job search a renommé toutes les sections de `01`) | P2 (touche `01`) | Fin de P2 · observé par : plan de match | — |
| P6 — Mesurer l'effet des règles : journal des blocages du hook, décompte des skills appelés dans les transcripts (réouverture de `M-PROC-50` par trace d'outil), 5 à 10 scénarios headless · `[HYPOTHÈSE]` `claude -p` charge les hooks et les skills du projet, à vérifier d'abord | Spike | S | — | P1 (journal dans le hook) | Fin de P1 · observé par : plan de match | — |
| P7 — Méthodes du dépôt `skills` : `/hein` (wait-what en français, J-06), `/plancher` (J-04) puis la règle dans `02 §Plancher` ; pré-filtre de sécurité des skills tiers dans le catalogue (J-15) | Feature | XS + S | Plancher vérifié par commande | SDLC-38 (catalogue) | Exécutable dans `skills` · observé par : plan de match | — |
| Dépôts hors modèle (ChatUI, AnalyseHistorique, RAG, Wikirag) : une décision par dépôt (SDLC-mini, archivage ou rien) ; RAG et Wikirag sans dépôt distant | Doc | XS | — | P4 | Inventaire du 13/12 · observé par : `sdlc-inventaire.sh` | — |
| Classement de `04-sprint-PDR` (copié tel quel, rempli à chaque sprint) et `10-AMONT` (jamais copié) au regard de la règle « faut-il le modifier ? » de `M-ARCH-12` — revue adversariale SDLC-37 | Doc | XS | — | — | Ouverture de SDLC-38 ou SDLC-40 (relecture de la règle) · observé par : PDR du sprint suivant en 4c | — |
| `sdlc-project-check.sh` : `find -maxdepth 3` ne voit pas `modele/skills/*/SKILL.md` (profondeur 4) et compare par nom de base (`SKILL.md` toujours trouvé) — revue SDLC-37 | Fix | XS | — | — | Prochain lancement de `sdlc-project-check.sh` sur ce dépôt (wrap-up, Étape 6) · observé par : /wrap-up | — |
| Candidat skill du modèle `/audit-externe` (depuis `12-audit-externe-TEMPLATE.md`) — SDLC-37 | Feature | S | — | SDLC-39 (contrat des sections) | Prochain audit externe lancé à la main · observé par : SDLC-37 | — |
| Candidat skill du modèle `/pdr-check` (depuis `04` §Pas de placeholders + auto-revue) — SDLC-37 | Feature | S | — | SDLC-39 | Un PDR rejeté en 4d pour placeholder ou section manquante · observé par : SDLC-37 | — |
| Candidat skill du modèle `/token-usage` (depuis `sdlc-token-usage.sh`) — SDLC-37 | Feature | XS | — | — | Script lancé ≥ 2 fois dans une même rétro · observé par : SDLC-37 | — |
| Candidat skill autonome `/test-hook` (depuis `08` §Test d'un hook bloquant), dépôt `skills` — SDLC-37 | Feature | S | — | SDLC-38 (catalogue) | Un hook bloquant testé hors isolation, ou un 2e projet qui en a besoin · observé par : SDLC-37 | — |
| Import élagage 2 — méthode du Sprint 89 de Job search (`/demarrage`, `.claude/rules/`, échelle de réponse à un incident, plafonds des skills) · + 19/11-1 (règle de chemin vérifiée en session neuve, par Read ou `cat`/`head` d'un fichier couvert) · → regroupé dans P5 | Doc | M | — | — | Surveillance du Sprint 89 close (trace `/demarrage` aux 2 sprints suivants dans Job search) | — |
| M-PROC-52 — Registre chaud/froid de `07` : champ `**Statut :**` sur chaque entrée, entrées closes vers `07b-DECISIONS-ARCHIVE.md` (proposition provisoire, `AUDIT-ELAGAGE-1.md §Propositions`) · reportée par ELAG-4 : interne au repo SDLC, aucune donnée de Job search · → regroupé dans P5 | Dette | M | — | — | Registre `07` jugé trop lourd au chargement Claude.ai, ou décision close citée comme vivante (`wc -w 07-DECISIONS-SDLC.md` à mesurer) | — |
| `M-PROC-51` (1) — Fusion des couches du wrap-up (§0b, §0e, couche 3 de l'Adversarial Review) · reportée par ELAG-4 | Dette | S | — | — | Une capture tracée, ou une absence de capture mesurée, sur l'une de ces couches | — |
| Constats hors périmètre du prompt-audit « avant » d'ELAG-4 (`specs/Sprints/sprint-ELAG-4-import-elagage.md §Plan de développement`) : H4 `git pull origin main` sans remote bloque `git status` (§Démarrage) · M3 « Mode /fast » en collision avec la commande intégrée · M5 IDs du dépôt SDLC (`M-HOOKS-08`, `M-PROC-10`, `M-PROC-44`, `LL-T08`, `M-PROC-22`) introuvables dans un projet cible · H1 « Pensée/Réalité » de la règle 4a-4d (`DECISIONS.md M-HOOKS-04` absent) · M4 bloc de placeholders du skill `diagnostic` · F1-F4, F6 · prompt-audit « après » : H7 règle des commentaires de code (`01 §Code`), H8-H10 skills `wrap-up` et `diagnostic`, F2 correctif 🟡 de la revue adversariale appliqué sans aval, F6 `read_file` | Fix | M | — | — | Exécutable directement ; à fondre dans SDLC-33 si ses lots touchent les mêmes lignes | — |
| Import D-GOV-01 — proportionner la preuve à l'incertitude (`claude/REPRISE-ELAG-DGOV.md §4`) : `07` décision effective, `02` règle courte + ligne Tuning (`02:33`), `04` bloc §Validation 4 champs qui remplace la grille L (`04:230`) · + P-18 témoin apparié (Job search, rétro 01/11 : écrire avant la mesure ce qui distingue témoin et essai, une seule variable) · + bruit de répétabilité mesuré avant de départager (Job search S75/S84) · règle 7 : l'issue par défaut ne s'appuie jamais sur une mesure d'usage auto-déclarée (ELAG-3 : ~140 retraits à tort, interdictions comprises) | Doc | S | — | — | Exécutable après SDLC-33 (`04` touché par les deux) | — |
| 18/11-5 et 18/11-6 (Job search) — état durable écrit après la livraison, cache rejouable des étapes coûteuses ; volume d'entrée → durée du pire cas contre le plafond du service | Doc | XS | — | — | Un 2ᵉ projet du modèle tourne en service planifié | — |
| Validation terrain des apports SDLC-33/34 dans Job search : entrée `D-SYNC` avec « Réglages locaux » renseignés et `doc/` non signalé comme écart · `docs/REMONTEE_SDLC.md` (ou `doc/`) présente et utilisée · tests C1–C4 de `/reprise` relus dans les LESSONS · si KO → réouverture de M-PROC-55 / M-PROC-61 en §Next · retirée de `.claude/reprise.md` le 09/12/2026 (échéance du 04/12 passée, sync non faite) | Revue | XS | — | Sync de Job search | Nouvelle entrée `D-SYNC` dans `doc/DECISIONS-SDLC.md` de Job search (dernière : `D-SYNC-02`, 05/06/2026) | — |
| Étude — gabarit d'instructions du projet Claude.ai de pilotage d'un projet cible : rôle de la surface, chemins régénérés (`M-PROC-62` est propre à SDLC), vérification groupée de `10`, rédaction au format `04` · constat SDLC-41 : côté Claude.ai, un projet cible n'a que `10` (avant le Sprint 0) et `docs/CLAUDE_PROJECT.md` (liste de synchronisation) · → repris par P3 | Spike | S | — | — | Un PDR rédigé dans le projet Claude.ai d'un projet cible, avec un chemin ou un identifiant faux relevé en 4d · observé par : /retrospective du projet | — |
| Fix — versions visibles figées à `v2.0+SDLC-32` dans `docs/SPEC.html` (l. 6, 544, 1036) et `docs/MODE-OPERATOIRE.html` (l. 500, 528) : C10 ne contrôle que le marqueur en commentaire — revue adversariale SDLC-41 | Fix | XS | — | — | `grep -n 'SDLC-32' docs/SPEC.html docs/MODE-OPERATOIRE.html` non vide à la prochaine modification de l'un des deux fichiers · observé par : /wrap-up du sprint concerné | — |
| Fix — `/wrap-up` étape 3 : la recherche de placeholders signale aussi les marqueurs cités entre backticks dans une spec (reprendre le filtre de C3) | Fix | XS | — | — | Une spec close dont la seule alerte est une citation : `grep -c 'ADAPTER' specs/Sprints/sprint-SDLC-43-wrap-up-etapes.md` → 1 · observé par : `/wrap-up` étape 3 | — |
| P-08 — Délégation par défaut (Extract, don't ingest) pour sprints L | Spike | S | — | Q1 stratégique (scope amont) | Si le scope du toolkit s'étend vers les phases amont — réévaluer le principe de délégation par défaut | — |
| P-16 — En-tête d'activation uniforme (6 étapes) | Doc | XS | — | Nouveau skill SDLC | Si un nouveau skill SDLC est créé au-delà de wrap-up / retrospective / sdlc-sync | — |
| P-17 — Dégradation gracieuse documentée (principe rédactionnel) | Doc | XS | — | Skill dépendant d'un script externe | Si un futur skill SDLC dépend d'un script externe (ex : `/diagnostic` outillé) | — |
| P-18 — Sharding `specs/SPEC.md` | Doc | XS | — | Taille SPEC.md | Si `specs/SPEC.md` d'un projet cible dépasse un seuil mesuré (ex : > 500 lignes) | — |
| P-19 — Séparation résumé/détail (roster-like) | Spike | S | — | Q4 stratégique (modes) | Si des "modes" sont formalisés dans `Claude.md §Rôle` (Q4) | — |
| P-21 — Revue mi-parcours par sous-agent dédié (sprints L) | Doc | S | — | Lecture de `code-reviewer.md` (Superpowers, non lu) | Si `code-reviewer.md` est consulté et confirme la pertinence du pattern pour `03-wrap-up-SKILL-TEMPLATE.md §Adversarial Review` | — |
| P-40 — §Lecture code obligatoire dans PDR Feature/Refactor (GSTACK /spec Technical gate — lire ≥ 3 fichiers, citer lignes avant §Plan) | Doc | XS | PDR qualité réelle | — | Exécutable directement — audit GSTACK, Idée 2 | — |
| P-41 — §État technique structuré dans SESSION_BRIDGE §Actif (3 champs : Fichiers modifiés / Décisions lockées / Prochaine action) | Doc | XS | Récupération session | — | Sprint suivant avec rupture de session mid-sprint | — |
| P-42 — Résurgence décisions récentes en début de session (lecture 5 dernières entrées DECISIONS-SDLC.md avant démarrage sprint) | Doc | XS | Cohérence décisions | — | Exécutable directement — audit GSTACK, Idée 1 | — |
| P-43 — Rôles spécialisés distincts dans §0f wrap-up (split Blind Hunter / Edge Case Hunter / Acceptance Auditor en skills séparés) | Spike | S | §0f qualité | — | Si sprint M disponible pour test — audit GSTACK §Rôles spécialisés | — |
| P-44 — Revue cross-modèle optionnelle dans §0f (couche Codex CLI si disponible — vraie indépendance vs simulation) | Doc | S | §0f indépendance | — | Si Codex CLI disponible en session — audit GSTACK §/codex | — |
| P-23 — Résumé compressé auto-généré pour DECISIONS-SDLC.md (texte complet conservé, vue par défaut allégée) | Tuning | S | — | Mesure M3 réelle | ≥ 1 mesure M3 disponible | — |
| P-24 — Taille XS/S/M/L recalibrée avec coût token empirique + signal d'anomalie douce en /retrospective | Tuning | M | — | ≥ 5 sprints mesurés | sdlc-token-usage.sh actif sur ≥ 5 sprints | — |
| P-25 — Dry-run syntaxique de la commande de test avant §Plan d'exécution (4d) | Tuning | XS | — | — | Exécutable directement | — |
| P-26 — Aval unique par sprint (pas par sous-étape) + vérification batching active en §4a | Doc | XS | — | — | Durcissement direct de règle existante | — |
| P-28 — Détection cache_creation anormal en milieu de session (signal expiration TTL liée au délai humain) | Feature | S | — | P-36 (script étendu) | Script de base en place | — |
| P-29 — Ligne de pacing informative en wrap-up §0d ("≈X% d'une tranche typique") — non bloquant | Tuning | S | — | Baseline tranche horaire | Plusieurs sessions mesurées | — |
| P-31 — Évaluer le Mode Plan natif (Shift+Tab) comme remplacement de §4d manuel | Spike | S | — | Vérification doc Claude Code | Interaction avec règle "aval explicite" confirmée | — |
| P-32 — Recommandation "prompt structuré" formalisée dans docs/MODE-OPERATOIRE.html | Doc | XS | — | — | Exécutable directement | — |
| P-33 — Vérification .gitignore ajoutée aux critères d'acceptation du Sprint 0 (06-PDR-bootstrap.md) | Doc | XS | — | — | Pour projets cibles avec code | — |
| P-34 — Calibrage empirique du seuil délégation sous-agent (>5 fichiers / >10K tokens) | Tuning | S | — | Données réelles | sdlc-token-usage.sh actif sur ≥ 5 sprints | — |
| P-35 — Réordonnancement Claude.md pour maximiser cache hit (stable en tête, volatile en fin) | Tuning | S | — | Mesure cache_read réelle | sdlc-token-usage.sh disponible sur ≥ 3 sprints | — |
| P-36 — Extension sdlc-token-usage.sh → package figé (diff + critères) pour Adversarial Review Couche 1 | Feature | S | — | Script de base validé | Sur un sprint Taille M/L réel | — |
| P-37 — 00-CONTEXT.md déclaré Index-guidé formellement (résorbe duplication invariants + carte fichiers) | Doc | S | — | — | Exécutable directement | — |
| P-38 — Déplacer commentaire goal-backward (Prop F) avant le bloc BDD optionnel dans 04-PDR §CA | Doc | XS | — | — | Exécutable directement | — |
| P-46 — Durée d'appel par outil vs `HALT-TIMEOUT` manuel (`Claude.md:31`, « sans sortie depuis > 60s ») — idée §5-2 de `docs/AUDIT-EXTERNE-strands-harness-vs-sdlc.md` (`AfterToolCallEvent.duration`) | Seed | S | — | — | Si ≥ 1 entrée `docs/LESSONS_LEARNED.md` ou `[SDLC_CANDIDATE]` remonté documente une commande bloquée > 60s que `HALT-TIMEOUT` n'a pas interceptée à temps | — |
| ECO-6 — Lexique ubiquitaire versionné (`E-05`, `specs/SPEC.md §Lexique`) · → regroupé dans P5 (Job search a déjà `doc/GLOSSAIRE.md`) | Doc | S | — | — | Moins urgent qu'ECO-2→4 — pas de déclencheur numérique, priorité éditoriale | — |
| ECO-2b — Frontmatter YAML + `disable-model-invocation: true` sur les 4 templates de skill (`E-16`) | Doc | S | — | Conflit avec C2 de `sdlc-validate.sh` | Différé au wrap-up ECO-2 (03/09/2026) : `---` doit être la 1ère ligne du fichier pour être reconnu par Claude Code, ce qui pousse le marqueur de version (`<!-- Template SDLC vX.Y -->`, actuellement lignes 1-3) au-delà de la fenêtre vérifiée par C2. Nécessite d'ajuster C2 (chercher le marqueur après un éventuel bloc frontmatter) dans le même sprint que le frontmatter — sinon régression sciemment introduite. | — |

**Règle de passage Later → Next :** déclencheur atteint OU décision humaine explicite.
**Renumérotation au merge (wrap-up SDLC-22) :** les items "Sprint Lean" reçus sous P-20/P-21/P-22
collisionnaient avec des IDs déjà attribués à des items différents — renumérotés en P-35/P-36/P-37
sur confirmation explicite. P-30 attribué à l'item §Next "Hook PreCompact" (référencé tel quel par
P-27 dans le contenu reçu, préfixe manquant dans le texte source).

---

## §Seuils métriques déclencheurs

> Seuils quantitatifs qui font passer un item Later → Next automatiquement.
> À définir après le premier sprint de mesure.

- À définir

---

## §Signaux faibles

> Canal informel pour idées non matures. Max 5 lignes.
> Critère de passage vers §Later : idée assez concrète pour écrire un contexte de 3 phrases.

- **Pipeline génération templates** (GSTACK .tmpl→.md) — si templates SDLC commencent à diverger entre versions ou projets, envisager un système de génération (template source → document final). Pas urgent, signal de déclenchement : dérive détectée dans ≥ 2 templates entre deux projets.
- **Diataxis pour documentation externe SDLC** — si le SDLC Toolkit est documenté pour d'autres équipes, structurer en tutorial/how-to/reference/explanation (GSTACK /document-generate). Déclencheur : décision de publication externe.
- **Timeline SDLC (events structurés)** — journal `sdlc-timeline.jsonl` pour trending retro longitudinal (sessions, durée, taille sprint). Déclencheur : cadence > 1 sprint/semaine ou ≥ 10 sprints mesurés.

---

## Tailles de référence

| Taille | Durée estimée | Exemples |
|--------|--------------|---------|
| XS | < 1h | Correction config, ajout d'une règle doc |
| S | 1-3h | Nouveau parseur simple, ajout d'un champ |
| M | 3h-1j | Nouveau module, refactor ciblé, audit |
| L | > 1j | Refonte architecture, nouveau pipeline |

---

## Historique — Sprints complétés

<!-- Déplacer ici les sprints terminés depuis §Now, avec leur tableau de livrables -->

| Item | Type | Taille | Sprint | Livrables |
|------|------|--------|--------|-----------|
| SDLC-33 — Mémoire de reprise multi-sprints (coupé après le lot 1b ; lots 2-3 → SDLC-34) | Feature | L | SDLC-33 (20/11/2026) | `13-reprise-SKILL-TEMPLATE.md` → `/reprise`, `.claude/reprise.md` non versionné · `01` v2.9 : R-26/R-56/R-57 déplacés, `CLAUDE.md` bootstrappé 368 → 336 lignes · C12 marqueur `Statut` (33 specs) · `/reprise` installé dans ce dépôt, déployé par `sdlc-init.sh`, `/sdlc-sync` (`04b` v2.2) et `sdlc-delta.sh` (version complète lue) · `M-PROC-55` · v2.0+SDLC-33 |
| SDLC-34 — Suite de l'agrégation des remontées Job search (lots 2, 3, 4 de SDLC-33) | Feature | L | SDLC-34 (20/11/2026) | Maison des dettes (`03`, `05`) · file `docs/REMONTEE_SDLC.md` (`03`, `09`, `sdlc-init.sh`, `04b`, `sdlc-delta.sh`) · hook `pkill -f`/`pgrep -f` non ancré + pre-commit optionnel (`08`) · une source par fait, SPEC fait foi, réglages locaux de chemin · `CLAUDE.md` bootstrappé 336 → 327 lignes · `M-PROC-56`→`61`, `M-HOOKS-09` · bilan de report 51/51 · v2.0+SDLC-34 |
| `/retrospective` — Sprints SDLC-Audit-Strands-Harness→SDLC-34 (9 sprints + 2 remontées, seuil de 5 dépassé) + `/doctor prompt-audit` | Revue | S | 20/11/2026 (hors bump) | `LL-T16` nouveau (champ « Modèle exécutant » jamais rempli) · `LL-T14` récidive après graduation · `LL-T10` clos · `LL-T05`/`LL-T15` qualifiés · graduation chemins réels → `M-PROC-62` (`docs/CLAUDE_PROJECT.md`) · hook ELAG-1 rejeté · Fix post-rétro et P-15 en §Next · prompt-audit : 8 constats, diff proposé non appliqué |
| SDLC-35 — Hygiène post-rétro (Fix post-rétro 20/11 + alignement du `CLAUDE.md`) | Fix | S/M | SDLC-35 (20/11/2026) | C12 « Modèle exécutant » des specs ouvertes · `sdlc-delta.sh` réparé + 4 cas · relance des totaux au §3.5 (`03` v2.4) · `12` v1.1 état du dépôt · `CLAUDE.md` 373 → 338 lignes (R-26, R-56, R-49) · notes de `07` replacées · v2.0+SDLC-35 |
| SDLC-36 — Le bootstrap déploie `/help` ; skills attendus lus dans les templates | Fix | XS/S | SDLC-36 (09/12/2026) | `sdlc-init.sh` copie `11` · test : liste attendue lue dans les templates + cas rouge `14-demo` · `sdlc-delta.sh` et `04b` v2.4 inventorient `/help` · `M-ARCH-11` · v2.0+SDLC-36 |
| SDLC-37 — Trois familles : `modele/templates/`, `modele/skills/`, skills autonomes ; README méta-projet | Doc | M | SDLC-37 (11/12/2026) | 11 fichiers déplacés · scripts et tests lisent les deux répertoires (compteurs, garde « répertoire vide ») · README « Un méta-projet » + « Trois familles » · `M-ARCH-12` · SDLC-38/39/40 en §Next |
| SDLC-41 — README : la méthode à deux surfaces, les dérives corrigées, deux dépôts | Doc | M | SDLC-41 (13/12/2026) | README réécrit (méthode, dix dérives, trois boucles, dépôt `skills`) · page « Les dix mécanismes » · historique retiré du README (`M-PROC-63`) · mises à jour de `M-SCOPE-04` et `M-ARCH-12` · v2.0+SDLC-41 |
| SDLC-42 — `sdlc-delta.sh` lit le toolkit dont il fait partie | Fix | XS/S | SDLC-42 (13/12/2026, hors bump) | `SDLC_SRC` = répertoire du script, plus `$HOME/Downloads/Sandbox/SDLC` · 3 cas « toolkit déplacé » dans `tests/sdlc-init-test.sh` (83 cas) · note sous `M-ENV-01` |
| SDLC-43 — `/wrap-up` découpé en fichiers d'étapes (P-15) | Refactor | M | SDLC-43 (13/12/2026) | `SKILL.md` court + 5 fichiers `etapes/` (gabarit `03` v2.6 et skill installé) · livraison par `sdlc-init.sh`, inventaire par `sdlc-delta.sh` et `/sdlc-sync` v2.6 · C2, C4, C6, C10 voient les étapes · `/retrospective` laissé en un fichier (sous la limite) · `M-ARCH-14` · v2.0+SDLC-43 |
| SDLC-44 — `/wrap-up` étape 3 : plus de « ✅ spec propre » sur une spec absente ou vide | Fix | XS/S | SDLC-44 (13/12/2026) | `3-documentation.md` v2.7 et skill installé · commande livrée testée sur 4 specs · note sous `M-PROC-21` · v2.0+SDLC-44 |
| ELAG-4 — Import élagage : dispositions étayées par ELAG-2/ELAG-3 de Job search appliquées règle par règle | Doc | L | ELAG-4 (19/11/2026) | `01` v2.8 / `02` v2.3 : `CLAUDE.md` bootstrappé 499 → 368 lignes, 25 376 → 18 099 octets hors ligne de version, 134 → 107 règles · contrôle C11 (budget à cliquet, `M-PROC-49`) · `M-PROC-49`, `50`, `51`, `53`, `54`, `M-TMPL-10` · `04` v2.6 (modèle exécutant, règles visées) · `09` v2.1 · prompt-audit avant/après sans contradiction nouvelle · site `docs/` aligné hors bump (`9cedd2d`) |
| ELAG-1b — Fix bootstrap : le projet bootstrappé reçoit les mécanismes que la prose promet | Fix | M | ELAG-1b (19/11/2026) | `tests/sdlc-init-test.sh` (49 cas, vu rouge 11/49) · hooks extraits de `08` (source unique), regex de poussée forcée, `pre-compact.sh`, `.gitignore`, frontmatter des skills, dates en placeholder, marqueur courant · `CLAUDE.md` (projets et repo) · C2 après frontmatter · `M-ARCH-10` |
| ELAG-3 *(externe — exécuté dans Job search)* — Agrégation de l'usage réel des règles | Spike | M | ELAG-3 (clos 14/11/2026, pas de 2ᵉ fenêtre) | 15 sprints dont 9 M/L · 156 IDs · 10 retirées, 3 fondues, 6 déplacées · issue par défaut (D-GOV-01 règle 7) appliquée règle par règle, sur la redondance et non sur la seule absence de trace · Job search `CLAUDE.md` v3.19 (`7da06ce`) · table copiée en `specs/Sprints/ELAG-3-table-verdict-jobsearch.md` · 2 propositions SDLC : 6 R-JS, limite `M-PROC-50` · 12 règles portant un défaut du prompt-audit |
| ELAG-2 *(externe — exécuté dans Job search)* — Mesure d'usage réel des règles | Spike | M | ELAG-2 (20/10/2026, Job search `ebf210d`) | `AUDIT-ELAGAGE-2.md` (Job search) : 166 règles · 87 `R-NN` présents (+6 hors unité) / 41 absents / 66 `R-JS` locales · volet absence 5/6 groupes observés · R-13 confirmé provisoire, R-83 infirmé, 5 en attente d'ELAG-3 · collecte d'usage ouverte jusqu'au 17/11/2026 · mené **avant** ELAG-1b : la condition réelle (`CLAUDE.md` chargé) était remplie localement |
| ELAG-1 — Audit d'élagage théorique du modèle | Spike | M | ELAG-1 (20/10/2026) | `specs/Sprints/AUDIT-ELAGAGE-1.md` (grille 134 règles `R-NN`, 8 décisions rédigées non appliquées) · constats bootstrap → `ELAG-1b` · `LL-T15` |
| ECO-8 — Suite de tests du validateur au wrap-up + C8 sur `tests/` | Fix | S | ECO-8 (24/09/2026) | `sdlc-validate.sh` C8 (`tests/*.sh`) · `tests/sdlc-validate-test.sh` (16 cas) · `03-wrap-up-SKILL-TEMPLATE.md` v2.0 + skill vivant §3.5 · `00-CONTEXT.md` v2.0 §4 · `M-PROC-40` → Mise à jour |
| ECO-7 — Durcissement `sdlc-validate.sh` | Fix | S | ECO-7 (23/09/2026) | `tests/sdlc-validate-test.sh` (nouveau, 15 cas, 1 RED par contrôle) · `sdlc-validate.sh` : `SDLC_VALIDATE_ROOT`, C3 au grain ligne (`C3_LINE_EXCEPTIONS`), en-têtes `# Incident :`, `→ Correctif :` · `M-PROC-40` → Mise à jour · origine : `specs/Sprints/PASSE-A-couche-validation.md` |
| P-45 — Import audit Strands Harness (R3 + R4) | Doc | S | SDLC-Import-Strands-Harness (23/09/2026) | `02-STANDARDS-TEMPLATE.md` v2.1 (exemples agent/LLM, 4 Q/R sur 5) · `08-hooks-TEMPLATE.md` v1.4 (tableau rôle des hooks + correction `exit 1` non bloquant) · `M-TMPL-09` · Seed P-46 (HALT-TIMEOUT) |
| SDLC-Audit-Strands-Harness — Audit externe Strands Harness (AWS) vs modèle SDLC | Revue | S | SDLC-Audit-Strands-Harness (23/09/2026) | `docs/AUDIT-EXTERNE-strands-harness-vs-sdlc.md` — 1er audit au gabarit 12 (+ verdict `ADAPTER`) · 5 recommandations : 1 IMPORTER / 1 ADAPTER / 3 REJETER · `M-TMPL-09` rédigé, non reporté · P-45 §Later · aucun template modifié |
| SDLC-32 — Rappel 4a-4d dans le PDR, réévaluation `LL-T05` | Doc | XS | SDLC-32 (22/09/2026) | Encart 4 lignes `04-sprint-PDR-TEMPLATE.md §Handoff` · clôt `SDLC_CANDIDATE` SDLC-16 et `LL-T05` (2 occurrences, résolu sans mécanisation) · `M-TMPL-08` |
| SDLC-31 — `/retrospective` (SDLC-28→SDLC-30) | Revue | S | SDLC-31 (22/09/2026) | `LL-T14` gradué (`M-PROC-48`) · `LL-T05` réévalué · `SDLC_CANDIDATE` SDLC-16/SDLC-18 tranchés (`SD-5`) — sprints Fix dédiés à suivre |
| [SDLC_CANDIDATE] Normalisation `README.md §Structure du repo` — clos, pas repris | Doc | XS | Fix (22/09/2026) | 2 inexactitudes corrigées (scripts groupés, `docs/` résumé, `LICENSE`/`specs/`/`.claude/` ajoutés) · C6 reste à 2 listes, décision tranchée plutôt que 3e liste — contredirait le principe anti-duplication de `00-CONTEXT.md §1` (ECO-2) · `M-PROC-47` |
| SDLC-30 — Rattrapage `SPEC.html` / `MODE-OPERATOIRE.html` (figés à v1.4 depuis 23 versions) | Doc | L | SDLC-30 (21/09/2026) | Marqueur de version + carte des 14 fichiers/5 scripts dans les 2 HTML · contrôle `check_c10` (`M-PROC-46`) — testé sur les 2 HTML d'origine (❌) et 4 fixtures isolées · `SPEC.html` table des 74 décisions remplacée par un résumé de 6 familles renvoyant à `07-DECISIONS-SDLC.md` · rendu vérifié par captures Chromium headless |
| P-22 — `12-audit-externe-TEMPLATE.md` (renuméroté 10→12, collision `10-AMONT-TEMPLATE.md`) | Doc | XS | SDLC-29 (04/09/2026) | 7 sections, tableau 6 axes, verdicts `IMPORTER/REJETER/INVESTIGUER/MERGER` — squelette repris de `docs/AUDIT-EXTERNE-gstack-vs-sdlc.md §7` · `M-TMPL-07` · `00-CONTEXT.md`/`specs/SPEC.md §Modules` mis à jour |
| P-27 — `sprint-memory.md` documenté comme mécanisme de reprise + P-39 (déjà résolu, retiré) | Doc | S | SDLC-28 (04/09/2026) | Correction de 2 citations fautives dans `Claude.md`/`01-Claude-md-TEMPLATE.md §Mémoire de sprint` (`M-HOOKS-XX`→`M-HOOKS-08`, `Étend M-PROC-13`→`M-PROC-10`) · nouvelle carte `docs/MODE-OPERATOIRE.html §Concepts clés` (« Reprise après coupure ») · sous-bloc `→ Mise à jour` sous `M-HOOKS-08` · `P-39` confirmé déjà résolu par la discipline de sync skill/template appliquée depuis GSD-V2, retiré sans code |
| `/retrospective` — Sprints ECO-3→ECO-5 (2 sprints d'écart, déclenchée manuellement) | Revue | S | SDLC-27 (03/09/2026) | Garde-fou traçabilité `sprint-memory.md` (`M-PROC-44`, `LL-T08` gradué 4e occurrence) · rappel fenêtre `grep -A` dans `04-sprint-PDR-TEMPLATE.md` (`LL-T12` nouveau) · index `LESSONS_LEARNED` recompté (`LL-T10` 2e occurrence) · 2 vieux `SDLC_CANDIDATE`/`HOOK_CANDIDATE` clos (SDLC-16/17 hook `SessionStart` invalidé par `ECO-5` ; rationalisations HALT + fusion clause déjà livrées SDLC-19 ; `test -f spec` déjà couvert par `M-HOOKS-04`) |
| P-20 — Hook SessionStart, rescopé en documentation `.claude/rules/` | Doc | S | ECO-5 (03/09/2026) | `01-Claude-md-TEMPLATE.md` v2.4 §Tokens (+bullet `.claude/rules/`, seuil ~200 lignes + frontière `paths:` réelle) · `M-TMPL-06` · hook `SessionStart` et self-split de ce repo écartés après vérification factuelle (`Claude.md` recharge déjà nativement à startup/resume/clear/compact ; aucune frontière `paths:` naturelle dans ce repo) · `LL-T05` non touché (décision utilisateur explicite) |
| ECO-4 — Durcissement PDR (`E-13(b)`+`E-14`+`E-06`+`E-07`) | Doc | S | ECO-4 (03/09/2026) | `04-sprint-PDR-TEMPLATE.md` v2.2 §Pas de placeholders · grep d'enforcement wrap-up étendu (`03-wrap-up-SKILL-TEMPLATE.md` v1.8 + skill vivant) · `01-Claude-md-TEMPLATE.md` v2.3 §Auto-revue du plan + champ `[coût si faux]` + règle de précédence ledger/git · `M-PROC-43` · `E-07` infirmé pour moitié après vérification factuelle · `LL-T07` clos (carve-out `pre-tool-bash.sh` élargi à `sprint-memory.md`, hors PDR initial sur aval explicite) · `LL-T08` seuil de surveillance atteint (3e occurrence) · nouveau `LL-T11` |
| ECO-3 — Barre qualité chiffrée et cliquet de contexte | Doc | M | ECO-3 (03/09/2026) | `02-STANDARDS-TEMPLATE.md` v2.0 §Barre qualité (seuils, plancher anti-affaiblissement, cliquet M1 10%, exceptions) · règle absolue anti-affaiblissement (`Claude.md`/`01-Claude-md-TEMPLATE.md`) · DoD référencée (`04-PDR`, `03-wrap-up`) · `M-PROC-42` · `E-04` infirmé après vérification factuelle |
| `/retrospective` — Sprints SDLC-21→ECO-2 (8 sprints d'écart) | Revue | S | SDLC-26 (03/09/2026) | Index `LESSONS_LEARNED` recompté (`LL-T03` 2→4, `LL-T04` 1→7) · `LL-T04` gradué → `Claude.md §Analyse` + `01-Claude-md-TEMPLATE.md` v2.1 (`M-PROC-41`) · 3 nouveaux patterns `LL-T08/09/10` · `LL-T05`/`LL-T07` différés avec déclencheur nommé · `§Métriques de rétro` (M1/M2/token usage) |
| ECO-2 — Rédaction des templates (description = déclenchement, forme selon type d'échec) | Doc | S | ECO-2 (03/09/2026) | `00-CONTEXT.md` v1.7 §5 (E-08 + E-09, exemples SDLC) · en-tête `04b-sdlc-sync-SKILL-TEMPLATE.md` réécrit · `M-TMPL-05` · ligne `/help` §4 (E-17) · `E-16` écarté après vérification factuelle → `ECO-2b` §Later |
| ECO-1 — `sdlc-validate.sh` — vérification exécutable du modèle (8 contrôles tier 1) | Feature | M | ECO-1 (02/09/2026) | `sdlc-validate.sh` (nouveau, registre extensible) · Étape 3.5 wrap-up (template + skill vivant) · `00-CONTEXT.md` v1.6 · `README.md` (défaut C1 corrigé) · `M-PROC-40` · `specs/Sprints/ANALYSE-SKILLS-ECOSYSTEM.md` (26 patterns) · ECO-2→4 débloqués §Next, ECO-6 §Later |
| SDLC-25 — Migration `doc/` → `docs/` + publication du site de documentation (GitHub Pages) | Feature | M | SDLC-25 (02/07/2026) | `docs/` (renommage `git mv` + site statique multi-pages) · `M-ARCH-09` · `00-CONTEXT.md` v1.5 · `specs/SPEC.md §Modules` · Adversarial Review wrap-up : 6 défauts corrigés (fidélité historique README, compte fichiers M-ARCH-09, numérotation nav.json, version/historique site) |
| SDLC-Audit-GSTACK — Audit externe GSTACK v1.58.4.0 vs modèle SDLC | Revue | M | SDLC-Audit-GSTACK (25/06/2026) | `docs/AUDIT-EXTERNE-gstack-vs-sdlc.md` (20 recommandations : 4 IMPORTER/7 INVESTIGUER/2 MERGER/7 REJETER) · P-22 §Later→§Next · P-40–P-44 §Later · 3 signaux faibles |
| SDLC-GSD-V2 — Import GSD Vague 2 (graduation auto, hot/cold SESSION_BRIDGE, hypothesis tracking) | Doc | M | SDLC-GSD-V2 (25/06/2026) | `09-retrospective-SKILL-TEMPLATE.md` v1.8 (+GRADUATION auto) · `03-wrap-up-SKILL-TEMPLATE.md` v1.6 (+§Actif/§Archive +archivage conditionnel +hypothesis tracking) · `01-Claude-md-TEMPLATE.md` v2.0 (+awk §Actif) · `M-PROC-39` |
| SDLC-GSD-V1 — Import GSD Vague 1 (6 patterns) | Doc | M | SDLC-GSD-V1 (24/06/2026) | `01-Claude-md-TEMPLATE.md` v1.9 (+/fast) · `03-wrap-up-SKILL-TEMPLATE.md` v1.5 (+STATELESS) · `04-sprint-PDR-TEMPLATE.md` v2.0 (+goal-backward +SPIDR +Signaux L) · `05-ROADMAP-TEMPLATE.md` v1.1 (+Seed) · `M-PROC-38` |
| P-30 — Hook PreCompact × sprint-memory.md | Feature | S | SDLC-23 (21/06/2026) | `.claude/hooks/pre-compact.sh` · 2 entrées `settings.json` (matcher manual/auto) · 7e type `CHECKPOINT` (`Claude.md`, `01-Claude-md-TEMPLATE.md`) · `08-hooks-TEMPLATE.md` v1.3 §PreCompact · `M-HOOKS-08` |
