# Les dix mécanismes

Classés par importance : les cinq premiers jouent dans chaque sprint, les deux suivants d'un sprint à l'autre, les trois derniers sur le modèle lui-même. Ils s'appliquent côté Claude Code ; la répartition du travail avec Claude.ai est décrite dans [Deux surfaces](#deux-surfaces). Les numéros cités seuls (`01`, `08`…) désignent les fichiers de `modele/templates/`.

---

## 1. Pas de conclusion sans preuve

Chaque session suit le même contrat, écrit dans `CLAUDE.md` : analyse à partir du code réel, demande d'aval, code, test, clôture. Sans aval explicite, l'agent s'arrête après l'analyse. La demande d'aval donne un niveau de confiance et un verdict `PASS / CONCERNS / FAIL` ; un `FAIL` renvoie à l'analyse au lieu de demander l'aval.

Un plan de test sans commande exacte est invalide : « vérifier que X fonctionne » n'est pas un test. Un test ne passe au vert que si sa sortie a été vue dans la session ; un souvenir, une supposition ou une inférence ne valent pas vérification. L'exigence vaut aussi pour les faits : la description de l'utilisateur est une hypothèse à vérifier, et tout total écrit dans un livrable est relancé par sa commande au moment de l'écrire.

Le flux varie selon le travail (évolution, bug, tuning, revue) ; une correction qui tient en une phrase et moins de deux minutes, hors module partagé, se passe de PDR.

*Où :* `01` §Règles absolues, §Analyse, §Test · invariant INV-1 · voir [le cycle de sprint](#cycle-sprint).

## 2. Des arrêts nommés, des gardes mécaniques

Cinq conditions `HALT` arrêtent l'agent pendant son raisonnement et le renvoient à l'humain : dépendance absente du PDR, même échec trois fois sans diagnostic, hypothèse du PDR contredite par le code, périmètre dépassé, `timeout` atteint. Les hooks agissent à un autre moment : ils bloquent une commande avant qu'elle s'exécute. Le gabarit bloque par défaut la poussée forcée, le `rm` récursif sur la racine, le dépôt ou un dossier critique, `pkill -f` à motif non ancré, et toute entrée qu'il ne sait pas lire ; une règle de permission `deny` double la poussée forcée. Ses autres règles sont livrées désactivées (`[ACTIVER si…]`) et ne s'activent que sur une contrainte réelle du projet, chacune avec sa décision `D-HOOK-NN`.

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
