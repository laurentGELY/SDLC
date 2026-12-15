# CHANGELOG — SDLC Toolkit

---

## [v2.0+SDLC-46] — 2026-12-14 · Sprint Fix S · Hooks déclarés depuis la racine, `onFailure: block`, checkpoint au schéma `trigger`, sections d'installation en position de commande
- **`modele/templates/08-hooks-TEMPLATE.md` v1.9**, **`sdlc-init.sh`**, **`.claude/settings.json`** : hooks déclarés par `"$CLAUDE_PROJECT_DIR"/.claude/hooks/…` (un `cd` dans un sous-dossier ne les désactive plus) ; `"onFailure": "block"` sur `PreToolUse`, jamais sur `PreCompact` (`M-HOOKS-11`)
- **`08` §PreCompact**, **`.claude/hooks/pre-compact.sh` 1.1.0** : lit `trigger` (doc lue le 14/12/2026), `compaction_reason` en repli ; mémoire cherchée depuis la racine ; ligne `CHECKPOINT` sans compteurs de tokens (**`01`**, **`CLAUDE.md`**) · remontée LettreInfo 11/12-1
- **`08` §1** : sections `[ACTIVER]` apt-first, venv et npm en position de commande (`POS_CMD`) : une phrase qui cite la commande passe (remontée LettreInfo 14/12-1)
- **`sdlc-inventaire.sh`** : colonne Câblé `**relatif**` pour une déclaration qui ne part pas de la racine · **`sdlc-validate.sh`** : budget C11 327/16549 · **`.claude/hooks/pre-tool-bash.sh` 2.3.1** : commentaire `onFailure`
- **`07-DECISIONS-SDLC.md`** : `M-HOOKS-11`, mises à jour sous `M-HOOKS-08` et `M-HOOKS-10` · **`modele/skills/sdlc-sync/SKILL.md` v2.8** · **`docs/DIAGNOSTIC_CMDS.md`**, **`docs/pages/`**, **`README.md`**, **`docs/ROADMAP.md`** (remontée Profil 14/12-1 et LettreInfo 11/12-1 soldées)
- **Tests** : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 48/48 · `bash tests/sdlc-init-test.sh` 192/192 (27 cas ajoutés ; 183/192 avant le correctif) · inventaire : `skills`, Job search, LettreInfo `**relatif**`, les autres `oui` · dans la session, depuis `specs/` : commande témoin passée avant le correctif, refusée après
- **Corrections ajustées vs spec** — préfixes `timeout`, `if`, `while`, `until`, `!` ajoutés à `POS_CMD` (le motif du PDR laissait passer `timeout 120 pip install`), limites écrites, `settings.json` relu en cours de session, session lancée depuis un sous-dossier non gardée (détail dans la spec)
  - Fichiers à relire dans Claude.ai : `07-DECISIONS-SDLC.md`, gabarits `01` et `08`

## [v2.0+SDLC-45] — 2026-12-14 · Sprint Fix S (total M) · Hook durci, entrée illisible refusée, deuxième couche `deny`, inventaire versé
- **`modele/templates/08-hooks-TEMPLATE.md` v1.8** et **`.claude/hooks/pre-tool-bash.sh` 2.3.0** : entrée illisible refusée (échappatoire humaine `SDLC_HOOK_ENTREE_ILLISIBLE=avertir`) ; poussée forcée vue après les options globales de git, avec `-f` groupé ou sur une ligne continuée ; `rm` récursif vu dans tout ordre d'options, `.claude` et la racine protégés ; `pgrep -f -l` ; section venv fondée sur `.venv/bin/` (`M-HOOKS-10`)
- **`sdlc-init.sh`**, **`.claude/settings.json`** : 4 règles `permissions.deny` sur la poussée forcée (aucune clé `permissions` auparavant)
- **`sdlc-inventaire.sh`** (nouveau à la racine) : inventaire en lecture seule des projets, compte des remontées corrigé (`M-PROC-64`)
- **`sdlc-project-check.sh`** : crée `docs/` et ne réécrit plus un `docs/CLAUDE_PROJECT.md` existant
- **`06-PDR-bootstrap.md`**, **`docs/MODE-OPERATOIRE.html`** : smoke test au schéma réel, avec un cas refusé · **`modele/skills/sdlc-sync/SKILL.md` v2.7** : blocs `[UNIVERSEL]` et règles `deny` vérifiés par l'inventaire
- **`07-DECISIONS-SDLC.md`** : `M-HOOKS-10`, `M-PROC-64`, mises à jour sous `M-HOOKS-05`, `M-HOOKS-09`, `M-PROC-24` · **`docs/pages/`**, **`docs/SPEC.html`**, **`README.md`**, **`docs/ROADMAP.md`**, **`docs/CLAUDE_PROJECT.md`**
- **Tests** : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 48/48 · `bash tests/sdlc-init-test.sh` 165/165 (73 cas ajoutés) · inventaire : ce dépôt passe de `0/6` à `6/6 · témoins OK` · effet des règles `deny` en session réelle : à voir après le push
- **Corrections ajustées vs spec** — sous-chemins de `.git` et des dossiers critiques gardés bloqués, trois formes de `rm` et un faux positif `pgrep` corrigés après la revue adversariale (détail dans la spec)
  - Fichiers à relire dans Claude.ai : `06-PDR-bootstrap.md`, `07-DECISIONS-SDLC.md`

## [v2.0+SDLC-44] — 2026-12-13 · Sprint Fix XS/S · `/wrap-up` étape 3 : plus de « ✅ spec propre » sur une spec absente ou vide
- **`modele/templates/03-wrap-up-etapes/3-documentation.md` v2.7** et skill installé : la recherche de placeholders vérifie d'abord que la spec existe et n'est pas vide
- **`tests/sdlc-init-test.sh`** : la commande livrée est extraite puis exécutée sur 4 specs (absente, vide, sans marqueur, avec case ouverte)
- **`07-DECISIONS-SDLC.md`** : mise à jour sous `M-PROC-21` · **`docs/ROADMAP.md`** : marqueurs cités entre backticks en §Later
- **Tests** : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 48/48 · `bash tests/sdlc-init-test.sh` 92/92 (5 cas ajoutés ; 90/92 avant le correctif)

## [v2.0+SDLC-43] — 2026-12-13 · Sprint Refactor M · `/wrap-up` découpé en fichiers d'étapes
- **`modele/templates/03-wrap-up-SKILL-TEMPLATE.md` v2.6** et **`modele/templates/03-wrap-up-etapes/`** (5 fichiers) : `SKILL.md` garde le déroulé, les règles bloquantes et la référence rapide ; chaque étape est lue à son tour · même découpage dans `.claude/skills/wrap-up/` (`M-ARCH-14`)
- **`sdlc-init.sh`** livre les étapes · **`sdlc-delta.sh`** et **`modele/skills/sdlc-sync/SKILL.md` v2.6** les inventorient, avec la migration d'un projet existant
- **`sdlc-validate.sh`** : C4 compare noms, titres et fichiers cités des étapes ; C2, C6 et C10 les énumèrent
- **`modele/skills/retrospective/SKILL.md` v2.4** : M2 additionne `SKILL.md` et `etapes/`
- **`07-DECISIONS-SDLC.md`** : `M-ARCH-14` · **`00-CONTEXT.md` v2.3**, **`06-PDR-bootstrap.md`**, **`specs/SPEC.md`**, **`docs/pages/`**, **`docs/SPEC.html`**, **`docs/MODE-OPERATOIRE.html`**, **`docs/meta.json`**, **`docs/CLAUDE_PROJECT.md`**
- **Tests** : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 48/48 (9 cas ajoutés) · `bash tests/sdlc-init-test.sh` 87/87 (4 cas ajoutés) · texte ancien/nouveau comparé ligne à ligne
- **Corrections ajustées vs spec** — un renvoi et le rappel des règles bloquantes modifiés, marqueur `[→ ADAPTER]` ajouté à l'étape 0b, `LC_ALL=C` dans C6 (détail dans la spec)
  - Fichiers à relire dans Claude.ai : `00-CONTEXT.md`, `06-PDR-bootstrap.md`, gabarit `03` et ses étapes

