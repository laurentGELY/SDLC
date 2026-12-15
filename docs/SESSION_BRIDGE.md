# SESSION_BRIDGE — Contexte inter-session
<!-- §Actif : ≤ 3 entrées récentes — chargé automatiquement au §Démarrage -->
<!-- §Archive : entrées plus anciennes — chargé sur demande explicite uniquement -->

## §Actif

### [Sprint SDLC-46 — hook-racine] · 2026-12-14
**Commit :** commit unique de wrap-up `fix(hooks): SDLC-46 …` sur `main`, parent `b7ae470` (non poussé à la clôture)
**Bloquants en suspens :** aucun ; deux observations humaines après push dans `.claude/reprise.md` (`CHECKPOINT` sur un vrai `/compact`, refus depuis `specs/` dans une session neuve).
**Fil fonctionnel :** Les hooks du modèle et de ce dépôt sont déclarés depuis `"$CLAUDE_PROJECT_DIR"` avec `onFailure: block` sur `PreToolUse` ; `pre-compact.sh` lit `trigger` ; les sections d'installation ne bloquent plus une simple mention ; l'inventaire marque `**relatif**` `skills`, Job search et LettreInfo (`M-HOOKS-11`). En §Next : report dans ces trois dépôts, puis SDLC-47 (P1b).

### [Sprint SDLC-45 — hook-durci] · 2026-12-14
**Commit :** commit unique de wrap-up `fix(hooks): SDLC-45 …` sur `main`, parent `5a3a3e1` (non poussé à la clôture)
**Bloquants en suspens :** aucun ; trois actions humaines d'après push dans `.claude/reprise.md` §Échéances (règles `deny` à observer, copie de l'inventaire à supprimer, bilan à transmettre à `skills`).
**Fil fonctionnel :** Le hook livré (`08` v1.8) et celui de ce dépôt (2.3.0) bloquent les six contournements connus et refusent une entrée illisible, 4 règles `deny` doublent la poussée forcée, et `sdlc-inventaire.sh` mesure chaque projet (`M-HOOKS-10`, `M-PROC-64`). En §Next : P1, report dans chaque projet, Job search d'abord.

### [Sprint SDLC-44 — spec-propre] · 2026-12-13
**Commit :** commit unique de wrap-up `fix(wrap-up): SDLC-44 …` sur `main`, parent `f87d5a1` (non poussé à la clôture)
**Bloquants en suspens :** aucun.
**Fil fonctionnel :** L'étape 3 de `/wrap-up` n'affiche « ✅ spec propre » que sur une spec lue, non vide et sans marqueur ; la commande livrée aux projets est exécutée par `tests/sdlc-init-test.sh`. En §Next : SDLC-38, SDLC-39, SDLC-40.

## §Archive

### [Sprint SDLC-43 — wrap-up-etapes] · 2026-12-13
**Commit :** commit unique de wrap-up `refactor(wrap-up): SDLC-43 …` sur `main`, parent `fb345bd` (non poussé à la clôture)
**Bloquants en suspens :** aucun.
**Fil fonctionnel :** `/wrap-up` est un `SKILL.md` court (déroulé, règles bloquantes) et cinq fichiers `etapes/` lus un par un, livrés au bootstrap et contrôlés par C2, C4, C6 et C10 (`M-ARCH-14`) ; `/retrospective` reste en un fichier. En §Next : SDLC-38, SDLC-39, SDLC-40 et le Fix du faux « ✅ spec propre » de l'étape 3.

### [Sprint SDLC-42 — delta-chemin] · 2026-12-13
**Commit :** commit unique de wrap-up `fix(delta): SDLC-42 …` sur `main`, parent `50bbd77` (non poussé à la clôture)
**Bloquants en suspens :** aucun.
**Fil fonctionnel :** `sdlc-delta.sh` lit le toolkit dont il fait partie, où qu'il soit installé ; 3 cas « toolkit déplacé » le vérifient (note sous `M-ENV-01`). Hors bump : version courante `v2.0+SDLC-41`. SDLC-41 est soldé (README, site et réglages GitHub contrôlés après push). En §Next : SDLC-38, SDLC-39, SDLC-40, P-15.

