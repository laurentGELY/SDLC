Statut : clos — 2026-12-13
# Sprint SDLC-43 — `/wrap-up` découpé en fichiers d'étapes
<!-- Spec écrite par Claude Code depuis P-15 (ROADMAP §Next) et l'analyse validée par l'utilisateur le 13/12/2026 -->

**Type :** Refactor
**Taille :** M (cœur M : skill, déploiement, contrôles ; suivi compris)
**Modèle exécutant :** claude-opus-5-5
**Surface :** gabarit `03` et skill installé, `sdlc-init.sh`, `sdlc-delta.sh`, `sdlc-validate.sh`, les deux suites de tests, `/sdlc-sync`, mesure M2 de `/retrospective`, gouvernance
**Risque :** Moyen — le skill de clôture change de forme ; une étape non lue serait une étape sautée

---

## Contexte

`modele/templates/03-wrap-up-SKILL-TEMPLATE.md` fait 511 lignes (21 949 caractères), le skill installé 513. La documentation de Claude Code (https://code.claude.com/docs/en/skills, lue le 13/12/2026) donne deux limites :

- « Keep `SKILL.md` under 500 lines. Move detailed reference material to separate files. »
- après une compaction, « keeping the first 5,000 tokens of each [skill] ».

Entre 2,5 et 3,5 caractères par token (estimation), `/wrap-up` fait 6 300 à 8 900 tokens : la fin (étapes 3, 4 ou 5 et suivantes) disparaît après une compaction. `/retrospective` fait 3 500 à 4 900 tokens : rien n'est coupé. Aucun cas réel de coupure n'a été relevé dans les transcripts du projet : risque documenté, pas incident.

## Objectif

Aucune consigne de `/wrap-up` ne dépend d'un texte placé au-delà des 5 000 premiers tokens du skill : `SKILL.md` reste court et renvoie à des fichiers d'étapes, lus à l'entrée de chaque étape et relisibles après une compaction.

## Portée

**Inclus :**
1. Gabarit `03` et skill installé : `SKILL.md` ≤ 120 lignes (principes, table des étapes, règles bloquantes, référence rapide) + `etapes/` : `0-bilan.md` (0a à 0e), `0f-revue-adversariale.md` (tailles M et L), `1-retrospective.md` (1, 2, 2b), `3-documentation.md` (3, 3.5), `4-cloture.md` (4, 5, 6). Source : `modele/templates/03-wrap-up-etapes/`.
2. `sdlc-init.sh` déploie les étapes ; `sdlc-delta.sh` et `/sdlc-sync` les inventorient.
3. `sdlc-validate.sh` (énumération, C4) et les deux suites de tests voient les fichiers d'étapes.
4. Mesure M2 de `/retrospective` : somme des fichiers du skill.
5. Décision dans `07`, `00`, `06`, SPEC, site, CHANGELOG, version `v2.0+SDLC-43`.

**Exclu :** découpage de `/retrospective` (sous la limite ; à rouvrir au-delà de 400 lignes) · `/reprise` (proche de la limite, à surveiller) · SDLC-40 · changement du texte des consignes ou des numéros d'étapes.

## Contraintes techniques / produit

- `modele/templates/01-Claude-md-TEMPLATE.md` non touché (budget C11 à marge nulle).
- Le gabarit `03` garde son nom et son numéro (`M-ARCH-02`, `M-ARCH-12`).
- Nouveaux cas de test vus rouges.

## Critères d'acceptation

- [x] Aucune consigne perdue : toute ligne non vide de l'ancien gabarit et de l'ancien skill installé se retrouve dans le nouveau (comparaison par script, écarts listés un par un)
- [x] `wc -l` de chaque `SKILL.md` (gabarit `03` et installé) ≤ 120
- [x] Bootstrap jetable : les 5 fichiers d'étapes sont dans `.claude/skills/wrap-up/etapes/`
- [x] Vus rouges : étape absente du skill installé, titre divergent dans une étape, étape citée par `SKILL.md` mais absente, étape non déployée au bootstrap
- [x] `git diff --stat e20f218 -- modele/templates/01-Claude-md-TEMPLATE.md` vide
- [x] `bash sdlc-validate.sh`, `bash tests/sdlc-validate-test.sh`, `bash tests/sdlc-init-test.sh` verts
- [x] Le wrap-up de ce sprint est exécuté avec le nouveau skill

## Risques

- **Étape non lue, donc sautée** : règles bloquantes conservées dans `SKILL.md`, table des étapes avec la sortie attendue de chacune.
- **Projet existant avec un `/wrap-up` adapté** : l'ancien fichier unique continue de fonctionner ; `/sdlc-sync` replace les réglages locaux dans le fichier d'étape correspondant.

## Plan de développement

1. Découper par script le gabarit et le skill installé, puis prouver par comparaison qu'aucune ligne ne manque.
2. Contrôles et tests : cas rouges d'abord, puis `sdlc-validate.sh`, `sdlc-init.sh`, `sdlc-delta.sh`.
3. `/sdlc-sync`, M2 de `/retrospective` (modèle et installé).
4. Gouvernance et site.
5. Tests complets, puis `/wrap-up` avec le nouveau skill.

**Plan de test :**
- A — `bash tests/sdlc-validate-test.sh && bash tests/sdlc-init-test.sh`, comparaison ancien/nouveau
- B — `bash sdlc-validate.sh` ; gabarit `01` intact ; bootstrap avant/après : seuls les fichiers attendus changent
- C — wrap-up réel de ce sprint

## Corrections ajustées vs spec

- Décision numérotée `M-ARCH-14` : `M-ARCH-13` est réservé à SDLC-38.
- Un renvoi modifié malgré « texte inchangé » : la ligne « Template de skill modifié » cite aussi `etapes/`. Les règles bloquantes de `SKILL.md` précisent l'ordre réel (entrée SESSION_BRIDGE rédigée avant le commit) et rappellent deux arrêts de plus (LESSONS manquante, worktree).
- Marqueur `[→ ADAPTER]` ajouté à l'étape 0b du gabarit : `06` demandait de l'adapter, rien ne le signalait dans le fichier.
- Hors plan : `LC_ALL=C` pour `comm`/`sort` dans `sdlc-validate.sh`, trois `grep -q` remplacés dans `tests/sdlc-init-test.sh`.
- Revue adversariale : 12 constats, 9 retenus, 1 en ROADMAP §Next (faux « ✅ spec propre » si la spec manque, défaut antérieur), 2 écartés.
- Wrap-up du sprint exécuté avec le nouveau skill : chaque fichier d'étape lu à son tour, de 0 à 4. Le cas « compaction en pleine clôture » n'a pas été essayé.