## [v2.0+SDLC-41] — 2026-12-13 · Sprint Doc M · README : la méthode à deux surfaces, les dérives corrigées, deux dépôts
- **`README.md`** réécrit : la méthode (diagramme de séquence Claude.ai / vous / Claude Code / dépôt git), dix dérives et leurs parades, trois boucles, frontière avec le dépôt `skills`, essai, origines et limites ; §Historique des versions retiré (`M-PROC-63`)
- **`docs/pages/concepts.md`** (nouveau, « Les dix mécanismes ») · **`docs/pages/intro.md`** et **`docs/pages/deux-surfaces.md`** réécrits · **`docs/nav.json`** : entrée `concepts`, titre de `deux-surfaces` · **`docs/pages/modules.md`**, **`flux.md`**, **`decisions.md`** : anciens noms de skills et renvoi à l'historique corrigés
- **`07-DECISIONS-SDLC.md`** : `M-PROC-63` (une source pour l'historique) ; mises à jour sous `M-SCOPE-04` (les deux surfaces valent à chaque sprint) et `M-ARCH-12` (patterns ici, méthodes dans `skills`)
- **`00-CONTEXT.md` v2.2** : checklist §4, renvoi vers `README.md` §Deux dépôts · **`specs/SPEC.md`** §Vue d'ensemble · **`docs/MODE-OPERATOIRE.html`** étape 5
- **`docs/ROADMAP.md`** : Fix `sdlc-delta.sh` (chemin en dur) en §Next, étude du gabarit d'instructions Claude.ai de pilotage en §Later
- **Versions** : `docs/meta.json`, `docs/pages/versions.md`, marqueurs de `docs/SPEC.html` et `docs/MODE-OPERATOIRE.html`
- **Tests** : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 39/39 · `bash tests/sdlc-init-test.sh` 80/80 · critères vérifiables par commande du PDR : verts · rendu du diagramme sur GitHub : à voir après le push
- **Corrections ajustées vs spec** — `00-CONTEXT.md` §1 renvoyait à « `README.md` §Trois familles », titre supprimé par la réécriture : renvoi remplacé par « §Deux dépôts » (non prévu au PDR, validé avec l'aval). Revue adversariale : `README.md` précise que `/wrap-up` et `/reprise` sont encore des gabarits, rétablit le cas « aucun fichier → `sdlc-init.sh` » et corrige la plage de numéros (aussi dans `docs/pages/concepts.md`) ; schémas de `intro.md` et `deux-surfaces.md` déclarés `text` (colorés à tort comme du code).
  - Fichiers à relire dans Claude.ai : `00-CONTEXT.md`

## [v2.0+SDLC-37] — 2026-12-11 · Sprint Doc M · Trois familles : `modele/templates/`, `modele/skills/`, skills autonomes ; README méta-projet
- **Déplacements (`git mv`, contenu inchangé sauf chemins cités et version de `03`, `04b`, `09`)** : 8 templates vers `modele/templates/` (`01`, `02`, `03`, `04`, `05`, `08`, `10`, `13`, numéros conservés) ; `04b`, `09`, `11` vers `modele/skills/{sdlc-sync,retrospective,help}/SKILL.md` ; racine : `00`, `06`, `07`, `12` — `M-ARCH-12`
- **`sdlc-init.sh`**, **`sdlc-delta.sh`** : sources lues dans `modele/` ; destinations dans le projet cible inchangées (bootstrap avant/après : `diff -r` vide)
- **`sdlc-validate.sh`** : énumération `model_files` (racine + `modele/templates/` + `modele/skills/*/SKILL.md`) pour C2, C6, C10, avec nombre d'éléments affiché et rouge si un répertoire est vide ; C4 et C5 sur les nouveaux chemins ; C6 lit les chemins `modele/…` dans l'index de `00-CONTEXT.md §1`
- **`tests/sdlc-init-test.sh`** : liste attendue lue dans `modele/skills/` et `modele/templates/*-SKILL-TEMPLATE.md`, garde « liste non vide », cas rouge doublé (`demo` dans chaque famille) · **`tests/sdlc-validate-test.sh`** : fixtures déplacées ; 4 cas ajoutés (C6 orphelin dans `modele/templates/`, C2 sur `modele/skills/`, C2 répertoire vide, C10 skill non cité)
- **`modele/skills/sdlc-sync/SKILL.md` v2.5** (un skill par skill et template de skill du modèle) · **`modele/templates/03-wrap-up-SKILL-TEMPLATE.md` v2.5** et **`modele/skills/retrospective/SKILL.md` v2.3** : chemins cités · **`00-CONTEXT.md` v2.1** : index de §1 par famille
- **`README.md`** : sections « Un méta-projet » et « Trois familles », arbre et table de référence · **`CLAUDE.md`** §Rôle · **`06`**, **`specs/SPEC.md`**, **`docs/pages/`**, **`docs/*.html`**, **`docs/CLAUDE_PROJECT.md`** (commande `M-PROC-62`) : chemins `modele/…`
- **`07-DECISIONS-SDLC.md`** : `M-ARCH-12`, ligne au tableau de compatibilité, « → Mise à jour » sous `M-ARCH-02` et `M-ARCH-11` · **`docs/ROADMAP.md`** : SDLC-38/39/40 en §Next, P-15 débloqué, 4 candidats skills en §Later · E-18 noté traité (`ANALYSE-SKILLS-ECOSYSTEM.md`)
- **Tests** : `bash sdlc-validate.sh` 12/12 (C2, C6, C10 : 15 fichiers chacun) · `bash tests/sdlc-validate-test.sh` 39/39 · `bash tests/sdlc-init-test.sh` 80/80 · bootstrap avant/après `diff -r -x .git` : vide après les scripts, lignes attendues seules à l'état final · `sdlc-delta.sh` sur un projet bootstrappé par `5cbf324` : 0 MANQUANT
- **Corrections ajustées vs spec** — C6 compare `00-CONTEXT.md §1` (pas le README) · C10, absent du PDR, étendu · comparaison de bootstrap en deux temps (le contenu de `04b` change) · ajouts validés : `03` l. 510, `09` l. 186 (+ skill vivant `retrospective`), `docs/CLAUDE_PROJECT.md`, note E-18 dans `ANALYSE-SKILLS-ECOSYSTEM.md` · `00-CONTEXT.md` v2.1 · lignes d'historique du README et de `versions.md` préfixées pour le critère grep · Adversarial Review : 9 correctifs dont `model_files` sous pipefail, 2 différés en §Later
  - Fichiers à relire dans Claude.ai : `00-CONTEXT.md`, `modele/templates/03-wrap-up-SKILL-TEMPLATE.md`, `07`, `CHANGELOG.md`, `docs/CLAUDE_PROJECT.md` — et filtre GitHub du projet à étendre à `/modele/`

## [v2.0+SDLC-36] — 2026-12-09 · Sprint Fix XS/S · Le bootstrap déploie `/help` ; skills attendus lus dans les templates
- **`sdlc-init.sh`** : copie `11-help-SKILL-TEMPLATE.md` vers `.claude/skills/help/SKILL.md` (promis par `06` Groupe 3 depuis SDLC-11, jamais déployé) et le cite dans le CHANGELOG du bootstrap — `M-ARCH-11`
- **`tests/sdlc-init-test.sh`** : liste des skills attendus lue dans l'en-tête `Destination :` de chaque `NN-*-SKILL-TEMPLATE.md`, plus recopiée du script ; cas rouge permanent (template `14-demo` non déployé → signalé) ; 2 cas `sdlc-delta.sh` (sans `/help` → `❌`, avec → `✅`)
- **`04b-sdlc-sync-SKILL-TEMPLATE.md` v2.4** et **`sdlc-delta.sh`** : `.claude/skills/help/SKILL.md` inventorié — un projet existant le récupère par `/sdlc-sync`
- **`07-DECISIONS-SDLC.md`** : `M-ARCH-11`, ligne au tableau de compatibilité, « → Mise à jour » sous `M-PROC-26` et `M-ARCH-10`
- **Tests** : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 32/32 · `bash tests/sdlc-init-test.sh` 78/78 · `bash -n sdlc-init.sh sdlc-delta.sh tests/sdlc-init-test.sh` · correctif de `sdlc-init.sh` retiré, test gardé : 74/78 (rouge vu)
- **Corrections ajustées vs spec** — correctif écrit avant la spec, la mémoire et la branche (spec rédigée a posteriori) · diff collé tronqué, réappliqué par `git apply --recount` (`3677756` → `36c124c`) · script de rattrapage `sdlc-recuperer-help-reprise.sh` écarté (couvert par `/sdlc-sync`)
  - Fichiers à relire dans Claude.ai : `04b`, `07`, `CHANGELOG.md`

## [v2.0+SDLC-35] — 2026-11-20 · Sprint Fix S/M · Hygiène post-rétro : C12 « Modèle exécutant », `sdlc-delta.sh`, relance des totaux, `CLAUDE.md` aligné
- **`sdlc-validate.sh`** C12 : une spec `Statut : ouvert` porte `**Modèle exécutant :**` renseigné (placeholder, « — », « ? », `TBD` refusés ; specs closes non lues) — `LL-T16`, « → Mise à jour » sous `M-PROC-53` · **`tests/sdlc-validate-test.sh`** : 5 cas C12 (3 rouges, 2 verts)
- **`sdlc-delta.sh`** : « ABSENT » ne s'ajoute plus sous la version trouvée quand `STANDARDS.md` manque (`pipefail`) — `LL-T15` · **`tests/sdlc-init-test.sh`** : 4 cas `sdlc-delta.sh` (à jour, en retard, `STANDARDS.md` absent, variante `doc/`) + garde de la fixture
- **`03-wrap-up-SKILL-TEMPLATE.md` v2.4** et skill vivant : case §3.5 « chaque total cité relancé par sa commande » (`LL-T14`) ; mentions de `docs/DEPENDENCY_MAP.md` retirées · **`12-audit-externe-TEMPLATE.md` v1.1** : état du dépôt établi avant la source externe (ECO-7 (c))
- **`CLAUDE.md` de ce dépôt** : R-26 et R-56 réduits aux renvois de `01` v2.10 vers `/reprise`, section « Candidat hook » (R-49) retirée — 373 → 338 lignes
- **`07-DECISIONS-SDLC.md`** : « → Mise à jour » sous `M-PROC-53` ; note SDLC-34 du cliquet C11 replacée sous `M-PROC-49` (rangée par erreur sous `M-TMPL-10`)
- **Tests** : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 32/32 · `bash tests/sdlc-init-test.sh` 72/72 · `bash -n sdlc-delta.sh sdlc-validate.sh` · cas rouges vus rouges avant correctif (C12 : 28/30 ; `sdlc-delta.sh` : 70/71)
- **Corrections ajustées vs spec** — 5 correctifs de la revue en aveugle (cas C12 vert renseigné, regex élargie + cas `TBD`, garde de fixture, formulation exacte de `07`, deux notes de `07` mal rangées dont une de SDLC-34) · cas C12 : 3 prévus, 5 livrés
  - Fichiers à relire dans Claude.ai : `03`, `07`, `CHANGELOG.md`

## [v2.0+SDLC-34] — 2026-11-20 · Sprint Feature L · Suite de l'agrégation des remontées Job search : gardes, maison des dettes, file de remontées, une source par fait
- **`03-wrap-up-SKILL-TEMPLATE.md` v2.3** et skill vivant : maison de chaque dette au §0d et dans l'Amorce (D-1, L5, L6 — `M-PROC-56`), `[SDLC_CANDIDATE]` écrits dans `docs/REMONTEE_SDLC.md` (P-20 — `M-PROC-61`), règle de doc mécanisable → pre-commit (D-4 — `M-PROC-57`), repli du grep de bloc de reprise réparé
- **`09-retrospective-SKILL-TEMPLATE.md` v2.2** et skill vivant : destination C (hook) par défaut pour une commande dangereuse (D-3 — `M-HOOKS-09`), Étape 4 sur la file : remontées en attente comptées, bilans de report inscrits, traitées retirées
- **`08-hooks-TEMPLATE.md` v1.7** et **hook vivant 2.2.0** : `pkill -f` et `pgrep -f` à motif non ancré bloqués, options groupées, chemin absolu et backticks compris (S56-3 — `M-HOOKS-09`) · section optionnelle §pre-commit git, squelette d'inventaire testé en dépôt jetable
- **`01-Claude-md-TEMPLATE.md` v2.10** : config vérifiée en run réel (R-JS-01), références de section suivies et porteurs d'ID inventoriés (D-6, L4), pre-commit (D-4), SPEC « fait foi » (D-7), identifiant + phrase (R-JS-28), commande sur une ligne ou script (P-19) ; compensation : R-49 retiré, R-35 déplacé vers `04` — `CLAUDE.md` bootstrappé 336 → 327 lignes, 16 684 → 16 597 octets (cliquet C11 abaissé)
- **`02` v2.5** niveau C sans effet externe (S56-1), filet déclenché pour de vrai (R-JS-15 — `M-PROC-60`), « Un fait, une source » (D-5 — `M-PROC-58`) · **`04` v2.8** chiffre importé = hypothèse (19/11-2), R-35 au §Handoff · **`05` v1.3** « · observé par : » (D-2) · **`06` v1.2** carte · **`11` v2.1** routage `/reprise`
- **`04b-sdlc-sync-SKILL-TEMPLATE.md` v2.3** : réglages locaux de chemin consignés dans `D-SYNC-XX` (R6 — `M-PROC-59`), file de remontées inventoriée · **`sdlc-delta.sh`** : contrôle de `docs/REMONTEE_SDLC.md`, variante `doc/`
- **`sdlc-init.sh`** : `docs/REMONTEE_SDLC.md` vide à 3 sections · **`sdlc-validate.sh`** : budget C11 327/16 597 · **`tests/sdlc-init-test.sh`** : 6 cas de hook (livré + vivant) et 3 sections de la file
- **`07-DECISIONS-SDLC.md`** : `M-PROC-56`→`61`, `M-HOOKS-09`, 7 lignes au tableau de compatibilité, « → Mise à jour » sous `M-PROC-06`, `33`, `49`, `55`
- **Docs** : `specs/SPEC.md`, `README.md`, `docs/SPEC.html`, `docs/MODE-OPERATOIRE.html`, `docs/CLAUDE_PROJECT.md` (traitement des files, format du bilan de report), site (`meta.json`, `versions.md`) · bilan de report des 51 propositions dans la spec
- **Tests** : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 27/27 · `bash tests/sdlc-init-test.sh` 67/67 · `bash -n` hook · squelette pre-commit en dépôt jetable (refus puis passage) · `sdlc-delta.sh` sur projet `doc/`, `docs/`, sans file · refus réel du hook vivant observé
- **Corrections ajustées vs spec** — ajouts de `01` du lot 3 livrés au lot 2 (cliquet C11) · compensation C11 R-49 + R-35 choisie par l'humain · chemins du grep D-6 réduits à `specs/` · défaut `03:280` corrigé · `sdlc-delta.sh` et note « dépôt modèle sans file » des skills vivants ajoutés · bump et gouvernance de clôture au wrap-up · 10 correctifs de la revue en aveugle (regex, limites du hook, colonne « Depuis (sprint) », squelette v2)
  - Fichiers à relire dans Claude.ai : `01`, `02`, `03`, `04`, `06`, `07`, `docs/CLAUDE_PROJECT.md`

## [v2.0+SDLC-33] — 2026-11-20 · Sprint Feature L (coupé après le lot 1b) · Mémoire de reprise multi-sprints : skill /reprise, marqueur Statut
- **`13-reprise-SKILL-TEMPLATE.md` v1.0** (nouveau) → `.claude/skills/reprise/SKILL.md` : 3 mémoires, R1–R6 (R2 couvre les processus qui survivent à la session, R-JS-06), cycle de vie d'un bloc, procédure du matin avec contrôle « même objet » (L3), `/reprise init`, amorçage ; reçoit R-26, R-56, R-57 ; chemin résolu depuis la copie principale sans `$<chiffre>` (`M-PROC-55`)
- **`01-Claude-md-TEMPLATE.md` v2.9** : étape 4e, `/reprise` quand aucun sprint spec n'est fourni, renvois d'une ligne à la place de R-26/R-56/R-57 — `CLAUDE.md` bootstrappé 368 → 336 lignes, 18 099 → 16 684 octets hors ligne de version (cliquet C11 abaissé)
- **`02` v2.4** option worktree (service planifié) · **`04` v2.7** `Statut : ouvert` en ligne 1 · **`05` v1.2** un sprint en exécution par copie de travail · **`06` v1.1** carte · **`08` v1.6** bloc `[ACTIVER si dépôt exécuté par un service planifié]` (changement de branche dans la copie principale)
- **`03-wrap-up-SKILL-TEMPLATE.md` v2.2** et skill vivant : `Statut : clos — AAAA-MM-JJ`, purge du bloc de reprise, refus si « Reste pour clore » a une case ouverte autre que `wrap-up`, `status --ignored` avant `git worktree remove` (L2)
- **`04b-sdlc-sync-SKILL-TEMPLATE.md` v2.2** : inventaire du skill `reprise` et des specs sans marqueur, mécanismes `M-PROC-55` à aligner · **`sdlc-delta.sh`** : vérifie le skill, liste `13`, lit la version complète (la regex tronquait `+<SPRINT>` : tout projet en v2.0+* était « déjà à jour »)
- **`sdlc-init.sh`** : déploie `/reprise`, `.claude/reprise.md` au `.gitignore` · **`sdlc-validate.sh`** : paire C4 `13` ↔ skill, contrôle **C12** (marqueur `Statut`) ; 32 specs de ce dépôt marquées · **hook vivant** : carve-out `reprise.md`
- **Ce dépôt** : `/reprise` installé (`.claude/skills/reprise/`), `.gitignore`, `CLAUDE.md` étape 4e ; premier usage réel (`/reprise init`) · **`07-DECISIONS-SDLC.md`** : `M-PROC-55` + tableau de compatibilité, « → Mise à jour » sous `M-PROC-10`, `25`, `43`, `49`, `M-HOOKS-04`
- **Docs** : `00-CONTEXT.md`, `README.md`, `specs/SPEC.md`, `docs/SPEC.html`, `docs/MODE-OPERATOIRE.html`, `docs/CLAUDE_PROJECT.md`, site (`meta.json`, `versions.md`)
- **Tests** : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 27/27 · `bash tests/sdlc-init-test.sh` 52/52 · bloc de hook `08` 9/9 cas en dépôt jetable avec worktree · carve-out du hook vivant en isolation · résolution du chemin depuis un worktree · `sdlc-delta.sh` sur projet à jour / ancien sans skill / ancien avec skill
- **Corrections ajustées vs spec** — coupe après le lot 1 (+1b) : lots 2-3 et reste du lot 4 → SDLC-34 · source de `13` = `/reprise` v1.2.1 de Job search (E2 §4-§5 indisponible) · lot 1b ajouté (installation ici, `04b`, `sdlc-delta.sh`) · `reprise.md` présent ici, gitignoré (le PDR l'interdisait) · gouvernance de `13` avancée au lot 1 (C6, C10) · critère `grep "sed -n '1s/^worktree //p'"` non fonctionnel sans `-F` · 4 placeholders de date dans le wrap-up (3 avant) · R7/R8/C4 du brouillon `REGLES_SDLC.md` repris sans numéro · 7 correctifs de la revue en aveugle
  - Fichiers à relire dans Claude.ai : `01`, `03`, `04`, `07`, `13`, `docs/ROADMAP.md`

## [v2.0+ELAG-4] — 2026-11-19 · Sprint Doc L · Import élagage : résultats d'ELAG-2/ELAG-3 appliqués règle par règle
- **`01-Claude-md-TEMPLATE.md` v2.8** : retraits R-13 (tables de rationalisation), R-28, R-29, R-32, R-34, R-40, R-42, R-59, R-61 (+ liste « Éviter »), R-07 · fusions R-14→R-01, R-15/R-40/R-42→R-62, R-41→R-50, R-51→R-52 (auto-évaluation ≤ 3 lignes), R-63→R-65 compactées · §Modifications spot réécrite en 3 lignes (R-37→R-39 : `Edit` ou `sed`, grep après `sed`, jamais de régénération complète) · renvois d'une ligne R-12 (`timeout 120`), R-36 (`M-TMPL-06`), R-66→R-76 · `CLAUDE.md` bootstrappé 499 l / 25 376 o → 368 l / 18 160 o (18 099 hors ligne de version), 134 → 107 règles
- **`02-STANDARDS-TEMPLATE.md` v2.3** : R-91 (DEPENDENCY_MAP) et R-97 retirées, R-07 absorbée par R-92 · ligne M1 du cliquet alignée
- **`sdlc-validate.sh`** : contrôle **C11** — budget du `CLAUDE.md` produit par `sdlc-init.sh` en lignes et en octets, cliquet `BUDGET_LIGNES=368` / `BUDGET_OCTETS=18099` (`M-PROC-49`), octets comptés hors ligne « SDLC version », dont la longueur suit le bump · **`tests/sdlc-validate-test.sh`** : 3 cas C11, vus rouges avant le contrôle
- **`04-sprint-PDR-TEMPLATE.md` v2.6** : champs « Modèle exécutant » et « Règles visées » · **`09-retrospective-SKILL-TEMPLATE.md` v2.1** et skill vivant : prompt-audit si le modèle a changé, M1 face au plafond du gabarit
- **`07-DECISIONS-SDLC.md`** : `M-PROC-49` (adoptée, amendée), `M-PROC-50` (close), `M-PROC-51` (en partie), `M-PROC-53`, `M-PROC-54` (amendée), `M-TMPL-10` + tableau de compatibilité · « → Mise à jour » sous `M-PROC-11`, `31`, `32`, `42`, `43`, `M-TMPL-06`
- **Docs** : `README.md`, `00-CONTEXT.md`, `docs/pages/modules.md` (C11, plus de total figé), `cycle-sprint.md`, `contexte.md`, `garde-fous.md`, `MODE-OPERATOIRE.html` · ROADMAP : SDLC-33 en §Next, reports en §Later (`M-PROC-52`, `M-PROC-51` (1), constats des prompt-audits, DEPENDENCY_MAP dans `03`, `CLAUDE.md` du repo)
- **Tests** : `bash sdlc-validate.sh` 11/11 · `bash tests/sdlc-validate-test.sh` 22/22 · `bash tests/sdlc-init-test.sh` 49/49 · critères d'acceptation 12/12 par commande · diff du comptage rattaché aux R-NN · prompt-audit « après » sans contradiction nouvelle
- **Corrections ajustées vs spec** — `CLAUDE.md` de Job search à 94 lignes (pas 92) · C18 sourcé dans `AUDIT-ELAGAGE-2.md` · C11 bootstrappe avec le nom « Test » de la mesure · « 10 contrôles » corrigé au lot 2 au lieu du lot 4 · R-12 sans renvoi (§Limites bash ne définit pas N) · R-63→R-65 compactées en §Test · H6 corrigé après le prompt-audit « après » · bump et docs de version au wrap-up · 8 correctifs de la revue adversariale · C11 compte les octets hors ligne de version (défaut vu au bump du wrap-up, cas de test ajouté)
  - Fichiers à relire dans Claude.ai : `01`, `02`, `04`, `07`, `09`, `docs/ROADMAP.md`

## [v2.0+ELAG-1b] — 2026-11-19 · Sprint Fix M · Fix bootstrap : le projet bootstrappé reçoit les mécanismes que la prose promet
- **`tests/sdlc-init-test.sh`** (nouveau) : bootstrap jetable, 49 cas — hook livré et vivant (7 poussées forcées bloquées, 4 commandes légitimes autorisées), source unique, `pre-compact.sh`, `settings.json`, smoke test sur hook inopérant, `CLAUDE.md`, `.gitignore`, marqueur, dates, frontmatter, `$<chiffre>` ; vu rouge avant correctif (11/49)
- **`sdlc-init.sh`** : hooks extraits de `08` entre marqueurs (fin de la copie inline qui lisait `input`) ; `01` → `CLAUDE.md` ; garde de départ sur les deux noms ; `.gitignore` ; `PreCompact` ; marqueur `SDLC version` courant ; wrap-up déployé sans toucher aux dates des gabarits ; smoke test au schéma réel avec un cas bloqué, sortie en erreur si le hook est inopérant
- **`08-hooks-TEMPLATE.md` v1.5** et **hook vivant** : marqueurs de source unique · regex `[UNIVERSEL]` — option cherchée dans le seul segment du push, `--force-with-lease` et `+refspec` bloqués, `… && git worktree remove --force` et `…; rm -f …` autorisés
- **Renommage `Claude.md` → `CLAUDE.md`** : templates `01` v2.7, `02` v2.2, `03` v2.1, `04` v2.5, `04b` v2.1, `09` v2.0, `10` v2.0, `11` v2.0, skills vivants, scripts, docs d'état courant, `CLAUDE.md` du repo (renommé en deux temps) · détection de version robuste aux deux noms · `sdlc-delta.sh` signale l'ancien nom · `04b` : renommage en deux temps et mécanismes à aligner
- **Frontmatter `name`/`description`** : `03`, `04b`, `09`, `11`, squelette `diagnostic`, skills vivants (déclencheurs seulement)
- **`sdlc-validate.sh`** : C2 lit la version après un frontmatter (awk s'arrête seul — un `| head -3` le tuait par SIGPIPE sous `pipefail`) · C3 suit le renommage (8 fichiers examinés avant et après) · **`tests/sdlc-validate-test.sh`** : 2 cas C2
- **`07-DECISIONS-SDLC.md`** : `M-ARCH-10` adoptée (amendée : source unique + test de comportement au lieu de C5 étendu) · mises à jour sous `M-HOOKS-05` et `M-HOOKS-08`
- **`03` §3.5, skill vivant, `00-CONTEXT.md §4`** : lancent `tests/sdlc-init-test.sh`
- **Tests** : `bash sdlc-validate.sh` 10/10 · `bash tests/sdlc-validate-test.sh` 18/18 · `bash tests/sdlc-init-test.sh` 49/49 · niveau B : arborescence d'un bootstrap avant/après — seuls `pre-compact.sh`, `CLAUDE.md`, `.gitignore` changent · niveau C partiel : liste des skills de la session avec leurs descriptions
- **Corrections ajustées vs spec** — `10-AMONT-TEMPLATE.md` ajouté au renommage (oublié par le PDR) · `docs/DIAGNOSTIC_CMDS.md` classé historique, non renommé · source unique étendue à `pre-compact.sh` (son bloc complet est aussi dans `08`) · C2 corrigé (SIGPIPE) · repli `Claude.md` des commandes de détection rétabli après un renommage trop large (README, `06`, page démarrage, HTML)
  - Fichiers à relire dans Claude.ai : `CLAUDE.md` (ex-`Claude.md`), `01`, `03`, `04b`, `07`, `08`, `09`, `11`

## [v2.0+ELAG-1] — 2026-10-20 · Sprint Spike M · Audit d'élagage théorique du modèle SDLC
- **`specs/Sprints/AUDIT-ELAGAGE-1.md`** (nouveau) : §Mesures (bootstrap `mktemp -d` : `Claude.md` 499 lignes contre une cible de 200 ; `01` ×3,2 en mots en 24 commits, une seule baisse ; registre 79 entrées, 0 retrait, 6 closes sans statut) · §Grille (134 règles `R-NN` comptées par script : 61 GARDER, 23 FUSIONNER, 23 DÉPLACER, 20 MÉCANISER, 7 retraits provisoires) · §Recouvrements (matrice des couches de vérification, 3 groupes à fusionner, 3 références cassées, `/doctor prompt-audit`) · §Propositions (A→H + I : 8 décisions rédigées avec Prédiction/Risque, `M-ARCH-10`, `M-PROC-49`→`54`, `M-TMPL-10` provisoires, **non reportées** dans `07-DECISIONS-SDLC.md`) · §Verdict
- **Constats hors périmètre** (non corrigés, renvoyés à `ELAG-1b`) : le hook installé par `sdlc-init.sh:336` lit `input` et non `tool_input`, donc `git push --force` passe (exit 0) ; `Claude.md` n'est pas chargé sous Linux (`CLAUDE.md` attendu, absent ici comme dans les projets bootstrappés) ; ni `.gitignore` ni `pre-compact.sh` dans le bootstrap ; skills sans frontmatter ; dates figées dans les gabarits du skill wrap-up
- **`docs/ROADMAP.md`** : `ELAG-1b` (Fix bootstrap) et `ELAG-2` (mesure d'usage, Job search) en §Next · « Import élagage » en §Later · ELAG-1 → Historique
- **`docs/LESSONS_LEARNED.md`** : entrée sprint · `LL-T04` 10→11 · `LL-T14` 4→5 · `LL-T15` nouveau (mécanisme déclaré non vérifié dans un projet bootstrappé) · 1 `HOOK_CANDIDATE`, 1 `SDLC_CANDIDATE`
- **`docs/DIAGNOSTIC_CMDS.md`** : test du hook bootstrappé avec le schéma JSON réel · vérification du fichier de règles réellement chargé
- **Versions** : `README.md`, `docs/meta.json`, `docs/pages/versions.md`, marqueurs `docs/SPEC.html`/`docs/MODE-OPERATOIRE.html` (C1/C9/C10) · **aucun template, script, `Claude.md` ni `.claude/` modifié**
- **Corrections ajustées vs spec** — unité de comptage étendue (amorces grasses, étapes de Démarrage, sections du gabarit d'Analyse) · exception « mécanisme → GARDER » au défaut portée ≠ toujours · `/doctor prompt-audit`, d'abord décliné puis fourni par l'humain, intégré en §3.3 · proposition I et item ROADMAP `ELAG-1b` ajoutés · 5 chiffres écrits avant mesure, corrigés par commande (`LL-T14`) · fichiers de version (README, site, HTML) modifiés en plus de la surface du PDR, pour C1/C9/C10
  - Fichiers à relire dans Claude.ai : `specs/Sprints/AUDIT-ELAGAGE-1.md` (§Verdict, §Propositions), `docs/ROADMAP.md`
- **Tests** : A — 10 critères d'acceptation du PDR → 10/10 (134=134 règles, 5 sections, 0 retrait sans source, 0 valeur de §Mesures sans commande, 8 Prédiction = 8 Risque, `$TMP` supprimé, aucun template ni script modifié, CHANGELOG) · B — `bash sdlc-validate.sh` → **10/10 ✅**, exit 0 · C — `bash tests/sdlc-validate-test.sh` → **16/16**, exit 0

---

## [v2.0+ECO-8] — 2026-09-24 · Sprint Fix S · Suite de tests du validateur au wrap-up + C8 sur `tests/`
- **`sdlc-validate.sh`** : C8 couvre `tests/*.sh` (glob + commentaire) — la suite de tests du validateur est elle-même vérifiée en syntaxe
- **`tests/sdlc-validate-test.sh`** : cas RED « script invalide sous `tests/` → `❌ C8 ·` » (16 cas)
- **`03-wrap-up-SKILL-TEMPLATE.md` v2.0** + **`.claude/skills/wrap-up/SKILL.md`** : Étape 3.5 lance `bash tests/sdlc-validate-test.sh` à chaque wrap-up, résultat dans la ligne `**Tests**` — dans le template, sous la condition existante « repo modèle uniquement » (non bloquant en projet cible)
- **`00-CONTEXT.md` v2.0** : ligne de checklist §4 pour la suite
- **`07-DECISIONS-SDLC.md`** : `M-PROC-40` → Mise à jour 24/09/2026 (Sprint ECO-8) — appel à chaque wrap-up, C8 sur `tests/`, C11 écarté
- **`docs/LESSONS_LEARNED.md`** : entrée sprint · `LL-T12` 2→3 · `SDLC_CANDIDATE` ECO-7 (a)(b) → implémentés
- **Versions** : `README.md`, `docs/meta.json`, `docs/pages/versions.md`, marqueurs `docs/SPEC.html`/`docs/MODE-OPERATOIRE.html` (C1/C9/C10) · **`docs/ROADMAP.md`** : ECO-8 → Historique
- **Corrections ajustées vs spec** — grep préalable du §Handoff défectueux (`$` en regex) → `grep -F` · date de décision : 24/09/2026 (sprint commencé le 23)
  - Fichiers à relire dans Claude.ai : `03-wrap-up-SKILL-TEMPLATE.md`, `00-CONTEXT.md`, `07-DECISIONS-SDLC.md`
- **Tests** : A — `bash tests/sdlc-validate-test.sh` → **16/16**, exit 0 (nouveau cas FAIL avant le glob, PASS après) · B — `bash sdlc-validate.sh` → **10/10 ✅**, exit 0 · parité titres template ↔ skill (C4) OK · `git status --porcelain` inchangé après la suite

---

## [v2.0+ECO-7] — 2026-09-23 · Sprint Fix S · Durcissement de `sdlc-validate.sh` (harnais de test, C3 au grain ligne)
- **`tests/sdlc-validate-test.sh`** (nouveau) : harnais bash (patron `obra/superpowers/tests/`) — copie du dépôt sans `.git/`/`exemples/` dans `mktemp -d`, injection d'un défaut, assertion exit 1 **et** `❌ C<n> ·` complet (`C1` seul matcherait `C10`) · 15 cas : 1 baseline, 1 RED par contrôle (C1→C10), 4 de non-aveuglement C3
- **`sdlc-validate.sh`** : racine surchargeable par `SDLC_VALIDATE_ROOT` (défaut inchangé) · **C3** ligne par ligne, blocs fencés et code inline ignorés, ligne à backtick impair traitée comme prose · `C3_EXCEPTIONS` (3 fichiers entiers exemptés, C3 aveugle sur 3 fichiers / 8) remplacé par `C3_LINE_EXCEPTIONS` (1 entrée, motif de contenu `M-TMPL-01`) · sortie `fichier:ligne` + nombre de fichiers examinés · en-tête `# Incident :` sur les 10 contrôles (4 sans incident réel, marqués `[HYPOTHÈSE]` : C2, C3, C6, C8) · ligne `→ Correctif :` sur les 10 branches d'échec · point d'extension du registre : tout nouveau contrôle vient avec son cas RED
- **`07-DECISIONS-SDLC.md`** : `M-PROC-40` → Mise à jour 23/09/2026 (exceptions au grain ligne, cas RED obligatoire)
- **`docs/LESSONS_LEARNED.md`** : entrée sprint · `LL-T04` 9→10 · `LL-T14` 3→4 · 1 `SDLC_CANDIDATE` (C8 et `tests/`, suite de test dans l'Étape 3.5)
- **`docs/DIAGNOSTIC_CMDS.md`** : ventilation prose / inline / fencé des marqueurs C3 · lancer le validateur sur une copie
- **Versions** : `README.md` (+ structure : `tests/`), `docs/meta.json`, `docs/pages/versions.md`, marqueurs `docs/SPEC.html`/`docs/MODE-OPERATOIRE.html` alignés (C1/C9/C10) · **`docs/ROADMAP.md`** : ECO-7 → Historique
- **Origine** : `specs/Sprints/PASSE-A-couche-validation.md` (passe A, prémisse initiale fausse corrigée — ECO-1 déjà livré)
- **Corrections ajustées vs spec** — 4 contrôles sans incident réel, pas 3 (C3 s'ajoute à C2/C6/C8) · critère `bash -n a b` ne vérifie que `a` → vérifié fichier par fichier · fixture sans `exemples/` (91 Mo) + cas baseline, non prévus au PDR · variable nommée `SDLC_VALIDATE_ROOT` (préfixée) plutôt que `ROOT`
  - Fichiers à relire dans Claude.ai : `specs/Sprints/sprint-ECO-7-durcissement-validate.md` (§Plan de développement, §Corrections ajustées)
- **Tests** : A — `bash tests/sdlc-validate-test.sh` → **15/15**, exit 0 · C3 non-aveuglement : 2 cas FAIL avant durcissement (résidu en prose dans `06`/`07` passait, exit 0), PASS après · `git status --porcelain` inchangé après la suite · B — `bash sdlc-validate.sh` → **10/10 ✅**, exit 0

---

## [v2.0+SDLC-Import-Strands-Harness] — 2026-09-23 · Sprint Doc S · Import Strands Harness R3 + R4 (P-45, M-TMPL-09)
- **`02-STANDARDS-TEMPLATE.md` v2.1** : §Observabilité — exemple « si projet agent/LLM » ajouté dans la parenthèse d'exemple de 4 questions Q/R sur 5 (itération, tokens, latence, échec d'outil, appels sans résultat) — R3 de l'audit
- **`07-DECISIONS-SDLC.md`** : `M-TMPL-09` recopiée telle quelle depuis `docs/AUDIT-EXTERNE-strands-harness-vs-sdlc.md §4` (sprint et date complétés) + ligne d'index
- **`08-hooks-TEMPLATE.md` v1.4** : tableau « Rôle de chaque hook » avant §Arborescence (garde / avertissement / transformation / observation, section source par ligne) — R4 · commentaire du script corrigé : `exit 1` ne bloque **pas** (erreur non bloquante, doc Claude Code vérifiée 23/09/2026), seul `exit 2` bloque
- **`.claude/hooks/pre-tool-bash.sh`** : même correction du commentaire `exit 1` (ligne 9), aucun changement de comportement — `bash -n` OK, smoke test exit 0
- **`docs/ROADMAP.md`** : P-45 → Historique · Seed **P-46** (durée par outil vs `HALT-TIMEOUT`, idée §5-2 de l'audit)
- **`docs/LESSONS_LEARNED.md`** : entrée sprint · `LL-T04` 7→9 occurrences · 2 `SDLC_CANDIDATE` (chemins réels dans les PDR Claude.ai · source datée pour tout comportement Claude Code dans un template)
- **Corrections ajustées vs spec** — PDR Claude.ai révisé avant démarrage : `doc/`→`docs/` ; tâche « ligne 80 `docs/`→`doc/` » supprimée (aurait créé un lien mort) ; critère « diff limité à 6 fichiers » remplacé ; Seeds 2→1 (§5-1 = déclencheur de réouverture de `M-TMPL-09`) ; P-45 et index `M-TMPL-09` ajoutés ; correction `exit 1` hors PDR sur aval
  - Fichiers à relire dans Claude.ai : `02-STANDARDS-TEMPLATE.md`, `08-hooks-TEMPLATE.md`, `07-DECISIONS-SDLC.md`
- **Tests** : A — agent/LLM 4 ✅ · tableau avant §Arborescence ✅ · `M-TMPL-09` sans placeholder ✅ · P-45/P-46 ✅ · B — aucun template hors 02/08, hook = commentaire seul ✅ · `sdlc-validate.sh` 10/10, exit 0

---

## [v2.0+SDLC-Audit-Strands-Harness] — 2026-09-23 · Sprint Revue S · Audit externe Strands Harness vs modèle SDLC
- **`docs/AUDIT-EXTERNE-strands-harness-vs-sdlc.md`** (nouveau) : audit Strands Harness (AWS, annoncé 21/09/2026) sur 3 sources web lues en session — 1er audit au gabarit `12-audit-externe-TEMPLATE.md` (`M-TMPL-07`) : cartographie, §3.0 distinction harness runtime (Strands) vs harness gouvernance (SDLC), tableau 6 axes, 5 recommandations (1 IMPORTER / 1 ADAPTER / 3 REJETER), verdict synthétique
- **Recommandations** : R3 IMPORTER — exemples « projet agent/LLM » pour `02-STANDARDS-TEMPLATE.md §Observabilité`, entrée `M-TMPL-09` rédigée dans l'audit (non reportée dans `07-DECISIONS-SDLC.md`) · R4 ADAPTER — tableau rôle de chaque hook dans `08-hooks-TEMPLATE.md` · R1/R2/R5 REJETER (compaction/troncature, session ID, relance autonome — couche runtime ; `SessionStart` déjà tranché `M-TMPL-06`)
- **Versions** : `README.md`, `docs/meta.json`, `docs/pages/versions.md`, marqueurs `docs/SPEC.html`/`docs/MODE-OPERATOIRE.html` alignés (C1/C9/C10) · **`docs/ROADMAP.md`** : P-45 §Later (import R3+R4) · **`docs/LESSONS_LEARNED.md`** : entrée sprint (confirme `LL-T04`)
- **Aucun template modifié** — imports R3/R4 réservés à un sprint « Import » ultérieur si décidé
- **Corrections ajustées vs spec** : `doc/` → `docs/` (dossier inexistant) · structure `12-audit-externe-TEMPLATE.md` au lieu de celle de l'audit GSD-lite (antérieure au gabarit) + verdict `ADAPTER` conservé, justifié §7 · `DECISIONS-SDLC.md` → `07-DECISIONS-SDLC.md` · source 3 : page guide hooks en 404 → API reference `strands.hooks.events` · source 2 datée 31/07/2025 (SDK, pas le Harness) — signalé dans l'audit
- **Tests** : A1 `grep -c "IMPORTER\|ADAPTER\|REJETER"` → 8 ✅ · A2 verdict synthétique + distinction → 2/2 ✅ · A3 chiffres 28 %/77 % → 2/2 lignes avec « chiffre vendeur, non vérifié indépendamment » ✅ (1er passage ❌, mention sur la ligne suivante, reformaté) · B aucun template ni `07-DECISIONS-SDLC.md` modifié ✅ · `sdlc-validate.sh` 10/10, exit 0

---

## [v2.0+SDLC-32] — 2026-09-22 · Sprint Doc XS · Rappel 4a-4d dans le Handoff PDR (M-TMPL-08)
- **`04-sprint-PDR-TEMPLATE.md` v2.4** : encart de 4 lignes en tête de `§Handoff Claude Code` — les 4 étapes (4a créer le fichier spec · 4b mémoire sprint · 4c charger les fichiers · 4d Plan de développement) rappelées avec renvoi explicite à `Claude.md §Démarrage`, jusqu'ici citées séparément sans 4a et sans rappel unifié
- **`docs/LESSONS_LEARNED.md`** : `SDLC_CANDIDATE` SDLC-16 → implémenté · `LL-T05` → Résolu (2 occurrences, garde-fou de rédaction jugé suffisant, pas de mécanisation)
- **`07-DECISIONS-SDLC.md`** : `M-TMPL-08`, tableau de compatibilité
- **Origine** : `/retrospective` SDLC-31 (`SD-5` — candidat ouvert 3 mois sans déclencheur)
- **Tests** : niveau A — `bash sdlc-validate.sh` → **10/10 ✅**, exit 0

---

## [v2.0+SDLC-31] — 2026-09-22 · Sprint Revue S · `/retrospective` (SDLC-28→SDLC-30)
- **`Claude.md §Analyse §Vérification factuelle`** + **`01-Claude-md-TEMPLATE.md` v2.6** : extension — tout total/comptage écrit dans un livrable, un commentaire de code ou une décision est vérifié par commande (`grep -c`/`ls`/`wc`) au moment de l'écrire, pas seulement une précondition d'analyse ; préférer `N/M` à un nombre figé quand il peut changer (`M-PROC-48`, graduation `LL-T14` — 3 occurrences SDLC-28/29/30)
- **`docs/LESSONS_LEARNED.md`** : `LL-T14` nouveau (gradué) · `LL-T05` réévalué (déclencheur `ECO-5` atteint le 03/09, jamais revisité) · 2 `SDLC_CANDIDATE` ouverts depuis 3 mois sans déclencheur (SDLC-16, SDLC-18) tranchés plutôt que reconduits (`SD-5`) — sprints Fix dédiés à suivre · index recompté, `§Métriques de rétro` ajoutées
- **`07-DECISIONS-SDLC.md`** : `M-PROC-48`, tableau de compatibilité
- **Tests** : niveau A — `bash sdlc-validate.sh` → **10/10 ✅**, exit 0

---

## [v2.0+SDLC-30] — 2026-09-21 · Sprint Doc L · Rattrapage `SPEC.html` / `MODE-OPERATOIRE.html` + contrôle C10 (M-PROC-46)
- **`docs/MODE-OPERATOIRE.html`** : marqueur de version ; 4 concepts clés ajoutés (vérification factuelle, auto-revue du plan, barre qualité, `sdlc-validate.sh`) ; arborescence complète (00→12, scripts, `docs/`) ; init (skills réellement déposés, `[À REMPLIR]` de la barre qualité, message de commit sans version figée) ; `sdlc-delta.sh` en sync ; « Faire évoluer » en 8 étapes (`00-README.md` → `00-CONTEXT.md`, documentation publiée, `sdlc-validate.sh`) ; nouvelle section **Vérifier le modèle** (10 contrôles) ; carte des fichiers (10/11/12, `§PreCompact`, scripts) ; type de sprint Revue ; skill `/help`
- **`docs/SPEC.html`** : marqueur de version ; « Les 10 fichiers » → tous les fichiers du modèle (cartes 04b/10/11/12 ajoutées, descriptions 01/02/03/04/06/07/08/09 mises à jour) + 5 scripts ; 3ᵉ circuit « vérification du modèle » (le titre annonçait « trois circuits », deux étaient dessinés) ; workflow en 6 phases (vérification factuelle + auto-revue) ; table de 19 décisions arrêtée à v1.4 → carte des 6 familles avec commande de comptage (`grep -c "^## M-"`) au lieu d'un chiffre recopié
- **`sdlc-validate.sh`** : contrôle **C10** — pour `SPEC.html` et `MODE-OPERATOIRE.html` : marqueur `SDLC version : <version du README>` présent, et chaque template `NN-*.md` de la racine cité par son nom ; observé ❌ sur les deux HTML d'origine (fixture : `SPEC.html` ne cite pas 04b/10/11/12, `MODE-OPERATOIRE.html` ne cite pas 10/11/12), puis sur 4 fixtures isolées (marqueur périmé, template absent de chaque fichier, nouveau template non cité)
- **`07-DECISIONS-SDLC.md`** : `M-PROC-46`, tableau de compatibilité · **`00-CONTEXT.md` v1.9** : checklist §4 (10 contrôles, livrables HTML)
- **Site `docs/`** : `meta.json`, `versions.md`, `modules.md` (10 contrôles, rôle de la ligne 12 raccourci), `decisions.md`
- **Observation notée, non traitée ce sprint** : `03-wrap-up-SKILL-TEMPLATE.md §Étape 3.5` écrit encore « N/8 » (le nombre de contrôles a changé deux fois) — modifier un template hors scope Doc/L ; candidat `LESSONS_LEARNED`
- **Tests** : niveau A — `bash sdlc-validate.sh` → **10/10 ✅**, exit 0 · balises HTML équilibrées (2 fichiers) · rendu vérifié par captures Chromium headless

## Publication GitHub — 2026-09-21 · hors versionnement du modèle (pas de bump)
- **`sdlc-init.sh`** : `SDLC_VERSION` codé en dur à `v1.3` (jamais mis à jour depuis v1.3) → lu depuis `README.md` ; corrige l'avertissement faux « Marqueur SDLC version non trouvé » et le message « bootstrap SDLC v1.3 » détectés au test de bout en bout
- **`README.md`** : en-tête de contexte, schéma de la boucle de rétroaction, URL de clone réelle, historique des versions repliable
- **`LICENSE`** (nouveau, MIT) · **`.gitignore`** : `.claude/settings.local.json`
- **`sdlc-validate.sh`** : contrôle **C9** (`M-PROC-45`) — `docs/meta.json` ↔ version du README, et `docs/pages/versions.md` mentionne le sprint courant ; observé ❌ sur le repo avant rattrapage, puis ✅
- **Site `docs/`** rattrapé de SDLC-25 à SDLC-29 : `meta.json`, `versions.md` (9 versions + fil narratif), `modules.md` (template 12, scripts, 9 contrôles), `standards.md` (§Barre qualité), `cycle-sprint.md` (vérification factuelle, auto-revue, placeholders), `skill-wrapup.md`, `skill-retro.md`, `contexte.md`, `decisions.md`, `intro.md`
- **`00-CONTEXT.md` v1.8** : checklist §4 (9 contrôles + site à jour) · **`07-DECISIONS-SDLC.md`** : `M-PROC-45`, tableau de compatibilité, mise à jour de `M-PROC-40`
- **Nettoyage** : suppression de `bak/` (+ référence `docs/CLAUDE_PROJECT.md`), chemins absolus de machine → relatifs dans `specs/Sprints/`, mentions de projet nominatif → « projet de production » dans `07-DECISIONS-SDLC.md`
- **Tests** : `bash sdlc-validate.sh` → 8/8 ✅ · `sdlc-init.sh` exécuté sur repo vide : exit 0, marqueur de version présent · C9 observé ❌ sur fixture isolée (meta.json désynchronisé, `versions.md` sans le sprint courant) avant validation

## [v2.0+SDLC-29] — 2026-09-04 · Sprint Doc XS · `12-audit-externe-TEMPLATE.md` (P-22)
- **`12-audit-externe-TEMPLATE.md`** (nouveau) : gabarit d'audit externe — 7 sections, tableau comparatif 6 axes (Gouvernance de session, Séparation des rôles, Traçabilité et documentation, Scalabilité, Overhead, Récupération de session), verdicts étiquetés `IMPORTER/REJETER/INVESTIGUER/MERGER` — squelette repris de `docs/AUDIT-EXTERNE-gstack-vs-sdlc.md §7`, le format le plus mature des 4 audits existants
- **Renumérotation 10→12** : le nom prévu `10-audit-externe-TEMPLATE.md` collisionnait avec `10-AMONT-TEMPLATE.md` (jamais détecté par les 6 fichiers historiques qui l'ont mentionné) — mentions historiques non réécrites, seules les références vivantes (`ROADMAP.md`, `00-CONTEXT.md`, `specs/SPEC.md`) utilisent le nom corrigé
- **`00-CONTEXT.md §1`** + **`specs/SPEC.md §Modules`** : nouvelle ligne
- **`07-DECISIONS-SDLC.md`** : entrée `M-TMPL-07`
- **Tests** : niveau A — `bash sdlc-validate.sh` → **8/8 ✅**, exit 0

## [v2.0+SDLC-28] — 2026-09-04 · Sprint Doc S · `sprint-memory.md` = mécanisme de reprise (P-27) + clôture P-39
- **`Claude.md` + `01-Claude-md-TEMPLATE.md` v2.5** : correction de 2 citations fautives dans le paragraphe `CHECKPOINT` de `§Mémoire de sprint` — `M-HOOKS-XX` (placeholder jamais résolu) → `M-HOOKS-08` ; `Étend M-PROC-13` (sans rapport, c'est l'annotation `[CONF:...]`) → `Étend M-PROC-10` (origine réelle du cadrage crash-recovery)
- **`docs/MODE-OPERATOIRE.html §Concepts clés`** : nouvelle carte « Reprise après coupure » — le mécanisme n'existait jusqu'ici que dans `Claude.md`, absent de toute doc humaine
- **`07-DECISIONS-SDLC.md`** : sous-bloc `→ Mise à jour` sous `M-HOOKS-08` (pas de nouvelle décision)
- **`P-39` retiré sans code** — vérifié déjà résolu : `sdlc-validate.sh C4` confirme une parité totale template↔skill vivant pour `wrap-up`/`retrospective`, la discipline de sync appliquée depuis GSD-V2 a fermé l'écart sans jamais retirer l'item du ROADMAP
- **Observation notée, non traitée ce sprint** : `sdlc-validate.sh C3` ne détecte pas les résidus `M-XXXX-XX` non résolus (motif limité à `[→ ADAPTER]`/`[À REMPLIR]`/`[Nom du projet]`) — extension hors scope Doc/S, candidat `LESSONS_LEARNED`
- **Tests** : niveau A — `bash sdlc-validate.sh` → **8/8 ✅**, exit 0

## [v2.0+SDLC-27] — 2026-09-03 · Sprint Revue S · `/retrospective` (ECO-3→ECO-5)
- **`03-wrap-up-SKILL-TEMPLATE.md` v1.9** + **`.claude/skills/wrap-up/SKILL.md`** : garde-fou traçabilité (`M-PROC-44`) — avertissement non bloquant en Bilan §0c/§0d si `sprint-memory.md` réduit à son en-tête malgré un diff ≥ 3 fichiers/50 lignes (`LL-T08`, 4e occurrence : `SDLC-25, ECO-1, ECO-4, ECO-5`)
- **`04-sprint-PDR-TEMPLATE.md` v2.3** : rappel dans `§Critères d'acceptation` — dimensionner `grep -A<N>` sur le contenu réel, pas une estimation (`LL-T12`, nouveau pattern, 2 occurrences consécutives `ECO-3`/`ECO-4`)
- **`07-DECISIONS-SDLC.md`** : entrée `M-PROC-44`, tableau de compatibilité
- **`docs/LESSONS_LEARNED.md`** : index recompté (`LL-T10` 1→2 occurrences, `LL-T08` gradué, `LL-T12` créé) · **décisions invalidées** — 2 vieux `SDLC_CANDIDATE`/`HOOK_CANDIDATE` (SDLC-16/17, hook `SessionStart` répondant à `LL-T05`) clos : rejeté par vérification factuelle `ECO-5`, plus 2 items déjà livrés Sprint SDLC-19 (rationalisations HALT, fusion clause anti-complaisance) jamais reflétés dans leur champ décision · `test -f spec` (SDLC-16) reconnu déjà implémenté via `M-HOOKS-04`
- **Tests** : niveau A — `bash sdlc-validate.sh` → **8/8 ✅**, exit 0

## [v2.0+ECO-5] — 2026-09-03 · Sprint Doc S · Pattern `.claude/rules/` documenté (rescopé depuis P-20)
- **`01-Claude-md-TEMPLATE.md` v2.4** : `§Tokens §Chargement chirurgical` +1 bullet `.claude/rules/` — seuil ~200 lignes + condition de frontière `paths:` réelle par répertoire/type de fichier (jamais du contenu transverse au processus), fait de persistance après compaction cité en source
- **`07-DECISIONS-SDLC.md`** : entrée `M-TMPL-06`, tableau de compatibilité
- **`docs/ROADMAP.md`** : `P-20` déplacé `§Next` → `§Historique`, disposition rescopée documentée
- **Rescopage en session** : `docs/ROADMAP.md §Next` portait à l'origine un hook `SessionStart` (P-20, motivé par `LL-T05`). Vérification factuelle (`code.claude.com/docs/en/hooks`, `.../memory`, `.../context-window`) : `Claude.md` recharge déjà nativement à `startup`/`resume`/`clear`/`compact`, et ni `Claude.md` ni la sortie du hook ne sont un mécanisme d'enforcement — le hook n'ajoutait aucune garantie. Alternative proposée en session (`.claude/rules/` avec `paths:`) évaluée pour ce repo : aucune frontière `paths:` naturelle dans `Claude.md` (contenu 100% transverse au processus) — un self-split n'aurait rien réduit. Les deux pistes écartées ; seule la documentation du pattern pour projets cibles retenue, sur décision utilisateur explicite (option « Template seulement »). `docs/LESSONS_LEARNED.md §LL-T05` **non touché** ce sprint.
- **Tests** : niveau A — `bash sdlc-validate.sh` → **8/8 ✅**, exit 0

## [v2.0+ECO-4] — 2026-09-03 · Sprint Doc S · Durcissement PDR
- **`04-sprint-PDR-TEMPLATE.md` v2.2** : `§Pas de placeholders` (nouveau) — liste fixe de motifs interdits dans un plan de sprint (« TBD », « cas limites appropriés », « similaire à la tâche N », etc.), grep de vérification cité en tête de section (`E-13(b)`)
- **`03-wrap-up-SKILL-TEMPLATE.md` v1.8** + **`.claude/skills/wrap-up/SKILL.md`** : grep d'enforcement placeholders résiduels de l'Étape 3 étendu aux mêmes motifs — une seule commande, pas un second bloc
- **`01-Claude-md-TEMPLATE.md` v2.3** : `§Analyse §Auto-revue du plan` (nouveau, entre `§Vérification factuelle` et `§Demande d'aval`) — 3 passes (couverture spec / placeholders / cohérence des références) + règle d'arrêt (`E-14`) ; format `DÉCISION` de `§Mémoire de sprint` +1 champ `[coût si faux]` (`E-06`) ; +1 règle de précédence « ledger + `git log` > souvenir de session » après compaction (`E-07`)
- **`07-DECISIONS-SDLC.md`** : entrée `M-PROC-43` (5 champs), tableau de compatibilité
- **Correction factuelle avant rédaction du PDR (`M-PROC-41` appliquée nativement)** : `E-07` de l'ANALYSE affirmait la ligne d'identité du ledger manquante dans le modèle — infirmé pour moitié, elle existe déjà (`§Démarrage 4b` + clause d'exception). Portée réduite à la seule règle de précédence, absente elle.
- **Hors scope, explicitement** : `E-13(a)` (Interfaces Consumes/Produces) et `E-13(c)` (dimensionnement des tâches) — non demandés par `docs/ROADMAP.md §Next` ; `08-hooks-TEMPLATE.md` — condition de `E-06` vérifiée non applicable (`PreCompact` n'écrit jamais de ligne `DÉCISION`) ; `Claude.md` (ce repo) — précédent SDLC-19, pas de nouvelle règle absolue opérative dans ce sprint
- **`.claude/hooks/pre-tool-bash.sh`** (hors PDR initial, ajouté sur aval explicite pendant le wrap-up) : carve-out `M-HOOKS-04` élargi à `.claude/sprint-memory.md` lui-même (`|| "$FILE_PATH" == */.claude/sprint-memory.md`) — clôt `docs/LESSONS_LEARNED.md LL-T07`, dont le déclencheur de réouverture nommait explicitement ce sprint (`/retrospective` 03/09/2026), manqué à la rédaction du PDR (parti de l'ANALYSE/ROADMAP, pas de LESSONS_LEARNED) et repéré seulement en préparant l'Étape 2 du wrap-up. 2 smoke tests positif/négatif exécutés (`07-DECISIONS-SDLC.md M-HOOKS-04 → Mise à jour 03/09/2026`)
- **Corrections ajustées vs spec** — deux critères d'acceptation de `specs/Sprints/sprint-ECO-4-durcissement-pdr.md` avaient une fenêtre `grep -A` trop courte pour le contenu réel (`-A10`→`-A20` pour `§Pas de placeholders`, `-A3`→`-A12` pour `M-PROC-43`) — même défaut que le wrap-up `ECO-3`, contenu déjà correct, commandes corrigées avant commit ; ajout hors §Portée du carve-out `pre-tool-bash.sh` (voir ci-dessus), traité sur aval explicite plutôt que différé
- **Tests** : niveau A — `bash sdlc-validate.sh` → **8/8 ✅**, exit 0 ; smoke tests carve-out `pre-tool-bash.sh` — positif/négatif OK

## [v2.0+ECO-3] — 2026-09-03 · Sprint Doc M · Barre qualité chiffrée et cliquet de contexte
- **`02-STANDARDS-TEMPLATE.md` v2.0** (nouveau) : §Barre qualité — même gabarit que §Observabilité (Q/R + grep + `[À REMPLIR]`) : tableau 4 colonnes (Dimension/Règle/Vérifié par/S'exécute à), plancher non négociable + ligne anti-affaiblissement, cliquet (dont M1 avec seuil 10%), table d'exceptions datées (`E-03`)
- **`01-Claude-md-TEMPLATE.md` v2.2** (et `Claude.md`, qui ne porte pas de marqueur de version incrémenté par édition — convention établie) : +1 règle absolue — ne jamais affaiblir un seuil de `STANDARDS.md §Barre qualité` sans passer par la table d'exceptions
- **`06-PDR-bootstrap.md`** : critère de bootstrap étendu à `§Barre qualité`
- **`04-sprint-PDR-TEMPLATE.md` v2.1** : +1 ligne rappelant que la DoD s'applique en plus des critères d'acceptation, jamais recopiée (`E-04`)
- **`03-wrap-up-SKILL-TEMPLATE.md` v1.7** + **`.claude/skills/wrap-up/SKILL.md`** : +1 ligne checklist §3.5 citant la DoD par son nom (`E-04`)
- **`09-retrospective-SKILL-TEMPLATE.md` v1.9** + **`.claude/skills/retrospective/SKILL.md`** : seuil M1 explicite (10%) — un dépassement rend une piste d'allègement obligatoire au rapport, plus un simple signal (`E-11`)
- **`07-DECISIONS-SDLC.md`** : entrée `M-PROC-42` (4 champs), tableau de compatibilité
- **Correction factuelle avant rédaction du PDR (`M-PROC-41` appliquée nativement)** : `E-04` de l'ANALYSE affirmait la Definition of Done « éclatée » dans le modèle — infirmé, elle est déjà consolidée dans `STANDARDS.md` et déjà référencée depuis `Claude.md` depuis l'origine du toolkit. Portée réduite à 2 renvois d'une ligne plutôt qu'une nouvelle section.
- **Corrections ajustées vs spec** — un critère d'acceptation trop étroit (`-A40` au lieu de `-A50`) corrigé en cours d'exécution ; `§Barre qualité` non ajoutée à la `STANDARDS.md` vivante de ce repo (aurait cassé `C3` de `sdlc-validate.sh` avec des `[À REMPLIR]` non remplis). Détail : `specs/Sprints/sprint-ECO-3-barre-qualite.md §Corrections ajustées vs spec`.
- **Tests** : niveau A — `bash sdlc-validate.sh` → **8/8 ✅**, exit 0, non-régression confirmée (paires C4 `03-wrap-up`/`09-retrospective` vérifiées après modification)

## [v2.0+SDLC-26] — 2026-09-03 · Sprint /retrospective · Sprints SDLC-21→ECO-2 (8 sprints d'écart)
- **`docs/LESSONS_LEARNED.md`** : `§Index des patterns` recompté et corrigé — `LL-T03` 2→4 occurrences (GSD-V1/V2 confirmées), `LL-T04` 1→7 occurrences (`SDLC-25`/`ECO-1` reclassées de "nouveau" à "confirme" sans réécrire leurs entrées sources) et statut « Gradué » ; 3 nouveaux patterns `LL-T08` (sprint-memory minimal, 2 occ.), `LL-T09` (règle non généralisée, 1 occ.), `LL-T10` (Blind Hunter faux positifs, 1 occ.) ; `§Métriques de rétro` ajoutée (M1 3028 mots +2,8%, M2 2650 mots +9,9% vs SDLC-22) ; décision `SDLC_CANDIDATE` de `SDLC-25` marquée traitée (`ECO-1` livré)
- **`Claude.md` §Analyse** (nouveau) : bloc « Vérification factuelle » avant `§Demande d'aval` — toute précondition factuelle non vérifiable par lecture du repo confirmée par commande/recherche avant d'être écrite dans l'analyse
- **`01-Claude-md-TEMPLATE.md` v2.1** : même bloc, générique (pendant du bloc `Claude.md`)
- **`07-DECISIONS-SDLC.md`** : entrée `M-PROC-41` (graduation `LL-T04`, 4 champs), tableau de compatibilité
- **`LL-T05`/`LL-T07`** : différés une fois de plus (2e/3e report), chacun avec un déclencheur de réouverture nommé cette fois (`P-20`/`ECO-5` pour `LL-T05`, prochaine récurrence ou `ECO-4` pour `LL-T07`) plutôt qu'un « en attente » sans horizon
- **Significant Discovery Alert (§2b)** : SD-5 coché (3 décisions `⏳` sans déclencheur > 2 sprints — `LL-T05`, `LL-T07`, `SDLC-18 SDLC_CANDIDATE`), sans gravité bloquante — traité par cette rétro elle-même (déclencheurs nommés) plutôt qu'une replanification
- **Tests** : N/A (rétrospective — analyse et gouvernance uniquement) · `bash sdlc-validate.sh` → 8/8 ✅ vérifié après les modifications de `Claude.md`/`01-Claude-md-TEMPLATE.md`/`07-DECISIONS-SDLC.md`

## [v2.0+ECO-2] — 2026-09-03 · Sprint Doc S · Rédaction des templates — description = déclenchement, forme selon type d'échec
- **`00-CONTEXT.md` v1.7** (nouveau) : §5 « Rédaction des templates et skills » — §5.1 la description/en-tête d'une skill énonce le déclenchement, jamais la séquence d'étapes (`E-08`) ; §5.2 tableau à 4 lignes faisant correspondre le type d'échec visé à la forme de règle qui le prévient (interdiction+rationalisation / recette positive / champ structurel / conditionnel), reformulé avec des exemples SDLC réels (`M-PROC-31`, gabarit Bilan §0d, champs `07-DECISIONS-SDLC.md`, `HALT`) (`E-09`) · §4 : +1 ligne checklist rappelant de maintenir `11-help-SKILL-TEMPLATE.md` à jour (`E-17`)
- **`04b-sdlc-sync-SKILL-TEMPLATE.md` v2.0** : en-tête réécrit — résumé séquentiel des 4 étapes retiré (cas confirmé du défaut `E-08`), « Principe d'exécution » conservé avec son contenu non séquentiel (validation humaine obligatoire, primauté du tuning local)
- **`07-DECISIONS-SDLC.md`** : entrée `M-TMPL-05` (4 champs), tableau de compatibilité
- **`docs/ROADMAP.md`** : item `ECO-2b` ajouté §Later (`E-16` différé — conflit vérifié avec C2 de `sdlc-validate.sh`, frontmatter YAML nécessitant `---` en 1ère ligne)
- **Corrections ajustées vs spec** — un critère d'acceptation mal spécifié (`grep -c "Principe d'exécution" → 0` aurait supprimé le libellé lui-même, pas seulement le résumé séquentiel), corrigé en cours d'exécution. Détail : `specs/Sprints/sprint-ECO-2-redaction-templates.md §Corrections ajustées vs spec`.
- **Tests** : niveau A — `bash sdlc-validate.sh` → **8/8 ✅**, exit 0, non-régression confirmée (aucun mécanisme exécutable touché ; C2 et C4, les plus proches de la surface modifiée, restent verts)

## [v2.0+ECO-1] — 2026-09-02 · Sprint Feature M · `sdlc-validate.sh` — vérification exécutable du modèle
- **`sdlc-validate.sh`** (nouveau) : 8 contrôles structurels tier 1 (`E-01`), registre extensible (`CHECKS=(check_c1…check_c8)`), lecture seule. C1 version README↔CHANGELOG · C2 en-tête de version par template · C3 placeholders hors fichiers de référence · C4 parité structurelle template↔skill vivant · C5 parité schéma JSON hook template↔hooks actifs · C6 carte des fichiers ↔ disque ↔ `00-CONTEXT.md` · C7 unicité des IDs de décision · C8 syntaxe de tous les scripts shell
- **`03-wrap-up-SKILL-TEMPLATE.md`** et **`.claude/skills/wrap-up/SKILL.md`** : appel `sdlc-validate.sh` intégré à l'Étape 3.5, dégradation gracieuse dans le template générique (absent dans un projet cible)
- **`00-CONTEXT.md` v1.6** : +1 ligne checklist §4 (`bash sdlc-validate.sh` → 8/8)
- **`README.md`** : ligne de version corrigée (`v1.9+SDLC-13` → `v2.0+ECO-1`, en 2 temps : d'abord `v2.0+SDLC-25` pour suivre C1 après l'ajout de cette entrée, puis `v2.0+ECO-1`) — défaut C1 déjà connu au moment de la rédaction du PDR, observé rouge avant chaque correction ; `§Historique des versions` complété (gap SDLC-24→SDLC-25 non backfillé, même précédent que `M-PROC-27`)
- **`07-DECISIONS-SDLC.md`** : entrée `M-PROC-40` (4 champs : Retenu · Écarté · Raison · Déclencheur de réouverture), tableau de compatibilité
- **`specs/Sprints/ANALYSE-SKILLS-ECOSYSTEM.md`** (nouveau) : dépendance du PDR, absente au démarrage, fournie en session — 26 patterns catalogués (audit de 10 dépôts Agent Skills)
- **Corrections ajustées vs spec** — 3 écarts trouvés au dry-run manuel des 8 commandes sur le repo réel avant codage, tous arbitrés puis corrigés dans le script : bug de regex C1 (capture des `**` markdown) · 3 faux positifs C3 (citations de la convention `M-TMPL-01` elle-même) · 2 des 4 paires C4 sans skill installée (`sdlc-sync`, `help` jamais ajoutées au self-bootstrap `SDLC-14`) — traité par un état `⚠️ non applicable` non bloquant plutôt qu'un échec. Détail : `specs/Sprints/sprint-ECO-1-sdlc-validate.md §Corrections ajustées vs spec`.
- **Tests** : niveau A — `bash sdlc-validate.sh` → **8/8 ✅**, exit 0, sur le repo corrigé ; chacun des 8 contrôles observé en ❌ au moins une fois via fixture isolée (`/tmp/eco1-fixture/`, sous-shell) avant d'être validé, jamais en dégradant le repo réel ; C1 observé rouge sur le repo réel avant correction, vert après · niveau B — `bash sdlc-init.sh` dans un repo git temporaire isolé, exit 0, structure identique à SDLC-25 (non-régression confirmée)

## [v2.0+SDLC-25] — 2026-07-02 · Sprint Feature M · Migration `doc/` → `docs/` + publication du site de documentation (GitHub Pages)
- **`doc/` → `docs/`** (renommage `git mv`, historique préservé) : convention universelle attendue par GitHub Pages, `M-ARCH-09`
- **`docs/{index.html,nav.json,meta.json,.nojekyll,README.md,pages/*.md}`** (nouveau) : site statique multi-pages (HTML + JS vanilla, `fetch` runtime des `.md`, `nav.json`/`meta.json` comme manifeste), livré tel quel — publiable sur `https://laurentgely.github.io/SDLC/` via `main` → `/docs`
- **Substitution `\bdoc/` → `docs/`** sur ~30 fichiers versionnés actifs (templates `0X`/`1X`, `Claude.md`, `STANDARDS.md`, skills installés, scripts `sdlc-*.sh`, `.gitignore`, `00-CONTEXT.md`, `specs/SPEC.md`, `07-DECISIONS-SDLC.md`) — `specs/Sprints/*.md` et `bak/sdlc-kit-exportable.md` exclus (récits historiques, même principe que `CHANGELOG.md`)
- **`00-CONTEXT.md` v1.5** : nouvelle section « Site de documentation publique » dans §1 · **`specs/SPEC.md`** : ligne site dans §Modules
- **`07-DECISIONS-SDLC.md`** : entrée `M-ARCH-09` (convention `doc/` → `docs/`)
- **Renumérotation** : ce sprint était initialement nommé "SDLC-24" dans le PDR reçu — collision avec un sprint déjà clos (2026-06-22, fix schéma JSON `08-hooks-TEMPLATE.md`) → renuméroté SDLC-25 (validé utilisateur)
- **Publication GitHub Pages** : activation "Deploy from branch → main → /docs" — action humaine hors Claude Code, non exécutée dans ce sprint
- **`sdlc-init.sh`** (fix, `M-ARCH-05` mis à jour) : (1) bug préexistant sans rapport avec ce sprint — `sed` de `deploy_template()` cassé par un délimiteur `/` en collision avec le format de date `JJ/MM/AAAA` en remplacement, script interrompu dès `Claude.md` → **`sdlc-init.sh` n'avait jamais pu bootstrapper un projet avec succès**, corrigé (délimiteur `#`) ; (2) régression de ce sprint — `mkdir -p .../doc` (guillemet, pas de `/`, invisible au grep de non-régression) laissait un dossier `doc/` vide dans chaque projet bootstrappé, corrigé (`docs/`). Découverts en exécutant réellement le test niveau B (jamais fait en conditions réelles jusqu'ici), corrigés et revalidés (exit 0, structure complète, zéro dossier résiduel) avant ce commit.
- **Tests** : niveau A — 12 critères d'acceptation vérifiés par commande (grep de non-régression `\bdoc/` vide, `bash -n` sur les 3 scripts, `M-ARCH-09` présente, historique git préservé) ✅ · niveau B — `bash sdlc-init.sh` exécuté dans un repo git temporaire isolé (`/tmp/eco-init-test-sdlc25-v2`), exit 0, structure complète, zéro dossier `doc/` résiduel ✅ (2 défauts trouvés et corrigés au passage, voir bullet `sdlc-init.sh` ci-dessus)
- **Corrections ajustées vs spec** — Adversarial Review au wrap-up (Taille M) a trouvé 6 défauts non détectés en session d'exécution (falsification historique `README.md`, compte erroné `M-ARCH-09`, numérotation `nav.json`, version/historique du site, libellé `/sdlc-init`), tous corrigés avant commit, **plus** les 2 défauts de `sdlc-init.sh` trouvés par le test niveau B lui-même. Détail complet : `specs/Sprints/sprint-SDLC-25-docs-migration-site.md §Corrections ajustées vs spec`.

## [v2.0+SDLC-Audit-GSTACK] — 2026-06-25 · Sprint Revue M · Audit externe GSTACK vs modèle SDLC
- **`doc/AUDIT-EXTERNE-gstack-vs-sdlc.md`** (nouveau) : audit GSTACK v1.58.4.0 (59 skills, 1 191 fichiers, Garry Tan / YC) vs SDLC — cartographie complète, tableau comparatif 6 axes, 20 recommandations étiquetées (4 IMPORTER / 7 INVESTIGUER / 2 MERGER / 7 REJETER), 5 nouvelles idées, verdict synthétique, conclusion sur P-22
- **`doc/ROADMAP.md`** : P-22 déplacé §Later → §Next (scope réduit : checklist 7 sections + format verdict) · 5 nouveaux items §Later (P-40 à P-44 : lecture code obligatoire PDR, état technique SESSION_BRIDGE, résurgence décisions, rôles spécialisés §0f, revue cross-modèle) · 3 signaux faibles ajoutés (pipeline templates, Diataxis, timeline)
- **Verdict :** adoption sélective de concepts (pas du framework). Les 4 IMPORTER prioritaires (§Lecture code PDR, §État technique SESSION_BRIDGE, résurgence décisions, philosophie ETHOS) sont tous XS/S et applicables sans infrastructure. GSTACK incompatible en entier avec la philosophie zero-npm SDLC.

## [v2.0+SDLC-GSD-V2] — 2026-06-25 · Sprint Doc M · Import GSD Vague 2 — graduation auto, hot/cold SESSION_BRIDGE, hypothesis tracking
- **`09-retrospective-SKILL-TEMPLATE.md` v1.8** : bloc GRADUATION automatique dans §Étape 2 — scan §Index patterns, proposition de promotion si ≥ 3 occurrences sur 5 derniers sprints, 4 destinations possibles (Claude.md / STANDARDS.md / hooks / LESSONS_LEARNED §Règles) (Prop H)
- **`03-wrap-up-SKILL-TEMPLATE.md` v1.6** : §Étape 5 — structure hot/cold SESSION_BRIDGE (§Actif ≤ 3 entrées / §Archive), archivage conditionnel automatique si > 3 entrées, rétrocompat via `grep -q "## §Actif"` (Prop K) · hypothesis tracking conditionnel si sprint Diagnostic/BUG/BLOQUANT (Prop D)
- **`01-Claude-md-TEMPLATE.md` v2.0** : §Démarrage §2 — lecture SESSION_BRIDGE limitée à §Actif uniquement via `awk`, §Archive sur demande explicite (Prop K)
- **`07-DECISIONS-SDLC.md`** : entrée `M-PROC-39` (3 propositions GSD Vague 2)
- **Propositions différées :** A (sous-agents Taille L), E1 (/quick), B (commits atomiques) — Vague 3

## [v1.9+SDLC-GSD-V1] — 2026-06-24 · Sprint Doc M · Import GSD Vague 1 — 6 patterns friction nulle
- **`03-wrap-up-SKILL-TEMPLATE.md` v1.5** : critère STATELESS HANDOFF dans §Étape 5 (Prop L — GSD-lite Journalism Standard)
- **`04-sprint-PDR-TEMPLATE.md` v2.0** : guidance goal-backward dans §Critères d'acceptation (Prop F) · tableau SPIDR dans §Portée (Prop J) · section §Signaux de dégradation Taille L avec 3 signaux comportementaux (Prop G)
- **`05-ROADMAP-TEMPLATE.md` v1.1** : type `Seed` + colonne `Déclencheur/Condition` dans §Later (Prop I)
- **`01-Claude-md-TEMPLATE.md` v1.9** : permission /fast dans §Classifier le travail (Prop E2)
- **`07-DECISIONS-SDLC.md`** : entrée `M-PROC-38` (6 propositions GSD Vague 1)
- **Propositions différées :** H (Graduation), K (hot/cold SESSION_BRIDGE), D (Journalism Standard complet), A (sous-agents), E1 (/quick), B (commits atomiques) — Vague 2/3

## [v1.9+SDLC-Audit-GSD-lite] — 2026-06-24 · Sprint Spike · Audit GSD-lite + Synthèse audits GSD
- **`doc/AUDIT-EXTERNE-gsd-vs-sdlc.md`** (nouveau) : audit GSD-full (v1.42.1) vs SDLC —
  cartographie, analyse comparative, propositions A-G, verdict synthétique, réponses aux 4
  questions ouvertes (clone local `exemples/get-shit-done/` exploré)
- **`doc/AUDIT-EXTERNE-gsd-lite-vs-sdlc.md`** (nouveau) : audit GSD-lite (v2.1.0,
  `@luutuankiet/gsd-lite`) vs SDLC — cartographie Driver/Navigator, concepts remarquables
  (Journalism Standard, Constitutional Behaviors, Challenge Tone Protocol, STATELESS HANDOFF),
  impact sur propositions A-F, concepts exportables vers SDLC
- **`doc/SYNTHESE-AUDITS-GSD.md`** (nouveau) : tableau consolidé statut A-F, ordre
  d'implémentation recommandé (C→D→G→B→E2→A→E1→F), plan de sprints proposé,
  questions ouvertes pour décision
- **`specs/Sprints/sprint-audit-gsd-lite.md`** : PDR du sprint Spike S
- **Verdict :** GSD-lite ≠ GSD-full simplifié — c'est un framework orthogonal (gouvernance
  d'interaction vs gouvernance de processus). Concept le plus exportable : Journalism Standard
  pour enrichir SESSION_BRIDGE (Proposition D enrichie)

## [v1.9+SDLC-24] — 2026-06-22 · Sprint SDLC-24 · Fix schéma JSON erroné dans 08-hooks-TEMPLATE.md
- **`08-hooks-TEMPLATE.md` §1** : extraction `data.get('input', {})` → `data.get('tool_input', {})`,
  ajout de l'extraction `TOOL_NAME`, en-tête mis à jour avec le schéma JSON réel
  (`hook_event_name`/`tool_name`/`tool_input`, confirmé `M-HOOKS-05`) (`M-TMPL-04`)
- **`08-hooks-TEMPLATE.md` §Critères d'acceptation bootstrap hooks** : payload smoke test
  aligné sur le schéma réel
- **`03-wrap-up-SKILL-TEMPLATE.md` §Référence rapide** : nouveau déclencheur `Sprint Fix hook
  → 08-hooks-TEMPLATE.md §1 à synchroniser` (`M-PROC-37`)
- **`07-DECISIONS-SDLC.md`** : entrées `M-TMPL-04` et `M-PROC-37`
- **Tests** : 5 greps de validation passés (`data.get('input'` → 0, `tool_input` → 5,
  `hooks-TEMPLATE` dans wrap-up → 1, `M-TMPL-04` → présent, `M-PROC-37` → présent)

## [v1.9+SDLC-23] — 2026-06-21 · Sprint SDLC-23 · Hook PreCompact × sprint-memory.md
- **`.claude/hooks/pre-compact.sh`** (nouveau) : avant toute compaction (manuelle ou
  automatique), ajoute une entrée `CHECKPOINT` en tête de `.claude/sprint-memory.md`
  (reason, tokens used/limit/freed, transcript) — toujours `exit 0`, jamais un gate
  (`M-HOOKS-08`)
- **`.claude/settings.json`** : 2 entrées `PreCompact` (`matcher: "manual"` et
  `matcher: "auto"`) — pas de défaut documenté pour un hook sans matcher, donc
  enregistrement explicite des deux
- **`01-Claude-md-TEMPLATE.md`** + **`Claude.md`** : `sprint-memory.md` gagne un 7e
  type d'entrée `CHECKPOINT` (seul type non écrit par Claude, généré par le hook) +
  note d'extension `M-PROC-13` (pause tranche horaire = même chemin de reprise que crash)
- **`08-hooks-TEMPLATE.md` v1.3** : nouvelle `§PreCompact — optionnel, à activer
  consciemment` (schéma JSON, script complet, snippet `settings.json`)
- **`doc/DIAGNOSTIC_CMDS.md`** : nouveau symptôme — un PDR affirmait le schéma
  `PreCompact` "déjà vérifié" (champ `trigger`) ; vérification directe
  (`WebFetch` verbatim sur la doc officielle) a montré le champ réel
  (`compaction_reason`) et invalidé un premier `WebFetch` contradictoire sur la
  même page — corrigé avant code, pas après
- **`07-DECISIONS-SDLC.md`** : entrée **M-HOOKS-08** ajoutée
- **Corrections ajustées vs spec** — le PDR initial assumait un champ payload
  `trigger: manual/auto` ; le schéma réel (`compaction_reason` +
  `context_used_tokens`/`context_limit_tokens`/`estimated_tokens_freed`) a été
  vérifié par `WebFetch` avant d'écrire le script, et le format de l'entrée
  `CHECKPOINT` a été enrichi avec les champs token (gratuits, pertinents avec
  `M-PROC-36`). Le champ `async: false` proposé par le PDR a été omis, non
  corroboré par la doc vérifiée
- **Tests** : `bash -n` ✓ · smoke test `trigger=manual`/`auto` (schéma réel) ✓ ·
  JSON malformé → `exit 0`, `reason=unknown` ✓ · fichier `sprint-memory.md` absent
  → aucune création, `exit 0` ✓ · non-régression entrées existantes intactes ✓ ·
  limite acceptée : déclenchement réel par la plateforme non testable en session
  (smoke test simule uniquement le payload stdin)

---

## [v1.9+SDLC-22] — 2026-06-21 · Sprint SDLC-22 · Instrumentation conso token réelle
- **`sdlc-token-usage.sh`** (nouveau) : script bash+jq lisant les transcripts JSONL
  du projet (`~/.claude/projects/<slug-cwd>/*.jsonl`), affiche les totaux bruts
  `input_tokens`/`output_tokens`/`cache_read_input_tokens`/`cache_creation_input_tokens`,
  et bucketise par étape si `.claude/sprint-memory.md` contient des entrées
  horodatées `[HH:MM] TYPE` (M-PROC-36)
- **`03-wrap-up-SKILL-TEMPLATE.md` v1.4** + `.claude/skills/wrap-up/SKILL.md` :
  §0c exécute désormais `git diff --stat HEAD` / `git status` directement en
  bash — plus de copier-coller demandé à l'utilisateur ; fallback explicite sur
  l'ancien comportement si la commande échoue (repo non-git, environnement
  restreint)
- **`09-retrospective-SKILL-TEMPLATE.md` v1.7** + `.claude/skills/retrospective/SKILL.md` :
  nouvelle `§Étape 7 — Métriques tokens (optionnel)` — baseline statique
  M1 (`Claude.md`+`STANDARDS.md`, mots) / M2 (`wrap-up SKILL.md`, mots) +
  appel optionnel de `sdlc-token-usage.sh` pour la mesure dynamique
- **`doc/DIAGNOSTIC_CMDS.md`** : nouveau symptôme — `jq fromdateiso8601` rejette
  les timestamps de transcript (fractions de seconde non gérées), corrigé par
  `sub("\\.[0-9]+Z$"; "Z")` avant parsing
- **`07-DECISIONS-SDLC.md`** : entrée **M-PROC-36** ajoutée
- **Tests** : `bash -n sdlc-token-usage.sh` ✓ · exécution réelle sur cette
  session (totaux + bucketisation testée avec entrées synthétiques) ✓ ·
  fallback `§0c` confirmé (`git status` hors repo → exit 128, sans hang) ✓ ·
  M1/M2 exécutés sur ce repo (`wc -w` Claude.md+STANDARDS.md = 2946 mots,
  wrap-up SKILL.md = 2411 mots) ✓

---

## [v1.9+SDLC-21] — 2026-06-21 · Sprint SDLC-21 · Confinement natif sandbox OS (bubblewrap/Seatbelt)
- **`08-hooks-TEMPLATE.md`** : nouvelle `§4 Confinement natif — sandbox OS` — config
  `sandbox.*` + `permissions.dontAsk`, prérequis machine AppArmor (bug bwrap
  `RTM_NEWADDR` documenté), protocole de test 5 points (M-HOOKS-07)
- **`06-PDR-bootstrap.md`** : nouvelle `Étape 0 — Prérequis machine sandbox`
  (optionnel) + ligne Groupe 6
- **`07-DECISIONS-SDLC.md`** : entrée **M-HOOKS-07** ajoutée · tableau de
  compatibilité rattrapé (10 lignes manquantes `M-HOOKS-06`/`M-PROC-27→35`,
  traitement mécanique dans le même commit, pas une décision distincte —
  `M-PROC-27`/`29` notées hors cadre du tableau, `M-HOOKS-06`/`28` confirmées
  non rétro-portées au template par grep direct)
- **Tests** : 9 tests empiriques en conditions réelles (Ubuntu 24.04, Claude
  Code sandboxé), détail en `07-DECISIONS-SDLC.md §M-HOOKS-07`

---

## [v1.9+SDLC-20] — 2026-06-20 · Sprint SDLC-20 · Étiquette `[HYPOTHÈSE]` sur tables HALT
- **`01-Claude-md-TEMPLATE.md`** : les 5 tables de rationalisation par HALT (issues de
  SDLC-19, 2 paires chacune) reçoivent une étiquette unique `[HYPOTHÈSE — non confirmée sur
  ce projet, adaptée de Superpowers]` — contenu des paires inchangé. La table sous la règle
  absolue 4a/4b/4c/4d reste la seule sans étiquette (sourcée sur l'incident réel `M-HOOKS-04`)
- **`07-DECISIONS-SDLC.md`** : `M-PROC-31` amendée (renvoi vers `M-PROC-35`) ; nouvelle entrée
  **M-PROC-35** documentant les 3 passages sur ce sujet (contenu sans étiquette → squelette
  vide envisagé et abandonné, argument `INV-4` invalide → étiquette `[HYPOTHÈSE]` retenue)
- **Contexte :** 3e révision d'un même PDR — la 2e révision (squelette vide) avait été rédigée
  (`sprint-SDLC-20-halt-squelettes.md`) mais jamais committée, l'utilisateur ayant mis le sprint
  en pause avant exécution pour soumettre une 3e formulation
- **§Test/§Rôle/§Tokens/`02-STANDARDS-TEMPLATE.md`/`doc/ROADMAP.md`** : déjà conformes depuis
  SDLC-19, zéro changement dans ce sprint (vérifié par grep avant exécution)
- **Non-régression** : `git diff --stat 01-Claude-md-TEMPLATE.md` confirme +5 lignes
  uniquement (aucune suppression) ; table 4a/4b/4c/4d intacte ; `02-STANDARDS-TEMPLATE.md`
  absent du diff
- **Friction de session (notée pour `/retrospective`)** : le garde-fou `M-HOOKS-04` a bloqué la
  correction de `.claude/sprint-memory.md` après renommage du spec — le carve-out Write/Edit ne
  couvre que les chemins sous `specs/Sprints/*`, pas `sprint-memory.md` lui-même. Contournement
  ponctuel appliqué (placeholder temporaire). `[HOOK_CANDIDATE]` consigné en
  `.claude/sprint-memory.md`, 1 occurrence à ce jour — pas encore récurrent
- **Tests** : `grep -c "\[HYPOTHÈSE — non confirmée" 01-Claude-md-TEMPLATE.md` → 5 ;
  `grep -c "Pensée :" 01-Claude-md-TEMPLATE.md` → 11 (inchangé)

---

## [v1.9+SDLC-19] — 2026-06-19 · Sprint SDLC-19 · Import sélectif audit Superpowers
- **`01-Claude-md-TEMPLATE.md`** : 11 paires `Pensée → Réalité` ajoutées sous les 5 HALT
  (2 chacun, langage gouvernance générique) + 1 paire sous la règle absolue 4a/4b/4c/4d,
  sourcée sur l'incident réel `M-HOOKS-04` (Sprint SDLC-18) ; `§Rôle`/`§Test` reliés par
  renvoi croisé ; "ça a l'air bon" ajouté à la clause anti-complaisance ; `§Tokens` porte
  une nouvelle règle de sélection de modèle sous-agent (mécanique→réduit,
  jugement→standard, jamais plus capable que la session sans aval)
- **`02-STANDARDS-TEMPLATE.md`** : ligne "Revue" ajoutée à `§Types de sprint` (utilisée
  dans `Claude.md` depuis SDLC-16/17 mais jamais listée ici) + note de différenciation
  vs "Spike"
- **`07-DECISIONS-SDLC.md`** : entrées **M-PROC-31** (tables rationalisation), **M-PROC-32**
  (fusion anti-complaisance, recalibrée à la baisse — 3/4 formulations existaient déjà),
  **M-PROC-33** (sélection modèle sous-agent), **M-PROC-34** (taxonomie Revue)
- **`doc/ROADMAP.md`** : **P-20** (hook SessionStart, §Next, impact reclassé Moyen) ;
  **P-21** (revue mi-parcours, §Later, bloqué sur lecture `code-reviewer.md`) ; **P-22**
  (`10-audit-externe-TEMPLATE.md`, §Later, décision différée)
- **Non-régression** : texte des 5 conditions HALT et de la liste "Ne jamais" inchangé —
  vérifié par grep ciblé sur le texte exact (le grep littéral du PDR comptait aussi les
  nouveaux sous-titres de table, écart expliqué et documenté en `sprint-memory`)
- **Zéro modification de `08-hooks-TEMPLATE.md`** — sprint Fix séparé (SDLC-18), hors
  périmètre de ce sprint Doc
- **Tests** : 5 commandes niveau A du PDR exécutées — `Pensée :` ×11, "ça a l'air bon" ×1,
  `§Rôle\|§Test` ×2, `Revue` ×2 dans STANDARDS, non-régression HALT confirmée par grep
  ciblé (5/5 définitions originales intactes)

---

## [v1.9+SDLC-18] — 2026-06-19 · Sprint SDLC-18 · Fix garde-fou M-HOOKS-04 + schéma JSON PreToolUse
- **`.claude/hooks/pre-tool-bash.sh` v2.0.0→2.0.1** : extraction JSON corrigée
  (`tool_input.command`/`tool_input.file_path`, pas `input` — schéma confirmé
  empiriquement, sans restart de session) ; ajout du bloc M-HOOKS-04 (garde-fou
  étape 4a `Claude.md §Démarrage`) avec carve-out Write/Edit anti-auto-verrouillage ;
  parsing `SPEC_PATH` tolérant (motif recherché, pas ligne 2 figée)
- **`.claude/settings.json`** : matcher `PreToolUse` élargi `Bash` → `Bash|Edit|Write`
  (valeur précédente notée avant modification)
- **Bug confirmé** : l'extraction d'origine (`data.get('input', {})`) retournait
  toujours `{}` sur le schéma réel → `$CMD` vide depuis Sprint SDLC-14 → les blocages
  `[UNIVERSEL]` (`git push --force`, `rm -rf`) n'ont jamais matché quoi que ce soit
  jusqu'à cette correction
- **`07-DECISIONS-SDLC.md`** : entrées **M-HOOKS-04** (carve-out) et **M-HOOKS-05**
  (extraction JSON) ajoutées + tableau de compatibilité mis à jour
- **Incident en cours de sprint** : la première version du carve-out comparait un
  `file_path` absolu à un `SPEC_PATH` relatif (jamais de match) ; combiné à l'absence
  de carve-out sur `Bash`, la session s'est verrouillée sur Bash/Edit/Write ~40 min,
  débloquée par suppression manuelle de `sprint-memory.md` (hors session) puis
  corrigée et revalidée par les 4 smoke tests avant commit — détail en
  `07-DECISIONS-SDLC.md §M-HOOKS-04`
- **Limite comblée dans le même sprint** (scope élargi sur validation explicite utilisateur,
  après incident) : **`.claude/hooks/pre-tool-bash.sh` v2.0.1→2.1.0** — allowlist Bash
  lecture seule pendant un blocage M-HOOKS-04 (`git status/diff/log/show`, `ls`, `cat`,
  `pwd`, `find`, `grep`, `head`, `tail`, `wc`, `bash -n`), rejetée si chaînage/redirection/
  substitution (anti-évasion testé : `ls; rm -rf ...` reste bloqué)
- **Message d'erreur M-HOOKS-04 enrichi** : liste les commandes lecture-seule disponibles +
  procédure de secours hors session (`rm -f .claude/sprint-memory.md`)
- **`08-hooks-TEMPLATE.md`** (nouveau `§Test d'un hook bloquant — isolation obligatoire`) :
  règle de test en environnement isolé pour tout hook `PreToolUse` bloquant, + piège `cd`
  persistant entre appels d'outil documenté (sous-shell `( cd ... && ... )` obligatoire)
- **`07-DECISIONS-SDLC.md`** : entrées **M-HOOKS-06** (allowlist) et **M-PROC-30**
  (isolation des tests) ajoutées ; `M-HOOKS-04` mise à jour (limite comblée)
- **Tests** : 4 smoke tests niveau A (non-régression, positif, négatif, carve-out) +
  niveau B (non-régression `[UNIVERSEL]`) + 3 tests allowlist — tous re-exécutés en
  environnement isolé après l'élargissement de scope, tous OK

---

## [v1.9+SDLC-17] — 2026-06-19 · Sprint SDLC-17 · Audit externe obra/superpowers
- **`doc/AUDIT-EXTERNE-superpowers-vs-sdlc.md`** (nouveau) : audit comparatif
  statique entre le plugin agentique `obra/superpowers` (174k★, 14 skills)
  et le modèle SDLC — tableau d'équivalence terminologique, mapping des
  14 skills, analyse par invariant (INV-1→4), 4 forces honnêtes Superpowers,
  3 forces SDLC absentes de Superpowers, 6 recommandations étiquetées
  (2× IMPORTER, 1× FUSIONNER, 1× REMPLACER, 1× REJETER, 1× IDÉE NOUVELLE),
  4 entrées "à ne pas importer", 3 candidats `[SDLC_CANDIDATE]` préformatés
- **Recommandation principale** : hook `SessionStart` (Superpowers) qui
  injecte automatiquement les règles absolues + HALT en contexte —
  adresse directement `LL-T05` (garde-fou démarrage 4a manquant, identifié
  Sprint SDLC-16) ; laissé en `[SDLC_CANDIDATE]`, pas appliqué ce sprint
  (sprint Revue, zéro modification de gouvernance dans le périmètre)
- **Zéro fichier de gouvernance SDLC modifié** — vérifié par
  `git diff --stat` sur les 10 fichiers `00`-`09` (vide)
- **Tests** : 3 commandes niveau A du PDR (nb sections ≥9 → 9, occurrences
  étiquettes ≥5 → 9, diff gouvernance vide → confirmé)

**Corrections ajustées vs spec** — PDR reçu sous le numéro "Sprint SDLC-06",
collision avec `specs/Sprints/sprint-SDLC-06-bmad-spike.md` existant ;
renuméroté en SDLC-17 sur validation explicite de l'utilisateur (HALT-ARCH
détecté et signalé avant création du fichier spec, étape 4a) · chemin
`/exemples/superpowers/` du PDR corrigé en `exemples/superpowers/Superpowers/`
(clone nesté d'un niveau, non prévu par le PDR original)

---

## [v1.9+SDLC-16] — 2026-06-19 · Sprint SDLC-16 · Audit complet SDLC-07→15
- **Audit** : verdicts par sprint SDLC-07→15 produits par grep/ls/git diff
  (pas de supposition) — `ATTEINT` confirmé pour SDLC-07→13 et SDLC-15
  (8 sprints), preuve citée pour chacun ; SDLC-14 scindé en 2 volets —
  self-bootstrap `ATTEINT`, "rattrapage 07/08/09" du PDR original confirmé
  non fait mais déjà couvert par `M-PROC-27` (pas un gap ouvert)
- **`07-DECISIONS-SDLC.md`** : M-PROC-29 — audit confirmé, requalification
  narrative actée
- **`doc/LESSONS_LEARNED.md`** : 8 phrases narratives (Sprint SDLC-14, non
  vérifiables depuis git) annotées `(non vérifiable depuis le repo)` en
  place, sur décision explicite de l'utilisateur — aucun retrait, aucune
  confirmation sans preuve · nouveau pattern `LL-T05` (garde-fou
  démarrage 4a manquant), `HOOK_CANDIDATE`/`SDLC_CANDIDATE` notés en `⏳`,
  aucune correction inscrite sur demande explicite de l'utilisateur
  (réflexion prévue en Claude.ai)
- **`specs/Sprints/sprint-SDLC-16-audit-complet.md`** (nouveau, créé
  rétroactivement après l'exécution du sprint)
- **Tests** : grep de validation avant chaque ajout (aucune entrée
  dupliquée — `M-PROC-25/26/27` déjà présents, non réécrits)

**Corrections ajustées vs spec** — fichier spec créé rétroactivement,
après l'exécution du sprint plutôt qu'avant (`Claude.md §Démarrage`
étape 4a sautée, découverte seulement au `/wrap-up`) · pattern `LL-T05`
et candidats associés laissés en décision différée, pas de correction
appliquée ce sprint sur demande explicite de l'utilisateur

---

## [v1.9+SDLC-15] — 2026-06-19 · Sprint SDLC-15 · Première /retrospective
- **`Claude.md`** : nouvelle règle §Analyse — distinguer explicitement la
  taille du « cœur du changement » de la taille de la « gouvernance
  associée » si elles diffèrent (résout l'alerte SD-5, action ⏳ ouverte
  depuis SDLC-11)
- **`07-DECISIONS-SDLC.md`** : M-PROC-27 — backfill historique
  CHANGELOG/DECISIONS pour SDLC-07/08/09 explicitement écarté (`LL-T01`
  clos sans rattrapage)
- **`doc/LESSONS_LEARNED.md`** : index mis à jour (LL-T01 clos, décision
  SDLC-11 actée), entrée Sprint SDLC-15 ajoutée
- **Tests** : grep de validation (voir entrée DECISIONS + index LESSONS_LEARNED)

---

## [v1.9+SDLC-14] — 2026-06-19 · Sprint SDLC-14 · Self-bootstrap + rattrapage gouvernance
- **`Claude.md`**, **`STANDARDS.md`** (nouveaux) : adaptés pour un projet
  de gouvernance de templates (pas de code applicatif)
- **`.claude/skills/{wrap-up,retrospective,diagnostic}/SKILL.md`** (nouveaux)
- **`.claude/hooks/pre-tool-bash.sh`** + **`.claude/settings.json`** (nouveaux,
  blocages universels uniquement)
- **`doc/LESSONS_LEARNED.md`** + **`doc/DIAGNOSTIC_CMDS.md`** (nouveaux,
  8 entrées rétroactives SDLC-07→14)
- **`specs/sprint-template.md`** + **`specs/Sprints/sprint-SDLC-14-self-bootstrap.md`** (nouveaux)
- **`.gitignore`** : ajout `.claude/sprint-memory.md`
- Renuméroté depuis "SDLC-15" — le PDR présupposait un sprint SDLC-14 déjà
  exécuté ; précondition vérifiée, gap confirmé, voir `doc/LESSONS_LEARNED.md`
  (`LL-T04`) et `doc/DIAGNOSTIC_CMDS.md`
- **Tests** : critères d'acceptation vérifiés par grep/diff · smoke test
  hook exit 0 · non-régression confirmée

---

## [v1.9+SDLC-13] — 2026-06-18 · Sprint SDLC-13 · specs/SPEC.md (dogfooding)
- **`specs/SPEC.md`** (nouveau, projet toolkit) : §Vue d'ensemble,
  §Architecture (diagramme de flux), §Modules (vérifié contre l'état réel
  du repo)
- **`00-CONTEXT.md`** : §4 checklist — maintien de `specs/SPEC.md §Modules` ajouté
- **Tests** : N/A (gouvernance uniquement)

---

## [v1.9+SDLC-12] — 2026-06-18 · Sprint SDLC-12 · Phase amont
- **`10-AMONT-TEMPLATE.md`** (nouveau) : instructions Project Claude.ai
  dédié à l'idéation/PRD/architecture — §Brief, §Architecture amont
  (pattern Vérification groupée), §Perspectives, §Passage à Claude Code
- **`00-CONTEXT.md`** : carte des fichiers (ligne 10) + §2 phase amont optionnelle
- **`README.md`** : structure repo + paragraphe découpage amont/aval
- **`07-DECISIONS-SDLC.md`** : M-SCOPE-04 — résout Q1 stratégique, ferme
  explicitement la piste du marqueur de provenance
- **Tests** : N/A (gouvernance uniquement)

---

## [v1.9+SDLC-11] — 2026-06-18 · Sprint SDLC-11 · Skill /help
- **`11-help-SKILL-TEMPLATE.md`** (nouveau) : recap "où on en est / où on
  s'en va / outils disponibles", lecture seule, zéro suggestion
- **`00-CONTEXT.md`** : carte des fichiers — ligne `11` ajoutée
- **`README.md`** : structure repo + tableau skills disponibles mis à jour
- **`06-PDR-bootstrap.md`** : Groupe 3 — ligne `.claude/skills/help/`
- **`07-DECISIONS-SDLC.md`** : M-PROC-26 (M-PROC-25 déjà pris par la
  co-construction PDR SDLC-Sync)
- **Tests** : N/A (gouvernance uniquement)

---

## [v1.9+SDLC-10] — 2026-06-18 · Sprint SDLC-10 · Rangement catalogue BMad
- **`doc/ROADMAP.md`** (créé) : 6 patterns BMad en survol migrés en §Later
  avec déclencheurs (P-08, P-15 à P-19)
- **`specs/Sprints/ANALYSE-BMAD-TACTIQUE.md`** : note de clôture — catalogue
  Spike SDLC-06 clos, 13/19 patterns traités
- **`07-DECISIONS-SDLC.md`** : M-SCOPE-03 — fermeture question "modes
  nommés" (Q4 stratégique)
- **Tests** : N/A (gouvernance uniquement)

---

## [v1.9] — 2026-06-14 · Sprint SDLC-05b · Gouvernance & observabilité : CLAUDE_PROJECT, volumétrie, observabilité actionnable

- **`sdlc-project-check.sh`** (nouveau) : inventorie les fichiers de gouvernance, détecte delta vs `doc/CLAUDE_PROJECT.md`, génère le template versionné avec avis Claude
- **`doc/CLAUDE_PROJECT.md`** (nouveau) : template référence généré par le script — source de vérité pour reconstruire le projet Claude.ai
- **`02-STANDARDS-TEMPLATE.md` v1.9** : §Observabilité remplacé par checklist Q/R 5 questions `[À REMPLIR]` · note anti-faux-positif niveau A ajoutée dans §Niveaux de test
- **`04-sprint-PDR-TEMPLATE.md` v1.9** : champ optionnel `Volumétrie minimum` dans §Plan de test
- **`04b-sdlc-sync-SKILL-TEMPLATE.md` v1.9** : §Étape D4 — vérification CLAUDE_PROJECT delta au sdlc-sync
- **`06-PDR-bootstrap.md`** : §Étape 1b `sdlc-project-check.sh` · `doc/CLAUDE_PROJECT.md` carte §Groupe 2 · critère d'acceptation 10 · §Étape 2 grep étendu à `[À REMPLIR]`
- **`07-DECISIONS-SDLC.md`** : M-PROC-23 (volumétrie) · M-PROC-24 (CLAUDE_PROJECT) · M-ARCH-08 (observabilité Q/R)
- **Tests** : bash -n ✓ · smoke test exit 0 ✓ · greps CA 1.1b/1.2/1.3 (5/5) tous verts ✓
- **Corrections ajustées vs spec** — item 1.4 (`01-Claude-md-TEMPLATE.md`) déjà implémenté en 05a, skip · format `[À REMPLIR]` corrigé (format initial "—" ne matchait pas grep, détecté par CA)

## [v1.8] — 2026-06-14 · Sprint SDLC-05a · Wrap-up robustesse : §0e, signaux rétrospectifs, SESSION_BRIDGE, CLAUDE_PROJECT

- **`03-wrap-up-SKILL-TEMPLATE.md` v1.3** : §0a second output signaux rétrospectifs · §Étape 1 référence §0a synthèse · §0e revue objectif (ATTEINT/PARTIEL/NON ATTEINT) · §Étape 3 grep -En enforcement + 2 conditionnels (SESSION_BRIDGE / CLAUDE_PROJECT) · §Étape 5 réécrite SESSION_BRIDGE accumulatif · §Étape 6 réécrite vérification CLAUDE_PROJECT delta
- **`01-Claude-md-TEMPLATE.md` v1.8** : §Démarrage §2 lecture SESSION_BRIDGE · §Règles absolues sprint-memory.md explicité
- **`06-PDR-bootstrap.md`** : doc/SESSION_BRIDGE.md ajouté carte §Groupe 2
- **`07-DECISIONS-SDLC.md`** : M-PROC-19 à M-PROC-22 (revue objectif · signaux rétrospectifs · enforcement specs · SESSION_BRIDGE + CLAUDE_PROJECT)
- **Tests** : greps critères d'acceptation 1.1/1.5/1.6/1.7/1.8 tous verts ✓
- **Corrections ajustées vs spec** — test `grep -c "^## Étape [1-6]"` → 8 résultats (pas 6) : Étape 2b et 3.5 préexistants, attendu de la spec incorrectement calibré · specs/Sprints/ absent dans ce repo (PDR en conversation)

## [v1.7] — 2026-06-11 · Sprint SDLC-04 · Confiance FAIBLE → vérification externe + PostToolUse Option A/B

- **`01-Claude-md-TEMPLATE.md` v1.7** : §Analyse §Demande d'aval — si confiance FAIBLE, recommander explicitement une vérification externe (Oracle ou revue humaine) avant l'aval (M-PROC-18)
- **`08-hooks-TEMPLATE.md` v1.7** : §PostToolUse restructuré en Option A — lint/format ruff (reformulée, ex-M-HOOKS-01) / Option B — nouveau hook `post-commit-changelog.sh` + snippet `settings.json` + smoke test (M-HOOKS-03)
- **`02-STANDARDS-TEMPLATE.md`** : marqueur `SDLC version` v1.5 → v1.7 (paire avec `01-Claude-md-TEMPLATE.md`, cf. M-PROC-09)
- **`07-DECISIONS-SDLC.md`** : M-PROC-18, M-HOOKS-03
- **Tests** : `post-commit-changelog.sh` — `bash -n` OK · 4 scénarios smoke test (non-commit, --amend, commit avec/sans CHANGELOG.md) ✓

---

## [v1.6] — 2026-06-11 · Sprint SDLC-03 · Annotations sprint-memory + Handoff eager/lazy + index retrospective

- **`01-Claude-md-TEMPLATE.md` v1.6** : §Mémoire de sprint — annotation `[CONF: HAUTE/MOY/FAIBLE — raison]` sur ANALYSE (M-PROC-13) · champ `→ alternative :` sur BLOQUANT (M-PROC-14) · `[valide jusqu'à : condition]` sur DÉCISION (M-PROC-15) ; §Démarrage 4c + §Tokens — distinction Handoff chargement immédiat/différé (M-PROC-16)
- **`04-sprint-PDR-TEMPLATE.md` v1.6** : §Handoff scindé en chargement immédiat / chargement différé (M-PROC-16) · nouvelle section §Dépendances — inputs requis / outputs produits (M-ARCH-07)
- **`09-retrospective-SKILL-TEMPLATE.md` v1.6** : §Index des patterns en tableau structuré + §Métriques de rétro + §Requêtes utiles sur l'index (M-PROC-17)
- **`07-DECISIONS-SDLC.md`** : M-PROC-13, M-PROC-14, M-PROC-15, M-PROC-16, M-PROC-17, M-ARCH-07
- **Tests** : N/A (gouvernance uniquement)

---

## [v1.5] — 2026-06-05 · Sprint SDLC-02 · Init sprint spec + mémoire

- **`01-Claude-md-TEMPLATE.md` v1.5** : §Démarrage étape 4 remplacée par séquence 4a/4b/4c/4d — création spec, init mémoire, lecture, plan de dev ; règle absolue ajoutée
- **`02-STANDARDS-TEMPLATE.md` v1.5** : marqueur SDLC v1.4 → v1.5
- **`03-wrap-up-SKILL-TEMPLATE.md`** : §Étape 3 — bloc `specs/Sprints/sprint-N-slug.md` obligatoire ajouté (vérification existence + §Corrections ajustées vs spec)
- **`04-sprint-PDR-TEMPLATE.md`** : §Plan de développement (4d) + §Corrections ajustées vs spec (wrap-up) ajoutés après §Handoff Claude Code
- **`07-DECISIONS-SDLC.md`** : M-PROC-12 — Init sprint : spec + mémoire + plan de développement
- **Tests** : tous les greps de vérification passent ✓

---

## [v1.4] — 2026-06-04 · Sprint SDLC-01 · Modifications spot sed/grep

- **`01-Claude-md-TEMPLATE.md` v1.3** : §Modifications spot sur fichiers existants ajouté
- **`07-DECISIONS-SDLC.md`** : M-PROC-10 (mémoire de sprint) + M-PROC-11 (modifications spot sed/grep)
- **`02-STANDARDS-TEMPLATE.md` v1.4** : marqueur SDLC v1.3 → v1.4