### [Sprint SDLC-41 — readme-deux-surfaces] · 2026-12-13
**Commit :** commit unique de wrap-up `docs(readme): SDLC-41 …` sur `main`, parent `e20f218` (non poussé à la clôture)
**Bloquants en suspens :** aucun. Action humaine après le push : voir le diagramme du README sur GitHub et appliquer les réglages du texte J de la spec (description, site, topics) — échéance dans `.claude/reprise.md`.
**Fil fonctionnel :** Le README et le site présentent la méthode à deux surfaces (Claude.ai pilote, Claude Code exécute et prouve), les dix mécanismes (`docs/pages/concepts.md`) et la frontière avec le dépôt `skills` ; l'historique ne vit plus que dans `CHANGELOG.md` et `docs/pages/versions.md` (`M-PROC-63`). En §Next : SDLC-38, SDLC-39, SDLC-40, P-15 et le Fix `sdlc-delta.sh` (chemin en dur).

### [Sprint SDLC-37 — trois-familles] · 2026-12-11
**Commit :** commit unique de wrap-up `docs(modele): SDLC-37 …` sur `main`, parent `5cbf324` (non poussé à la clôture)
**Bloquants en suspens :** aucun. Action humaine après fusion : étendre le filtre GitHub du projet Claude.ai « SDLC » à `/modele/` et retirer les anciens chemins racine (sinon le projet perd les 11 fichiers déplacés).
**Fil fonctionnel :** Les templates que chaque projet adapte vivent dans `modele/templates/` (numéros conservés), les skills copiés tels quels dans `modele/skills/<nom>/SKILL.md`, les skills autonomes dans le dépôt `skills` (`M-ARCH-12`) ; scripts et tests lisent les deux répertoires, et un bootstrap produit les mêmes fichiers qu'avant. Prochains sprints prêts en §Next : SDLC-38 (catalogue des skills autonomes), SDLC-39 (contrat des sections), SDLC-40 (sortir les adaptations de `wrap-up`/`reprise`), P-15 débloqué.

### [Sprint SDLC-36 — deploiement-help] · 2026-12-09
**Commit :** wrap-up de la branche locale `sdlc-36` (lot `36c124c`, réapplication du commit Claude.ai `3677756`) — fast-forward vers `main` et push à la demande de l'humain
**Bloquants en suspens :** aucun.
**Fil fonctionnel :** Un projet bootstrappé reçoit désormais un skill par template `NN-*-SKILL-TEMPLATE.md`, `/help` compris (promis depuis SDLC-11, jamais livré), et `tests/sdlc-init-test.sh` lit cette liste dans les templates — un template de skill non déployé fait échouer le test (`M-ARCH-11`) ; un projet existant récupère `/help` par `/sdlc-sync` (`04b` v2.4, `sdlc-delta.sh`). Prochain sprint prêt : P-15 (§Next) ; l'échéance Job search du 2026-12-04 reste ouverte dans `.claude/reprise.md`.

### [Sprint SDLC-35 — hygiene-post-retro] · 2026-11-20
**Commit :** wrap-up de la branche `sdlc-35` (lot `df4d063`), intégrée à `main` en fast-forward
**Bloquants en suspens :** aucun.
**Fil fonctionnel :** Après la `/retrospective` et le prompt-audit du 20/11, C12 exige « Modèle exécutant » dans toute spec ouverte, `sdlc-delta.sh` est réparé et testé, le wrap-up fait relancer chaque total cité, et le `CLAUDE.md` de ce dépôt est aligné sur `01` v2.10 (338 lignes, plus de doublon avec `/reprise`). Prochain sprint prêt : P-15 (wrap-up et rétro en fichiers d'étapes, `03` à 511 lignes) ; échéance du 2026-12-04 dans `.claude/reprise.md` (validation terrain dans Job search).

### [Sprint SDLC-34 — suite-agregation-remontees] · 2026-11-20
**Commit :** wrap-up de la branche `sdlc-34` (lots `1af91e1`, `72abdc6`, `999b68d`), intégrée à `main` en fast-forward et poussée
**Bloquants en suspens :** aucun.
**Fil fonctionnel :** Les remontées Job search agrégées par SDLC-33 sont toutes livrées ou tranchées (bilan de report 51/51 dans la spec SDLC-34) : chaque dette ouverte au wrap-up cite sa maison, les `[SDLC_CANDIDATE]` d'un projet vont dans `docs/REMONTEE_SDLC.md` (créée au bootstrap, comptée à chaque rétro), le hook bloque `pkill -f`/`pgrep -f` non ancré, `/sdlc-sync` reconnaît les chemins locaux ; le `CLAUDE.md` d'un projet neuf fait 327 lignes (cliquet C11). Aucun sprint prêt en §Next ; seul écart connu : le `CLAUDE.md` de ce dépôt garde R-26/R-56/R-57/R-49/R-35 (ROADMAP §Later) ; validation terrain dans Job search attendue (échéance du 2026-12-04 dans `.claude/reprise.md`).

### [Sprint SDLC-33 — agregation-remontees-jobsearch (coupé après le lot 1b)] · 2026-11-20
**Commit :** wrap-up de la branche `sdlc-33` (lots `84b5e57`, `f4fbdb6`, lot 0 `ecb1b15`), à intégrer à `main` en fast-forward ; push par l'humain
**Bloquants en suspens :** aucun.
**Fil fonctionnel :** Le modèle a une mémoire de reprise multi-sprints : le skill `/reprise` (`13`) tient dans `.claude/reprise.md` (non versionné, unique pour toutes les copies de travail) ce qui reste à faire pour chaque sprint ouvert, et chaque spec porte `Statut : ouvert|clos — date` en ligne 1, contrôlé par C12 ; il est installé dans ce dépôt (premier usage : `/reprise init`), déployé aux projets neufs (`sdlc-init.sh`) et mis à jour (`/sdlc-sync` `04b` v2.2, `sdlc-delta.sh`, qui lit maintenant la version complète). Le `CLAUDE.md` d'un projet neuf fait 336 lignes (cliquet C11) ; prochain sprint prêt : SDLC-34 (lots 2-3 de SDLC-33, en §Next) — seul écart connu : le `CLAUDE.md` de ce dépôt garde R-26/R-56/R-57 en double avec `/reprise` (ROADMAP §Later, ligne créée ce sprint).

### [Sprint ELAG-4 — import-elagage] · 2026-11-19
**Commit :** `e18e6c0` — wrap-up de la branche `elag-4` (lots `2e911ef`, `1e8a8b9`, `00586fb`, `08ac2bf`), intégrée à `main` en fast-forward et poussée le 19/11 · `9cedd2d` (20/11) : site `docs/` aligné sur ELAG-4 (`SPEC.html`, `standards.md`, `decisions.md`), hors bump
**Bloquants en suspens :** aucun.
**Fil fonctionnel :** Le `CLAUDE.md` d'un projet neuf fait 368 lignes (499 avant), élagué règle par règle selon les verdicts de Job search, et le contrôle C11 de `sdlc-validate.sh` (cliquet, `M-PROC-49`, octets comptés hors ligne de version) empêche toute croissance : tout ajout dans `01` retire ou déplace une règle de même taille, citée par son `R-NN`. Prochain sprint prêt : SDLC-33 lots 1 à 3 (en §Next) ; les constats hors périmètre des deux prompt-audits attendent en §Later. Seul écart connu avec le modèle : le `CLAUDE.md` de ce dépôt (384 lignes) garde les règles retirées de `01` (ROADMAP §Later).

### [Sprint ELAG-1b — fix-bootstrap] · 2026-11-19
**Commit :** wrap-up de la branche `elag-1b` (lots `a9e58e9`, `dec1147`, `09b38fa`, `eb0b6a2`), intégrée à `main`
**Bloquants en suspens :** aucun. Test C validé le 19/11/2026 : dans une session neuve, `CLAUDE.md` (ex-`Claude.md`, renommé ce sprint) fait partie du contexte initial.
**Fil fonctionnel :** Un projet bootstrappé reçoit désormais `CLAUDE.md`, des hooks extraits de `08` (source unique) qui bloquent toutes les poussées forcées et laissent passer les commandes légitimes, `pre-compact.sh`, un `.gitignore`, des skills à frontmatter et des gabarits datés par placeholder — vérifié par `tests/sdlc-init-test.sh` (49 cas) à chaque wrap-up (`M-ARCH-10`). Prochain sprint prêt : ELAG-4 (`specs/Sprints/sprint-ELAG-4-import-elagage.md`, en §Next) ; effet de bord accepté jusque-là : un projet neuf charge les 499 lignes de `01`.

### [Session 19/11 — préparation ELAG-1b, ELAG-4, SDLC-33 + lot 0 de SDLC-33] · 2026-11-19
**Commit :** `3038808` (3 PDR) · `ecb1b15` (lot 0 de SDLC-33, hors bump)
**Bloquants en suspens :** `Claude.md` de ce dépôt toujours **non chargé** sous Linux (lire ce fichier et `Claude.md` à la main au démarrage) ; hook vivant : la regex `--force` bloque à tort une commande Bash qui contient littéralement une poussée forcée (construire la chaîne en deux morceaux). Les deux sont corrigés par ELAG-1b.
**Fil fonctionnel :** Remontées de Job search confrontées à son dépôt (`~/Downloads/Sandbox/JobSearch`, lisible en local) et réparties entre trois PDR, toutes questions tranchées par Laurent le 19/11 : `specs/Sprints/sprint-ELAG-1b-fix-bootstrap.md` (9 défauts du bootstrap mesurés sur un bootstrap jetable), `specs/Sprints/sprint-ELAG-4-import-elagage.md` (dispositions règle par règle, 8 décisions d'ELAG-1, contrôle de budget), `specs/Sprints/sprint-SDLC-33-agregation-remontees-jobsearch.md` (PDR Claude.ai corrigé, lot 0 fait). Job search tient désormais une file unique `doc/REMONTEE_SDLC.md` ; chaque PDR porte son bilan de report. **Ordre :** ELAG-1b → ELAG-4 → SDLC-33 lots 1 à 3. **Prochaine action :** démarrer ELAG-1b (§Démarrage, puis écrire `tests/sdlc-init-test.sh` et le voir rouge avant tout correctif).

### [Sprint ELAG-1 — audit-elagage-theorique] · 2026-10-20
**Commit :** `docs(sdlc): Spike ELAG-1 — audit d'élagage théorique` (`git log --oneline -1 -- specs/Sprints/AUDIT-ELAGAGE-1.md`)
**Bloquants en suspens :** le hook installé par `sdlc-init.sh:336` est inopérant (lit `input`), et `Claude.md` n'est pas chargé sous Linux (`CLAUDE.md` attendu) — dans ce repo comme dans les projets bootstrappés. Correction prévue par `ELAG-1b` (§Next), aucune modification faite.
**Fil fonctionnel :** `specs/Sprints/AUDIT-ELAGAGE-1.md` classe les 134 règles d'un projet bootstrappé (`R-NN` : 61 GARDER, 23 FUSIONNER, 23 DÉPLACER, 20 MÉCANISER, 7 retraits provisoires) et rédige 8 décisions provisoires (`M-ARCH-10`, `M-PROC-49`→`54`, `M-TMPL-10`), aucune reportée dans `07-DECISIONS-SDLC.md`. Ordre décidé : `ELAG-1b` Fix bootstrap → `ELAG-2` mesure d'usage dans Job search, avec cette grille → « Import élagage » (§Later).

### [Sprint ECO-8 — suite-dans-wrapup] · 2026-09-24
**Commit :** 16075ab
**Bloquants en suspens :** aucun
**Fil fonctionnel :** L'Étape 3.5 du wrap-up (skill vivant + `03-wrap-up-SKILL-TEMPLATE.md` v2.0) et la checklist `00-CONTEXT.md §4` lancent `bash tests/sdlc-validate-test.sh` (16/16) en plus de `bash sdlc-validate.sh` (10/10) ; C8 vérifie aussi `tests/*.sh`. Le `SDLC_CANDIDATE` d'ECO-7 est implémenté pour (a) et (b) ; (c) — établir l'état du repo avant toute lecture de source externe — reste ouvert dans `docs/LESSONS_LEARNED.md`.

### [Sprint ECO-7 — durcissement-validate] · 2026-09-23
**Commit :** 437ca42
**Bloquants en suspens :** aucun
**Fil fonctionnel :** `sdlc-validate.sh` a sa suite de tests (`bash tests/sdlc-validate-test.sh` → 15/15 : chaque contrôle C1→C10 vu rouge sur un défaut injecté dans une copie du dépôt, via `SDLC_VALIDATE_ROOT`), et C3 lit ligne par ligne — l'exemption de 3 fichiers entiers est remplacée par une exception de ligne sur le motif `M-TMPL-01` (`M-PROC-40` → Mise à jour : exception au grain ligne + cas RED obligatoire pour tout nouveau contrôle). La suite n'est pas encore appelée par l'Étape 3.5 du wrap-up ni couverte par C8 — `SDLC_CANDIDATE` ouvert dans `docs/LESSONS_LEARNED.md` ; `sdlc-validate.sh` 10/10.

### [Sprint SDLC-Import-Strands-Harness — import R3 + R4 (P-45)] · 2026-09-23
**Commit :** b898daa
**Bloquants en suspens :** aucun
**Fil fonctionnel :** Audit Strands intégré et clos : `02-STANDARDS-TEMPLATE.md` v2.1 porte des exemples d'observabilité agent/LLM (`M-TMPL-09`), `08-hooks-TEMPLATE.md` v1.4 un tableau du rôle de chaque hook ; l'erreur « `exit 1` bloque » (fausse depuis ≥ SDLC-18, seul `exit 2` bloque) est corrigée dans le template et le hook actif. Seed P-46 (HALT-TIMEOUT) en §Later, 2 `SDLC_CANDIDATE` ouverts dans `docs/LESSONS_LEARNED.md` (chemins réels dans les PDR Claude.ai · source datée pour tout comportement Claude Code) ; `sdlc-validate.sh` 10/10.

### [Sprint SDLC-Audit-Strands-Harness — audit externe Strands Harness] · 2026-09-23
**Commit :** daa5b9c
**Bloquants en suspens :** aucun
**Fil fonctionnel :** `docs/AUDIT-EXTERNE-strands-harness-vs-sdlc.md` livré, 1er audit au gabarit 12 : Strands Harness est un runtime d'agent (concurrent de Claude Code), pas une gouvernance — 3 recommandations sur 5 rejetées comme runtime, 1 IMPORTER (exemples observabilité agent/LLM dans `02-STANDARDS-TEMPLATE.md`, `M-TMPL-09` rédigé mais non reporté) et 1 ADAPTER (rôle des hooks dans `08-hooks-TEMPLATE.md`), aucun template modifié. Import R3+R4 inscrit en `P-45` (`docs/ROADMAP.md §Later`, déclencheur = décision humaine) ; verdict `ADAPTER` hors gabarit 12, 1ʳᵉ occurrence. `sdlc-validate.sh` 10/10.

### [Sprint SDLC-30 — Rattrapage SPEC.html/MODE-OPERATOIRE.html + C10] · 2026-09-21
**Commit :** c00fac9
**Bloquants en suspens :** aucun
**Fil fonctionnel :** Les deux livrables HTML de lecture humaine, figés à v1.4 depuis 23 versions (invisible faute de contrôle), sont remis à v2.0+SDLC-30 : carte complète des 14 fichiers et 5 scripts, vérification factuelle, auto-revue, barre qualité, `sdlc-validate.sh` désormais documentés ; table des 74 décisions de `SPEC.html` remplacée par un résumé renvoyant à `07-DECISIONS-SDLC.md`. Contrôle `check_c10` (`M-PROC-46`) les surveille désormais, testé sur les 2 HTML d'origine (❌ confirmé) et 4 fixtures isolées. `sdlc-validate.sh` 10/10. Prochaine action : `docs/ROADMAP.md §Next` est vide — prochain choix depuis `§Later`, ou candidat `/retrospective` sur le motif « chiffres figés dérivent » relevé ce sprint (`docs/LESSONS_LEARNED.md` Sprint SDLC-30).

### [Sprint SDLC-29 — 12-audit-externe-TEMPLATE.md] · 2026-09-04
**Commit :** 74cabd8
**Bloquants en suspens :** aucun
**Fil fonctionnel :** `12-audit-externe-TEMPLATE.md` livré (7 sections, tableau 6 axes, verdicts `IMPORTER/REJETER/INVESTIGUER/MERGER`) — squelette repris de `docs/AUDIT-EXTERNE-gstack-vs-sdlc.md §7`, renuméroté 10→12 sur collision détectée avant code (`10-AMONT-TEMPLATE.md` déjà présent). `M-TMPL-07`. `docs/ROADMAP.md §Next` est maintenant **vide** — aucun item prêt à démarrer, prochain choix à faire depuis `§Later`. `LL-T08` 6e occurrence, `M-PROC-44` déclenché 2 fois consécutives (SDLC-28, SDLC-29) — signalé les 2 fois, escalade explicitement déclinée par l'utilisateur, pas de réouverture. `sdlc-validate.sh` 8/8.

### [Sprint SDLC-28 — sprint-memory.md = mécanisme de reprise] · 2026-09-04
**Commit :** 90dc3e1
**Bloquants en suspens :** aucun
**Fil fonctionnel :** `Claude.md`/`01-Claude-md-TEMPLATE.md §Mémoire de sprint` corrigés — 2 citations fautives introduites SDLC-23 (`M-HOOKS-XX`→`M-HOOKS-08`, `Étend M-PROC-13`→`M-PROC-10`), non détectées pendant 5 sprints. `docs/MODE-OPERATOIRE.html` reçoit une carte « Reprise après coupure » (mécanisme absent jusqu'ici de toute doc humaine). `P-39` vérifié déjà résolu (parité skill↔template déjà totale) et retiré sans code. Nouveau `LL-T13` (résidu `M-XXXX-NN` non détecté par `sdlc-validate.sh C3`, 1 occurrence). `M-PROC-44` (garde-fou traçabilité, créé hier) s'est déclenché pour la 1ère fois ce sprint — fonctionne comme prévu. `sdlc-validate.sh` 8/8. Prochaine action : `docs/ROADMAP.md §Next` ne porte plus que `P-22` (template audit externe, XS) — voir aussi `LL-T13` (surveiller si 2e occurrence) et les 2 `SDLC_CANDIDATE` encore ouverts (SDLC-18 résolution de chemin, SDLC-16 restatement 4a-4d PDR).

### [Sprint ECO-5 — Pattern .claude/rules/ documenté] · 2026-09-03
**Commit :** 7a96829
**Bloquants en suspens :** aucun
**Fil fonctionnel :** `01-Claude-md-TEMPLATE.md §Tokens` documente `.claude/rules/` (seuil ~200 lignes + frontière `paths:` réelle) pour les projets cibles — `M-TMPL-06`. `P-20` (hook `SessionStart`) et un self-split de ce repo écartés après vérification factuelle (`Claude.md` recharge déjà nativement à startup/resume/clear/compact ; aucune frontière `paths:` naturelle ici). `LL-T05` non touché (décision utilisateur explicite). `LL-T08` atteint sa 4e occurrence consécutive — garde-fou en cours de décision dans une `/retrospective` lancée en cours de session (couvre `ECO-3→ECO-4`, `LL-T08` et 2 vieux `SDLC_CANDIDATE` liés à `LL-T05` à trancher). `sdlc-validate.sh` 8/8. Prochaine action : terminer la `/retrospective` en cours (garde-fou `LL-T08`, clôture `SDLC_CANDIDATE` SDLC-16/17, nouveau pattern `LL-T12` grep -A mal calibré) avant tout nouveau sprint.

### [Sprint ECO-4 — Durcissement PDR] · 2026-09-03
**Commit :** b0e7f3b
**Bloquants en suspens :** aucun
**Fil fonctionnel :** `04-sprint-PDR-TEMPLATE.md §Pas de placeholders` (6 motifs interdits + grep, repris dans l'enforcement du wrap-up), `01-Claude-md-TEMPLATE.md §Analyse §Auto-revue du plan` (3 passes avant l'aval), champ `[coût si faux]` sur `DÉCISION`, règle de précédence ledger/`git log` après compaction (`M-PROC-43`). Vérification factuelle avant PDR a infirmé `E-07` pour moitié (ligne d'identité déjà présente) — portée réduite. Miss réel repéré au wrap-up : `LL-T07` (déclencheur nommé pour ce sprint dans `LESSONS_LEARNED.md`) non lu à la rédaction du PDR — traité hors PDR sur aval explicite (carve-out `pre-tool-bash.sh` élargi à `sprint-memory.md`). `LL-T08` atteint son seuil de surveillance (3e occurrence : `sprint-memory.md` réduit à son en-tête) — décision de garde-fou différée à `/retrospective`. Nouveau `LL-T11`. `sdlc-validate.sh` 8/8. Prochaine action : `ECO-5`/`P-20` (hook SessionStart) ou `LL-T08` (garde-fou traçabilité sprint-memory) — voir `docs/ROADMAP.md §Next` et prochaine `/retrospective`.

### [Sprint ECO-3 — Barre qualité et cliquet de contexte] · 2026-09-03
**Commit :** 6670581
**Bloquants en suspens :** aucun
**Fil fonctionnel :** `02-STANDARDS-TEMPLATE.md §Barre qualité` (seuils, plancher anti-affaiblissement, cliquet M1 10%, exceptions datées), règle absolue anti-affaiblissement, DoD référencée aux 2 points qui n'en disposaient pas. Vérification factuelle avant PDR (`M-PROC-41`) a infirmé `E-04` de l'ANALYSE (DoD déjà consolidée) — portée réduite en conséquence. Adversarial Review a trouvé et corrigé 3 défauts (doublon de phrase, confusion M1/M2 dans une justification, version affirmée sans preuve). `LL-T10` confirmé (2e occurrence). `sdlc-validate.sh` 8/8. Prochaine action : `ECO-4` (durcissement PDR) ou `ECO-5`/`P-20` (hook SessionStart) — les deux en `docs/ROADMAP.md §Next`.

### [Sprint ECO-2 — Rédaction des templates] · 2026-09-03
**Commit :** 26dfb79
**Bloquants en suspens :** aucun
**Fil fonctionnel :** `00-CONTEXT.md §5` pose 2 règles de rédaction (description=déclenchement E-08, forme selon échec E-09), en-tête `04b-sdlc-sync-SKILL-TEMPLATE.md` réécrit. `E-16` (frontmatter + `disable-model-invocation`) vérifié factuellement puis écarté — conflit réel avec C2 de `sdlc-validate.sh` (frontmatter exige `---` en 1ère ligne) — différé en `ECO-2b §Later`. `sdlc-validate.sh` 8/8, non-régression confirmée. `docs/LESSONS_LEARNED.md` note pour `/retrospective` : 3 confirmations consécutives de `LL-T04` (SDLC-25/ECO-1/ECO-2) sous-comptées dans l'index, à reclasser et évaluer pour graduation. Prochaine action : `ECO-3` (barre qualité) ou `ECO-4` (durcissement PDR) — les deux débloqués en `docs/ROADMAP.md §Next`.

### [Sprint ECO-1 — sdlc-validate.sh] · 2026-09-02
**Commit :** 720f2be
**Bloquants en suspens :** aucun
**Fil fonctionnel :** `sdlc-validate.sh` (nouveau, racine) vérifie 8 aspects structurels du modèle en registre extensible, appelé à l'Étape 3.5 du wrap-up. 8/8 sur le repo actuel. Adversarial Review a trouvé et corrigé 2 défauts (pré-vol de commandes désaligné, phrase auto-référentielle fausse dans `00-CONTEXT.md`). ECO-2/3/4 débloqués en `docs/ROADMAP.md §Next` (rédaction templates, barre qualité, durcissement PDR — catalogue complet dans `specs/Sprints/ANALYSE-SKILLS-ECOSYSTEM.md`, 26 patterns). `[SDLC_CANDIDATE]` ouvert : proportion faux positifs/vrais défauts du Blind Hunter délégué à surveiller sur plusieurs sprints.

### [Sprint SDLC-25 — Migration doc/ → docs/ + site de documentation] · 2026-07-02
**Commit :** 831b60d
**Bloquants en suspens :** activation GitHub Pages ("Deploy from branch → main → /docs") — action humaine hors Claude Code, non exécutée
**Fil fonctionnel :** `docs/` remplace `doc/` partout (git mv + sed vérifié), site statique multi-pages prêt à publier (`docs/index.html` + `nav.json`/`meta.json` + 18 pages). Adversarial Review au wrap-up a trouvé et corrigé 6 défauts du bundle livré (historique README falsifié, compte fichiers M-ARCH-09, numérotation sidebar, version/historique du site désynchronisés) + 2 défauts dans `sdlc-init.sh` (bug sed préexistant rendant le bootstrap non fonctionnel depuis l'origine, et un dossier `doc/` résiduel introduit par ce sprint) — les deux corrigés et revalidés. Prochaine action prévue : Sprint ECO-1 (`sdlc-validate.sh`, contrôle exécutable du modèle) déjà en PDR — plusieurs défauts trouvés ici (versions désynchronisées, comptages erronés) sont exactement ceux que ce script vise à automatiser.

### [Sprint SDLC-Audit-GSTACK — Audit externe GSTACK] · 2026-06-25
**Commit :** d857b22
**Bloquants en suspens :** aucun
**Fil fonctionnel :** Audit GSTACK v1.58.4.0 (Garry Tan / YC) — 20 recommandations (4 IMPORTER / 7 INVESTIGUER / 2 MERGER / 7 REJETER). Verdict : adoption sélective, pas d'intégration globale. P-22 déplacé §Later→§Next. Nouveaux items ROADMAP : P-40–P-44 (§Lecture code PDR, §État technique SESSION_BRIDGE, résurgence décisions, rôles §0f, cross-modèle). Prochaine action : P-39 (sync skills) ou P-22 (template audit) ou P-40/P-42 (XS immédiats).

### [Sprint SDLC-GSD-V2 — Import GSD Vague 2] · 2026-06-25
**Commit :** 0a3f300
**Bloquants en suspens :** aucun
**Fil fonctionnel :** Trois mécanismes Vague 2 livrés : graduation semi-automatique dans /retrospective (scan §Index, ≥ 3 occurrences/5 sprints → 4 destinations), SESSION_BRIDGE hot/cold (§Actif ≤ 3 / §Archive), hypothesis tracking conditionnel Diagnostic/BUG. Templates SDLC à v2.0.

### [Sprint SDLC-GSD-V1 — Import GSD Vague 1] · 2026-06-24
**Commit :** c3abfc1
**Bloquants en suspens :** aucun — 6 props livrées, "all good" rétrospective.
**Fil fonctionnel :** 4 templates SDLC enrichis avec patterns GSD (STATELESS HANDOFF dans wrap-up, guidance goal-backward + SPIDR + signaux Taille L dans PDR, Seeds dans ROADMAP, /fast dans Claude.md). Adversarial Review : 0 finding critique, 1 item cosmétique ajouté en P-38 §Later.

### [Sprint SDLC-22 — instrumentation conso token réelle] · 2026-06-21
**Commit :** 6dcc1f0
**Bloquants en suspens :** aucun — rétrospective utilisateur "all good" (3 volets).
**Fil fonctionnel :** `sdlc-token-usage.sh` (nouveau, racine) mesure les totaux input/output/cache depuis les transcripts JSONL. `09-retrospective-SKILL-TEMPLATE.md` porte une `§Étape 7 — Métriques tokens`. Les deux skills locaux synchronisés avec les templates dans le même commit (`M-PROC-36`).

### [Sprint SDLC-20 — étiquette HYPOTHÈSE sur tables HALT] · 2026-06-20
**Commit :** 51e29bb
**Bloquants en suspens :** aucun — rétrospective utilisateur "all good" (3 volets).
**Fil fonctionnel :** Les 5 tables de rationalisation HALT (`01-Claude-md-TEMPLATE.md`) portent désormais l'étiquette `[HYPOTHÈSE — non confirmée, adaptée de Superpowers]`. `M-PROC-35` clôt un aller-retour à 3 passages. `[HOOK_CANDIDATE]` ouvert (`LL-T07`) : élargir le carve-out M-HOOKS-04 à `sprint-memory.md` lui-même.

### [Sprint SDLC-19 — import-superpowers] · 2026-06-19
**Commit :** ce47424
**Bloquants en suspens :** aucun — rétrospective utilisateur "all good" (3 volets).
**Fil fonctionnel :** `01-Claude-md-TEMPLATE.md` porte désormais 11 paires de rationalisation sous les 5 HALT + la règle 4a/4b/4c/4d. `02-STANDARDS-TEMPLATE.md` reconnaît "Revue" comme type de sprint. SDLC_CANDIDATE #1 (hook SessionStart) et 2 autres items reclassés dans `docs/ROADMAP.md` (P-20/21/22).

### [Sprint SDLC-18 — fix-hooks-m04] · 2026-06-19
**Commit :** 9f6bc73
**Bloquants en suspens :** aucun — incident d'auto-verrouillage de session survenu et résolu dans ce même sprint (cf. `07-DECISIONS-SDLC.md M-HOOKS-04`).
**Fil fonctionnel :** Le hook `PreToolUse` extrait le schéma JSON réel (les blocages `[UNIVERSEL]` étaient silencieusement inopérants depuis SDLC-14, corrigé) et porte désormais M-HOOKS-04 (garde-fou étape 4a, carve-out Write/Edit) + M-HOOKS-06 (allowlist Bash lecture seule).

### [Sprint SDLC-17 — audit-superpowers] · 2026-06-19
**Commit :** 135eb24
**Bloquants en suspens :** aucun — LL-T05 reste ⏳ (réflexion en Claude.ai toujours prévue).
**Fil fonctionnel :** Audit comparatif statique `obra/superpowers` (174k★, 14 skills) vs modèle SDLC produit dans `docs/AUDIT-EXTERNE-superpowers-vs-sdlc.md` — mapping complet, 4 invariants analysés, recommandations étiquetées. Zéro fichier de gouvernance modifié ce sprint.

### [Sprint SDLC-16 — audit-complet] · 2026-06-19
**Commit :** 9f35250
**Bloquants en suspens :** LL-T05 — garde-fou manquant pour `Claude.md §Démarrage` étape 4a ; HOOK_CANDIDATE et SDLC_CANDIDATE notés en `⏳`.
**Fil fonctionnel :** Les 9 sprints SDLC-07→15 sont audités et confirmés contre l'état réel du repo (8 ATTEINT, 1 scindé self-bootstrap/rattrapage). `docs/LESSONS_LEARNED.md` ne contient plus d'affirmation narrative non marquée.

### [Sprint SDLC-05b — gouvernance-observabilite] · 2026-06-14
**Commit :** b3e9f25
**Bloquants en suspens :** aucun
**Fil fonctionnel :** Le toolkit dispose de sdlc-project-check.sh (génère docs/CLAUDE_PROJECT.md versionné), d'une §Observabilité STANDARDS vérifiable par grep (5 Q/R [À REMPLIR]), et d'un champ Volumétrie minimum dans le PDR.

### [Sprint SDLC-05a — wrapup-robustesse] · 2026-06-14
**Commit :** 9e94abb
**Bloquants en suspens :** aucun
**Fil fonctionnel :** Le wrap-up produit désormais un verdict d'objectif (ATTEINT/PARTIEL/NON ATTEINT) ancré sur spec + git diff, et persiste le contexte inter-session dans docs/SESSION_BRIDGE.md versionné.
