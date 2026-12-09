Statut : clos — 2026-12-09
# Sprint SDLC-36 — Le bootstrap déploie `/help` ; skills attendus lus dans les templates
<!-- PDR rédigé a posteriori le 09/12/2026 (session Claude.ai liée au projet SDLC, clone de travail @ cc59f91), après le correctif : l'ordre 4a → 4d de CLAUDE.md §Démarrage n'a pas été suivi — signalé ici, à reprendre au wrap-up (§Corrections ajustées vs spec) -->

**Type :** Fix
**Taille :** cœur XS (1 déploiement, 1 contrôle de test, 2 lignes d'inventaire) · total S une fois la gouvernance comptée (`07`, CHANGELOG, bump, site, ROADMAP, LESSONS — `M-PROC-28`)
**Modèle exécutant :** claude-opus-5-5 — correctif et spec ; revue du diff en worktree jetable le 09/12/2026 (verdict CONCERNS, réserves reprises ci-dessous)
**Surface :** `sdlc-init.sh`, `tests/sdlc-init-test.sh`, `sdlc-delta.sh`, `04b-sdlc-sync-SKILL-TEMPLATE.md`, `07-DECISIONS-SDLC.md`, gouvernance
**Risque :** Faible — ajout d'un skill copié tel quel ; `01` (budget C11) non touché ; aucun template restructuré

---

## Contexte

Question de l'utilisateur le 09/12/2026 : `/reprise` est-il dans le modèle, alors qu'il manque dans les nouveaux projets ? Diagnostic : `/reprise` est bien déployé depuis SDLC-33 (bootstrap jetable depuis `cc59f91` : skill présent, `.claude/reprise.md` au `.gitignore`). Le même bootstrap montre en revanche que `/help` n'est jamais déployé : `06:73` demande de copier `11-help-SKILL-TEMPLATE.md`, `sdlc-init.sh` ne le cite pas, ni `04b` ni `sdlc-delta.sh` ne l'inventorient. Depuis SDLC-34, `/help` (`11` v2.1) est le point d'entrée qui renvoie vers `/reprise`. `tests/sdlc-init-test.sh` ne le voyait pas : sa liste de skills était recopiée du script. Récidive de `LL-T15`.

## Objectif

Un projet bootstrappé reçoit un skill par template `NN-*-SKILL-TEMPLATE.md`, `/help` compris, et le test lit cette liste dans les templates ; un projet existant récupère `/help` par `/sdlc-sync`.

## Comportement actuel → cible

| # | Actuel (constaté le 09/12, `cc59f91`) | Cible |
|---|---|---|
| a | Bootstrap jetable : skills `diagnostic`, `reprise`, `retrospective`, `sdlc-sync`, `wrap-up` — pas `help` | `.claude/skills/help/SKILL.md` déployé, copie de `11` |
| b | `tests/sdlc-init-test.sh:168` : liste de skills en dur, identique à celle du script | Liste attendue lue dans l'en-tête `Destination :` de chaque `NN-*-SKILL-TEMPLATE.md` ; cas rouge permanent (template `14-demo` non déployé → signalé) |
| c | `sdlc-delta.sh` et `04b` (v2.3) n'inventorient pas `/help` | `.claude/skills/help/SKILL.md` inventorié ; `04b` v2.4 ; cas de test `sdlc-delta.sh` sans `/help` → `❌` |
| d | Aucune décision ne trace l'écart | `M-ARCH-11` dans `07`, ligne du tableau, « → Mise à jour » sous `M-PROC-26` et `M-ARCH-10` |

## Portée

**Inclus :** a à d, gouvernance associée (bump `v2.0+SDLC-36`).
**Exclu :** filtre de synchronisation du projet Claude.ai (n'inclut ni `12` ni `13`, alors que `docs/CLAUDE_PROJECT.md` déclare `13` synchronisé) — réglage humain hors dépôt · script de rattrapage `/help` + `/reprise` pour un projet existant (`sdlc-recuperer-help-reprise.sh`, livré hors dépôt le 09/12) — à verser au dépôt ou à la ROADMAP au wrap-up si retenu · P-15 (§Next).

## Contraintes techniques / produit

- Template modifié → version incrémentée (C2) : `04b` v2.3 → v2.4. `04b` n'a pas de skill vivant ici (C4 « non applicable », `M-PROC-40`).
- Nouveau cas de test vu **rouge** avant le correctif.
- Le squelette `diagnostic` n'a pas de template : vérifié à part dans la boucle de frontmatter (voulu, `M-ARCH-11`).

**Interdit :** toucher `01` (budget C11) · modifier les specs closes · ajouter `help` à une liste en dur.

## Critères d'acceptation

- [x] (a) `grep -c "11-help-SKILL-TEMPLATE.md" sdlc-init.sh` → 1 · bootstrap jetable : `test -f .claude/skills/help/SKILL.md`
- [x] (b) `tests/sdlc-init-test.sh` : cas « un skill livré pour chaque template » et cas rouge `14-demo` ; correctif de `sdlc-init.sh` retiré → cas en échec avec « absents : .claude/skills/help/SKILL.md »
- [x] (c) `grep -n "skills/help" sdlc-delta.sh 04b-sdlc-sync-SKILL-TEMPLATE.md` non vide dans les deux · cas `sdlc-delta.sh` sans `/help` → `❌`, avec → `✅` · ancien `sdlc-delta.sh` sur un projet sans `/help` : aucune ligne `skills/help`
- [x] (d) `grep -c "^## M-ARCH-11" 07-DECISIONS-SDLC.md` → 1 · C7 vert
- [x] Tests niveau A : `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 32/32 · `bash tests/sdlc-init-test.sh` 78/78 · `bash -n sdlc-init.sh sdlc-delta.sh tests/sdlc-init-test.sh`
- [x] CHANGELOG `v2.0+SDLC-36`, C1 vert

## Pas de placeholders

`grep -En "TBD|à implémenter plus tard|gestion d'erreur appropriée|cas limites appropriés|similaire à la tâche" specs/Sprints/sprint-SDLC-36-deploiement-help.md` → seule la ligne de ce paragraphe correspond.

## Risques

- Un template de skill volontairement non déployé ferait échouer le test : aucun aujourd'hui (5 templates, 5 destinations) ; déclencheur de réouverture de `M-ARCH-11`.
- La sortie de `sdlc-delta.sh` gagne une ligne : aucun skill ne la lit par motif (`grep -n "sdlc-delta" 04b-sdlc-sync-SKILL-TEMPLATE.md` → aucune correspondance) ; elle est collée dans Claude.ai pour co-construire le PDR SDLC-Sync.

---
<!-- FIN PRD — La section Handoff est complétée par Claude Code en début de session -->

## Handoff Claude Code

**Fichiers — chargement immédiat :** ce PDR · `sdlc-init.sh:344-360` · `tests/sdlc-init-test.sh` (`skill_dests`, `missing_skills`, section Skills)
**Fichiers — chargement différé (grep d'abord) :** `sdlc-delta.sh` · `04b` §Étape A · `07` (`M-ARCH-10`, `M-ARCH-11`, `M-PROC-26`) · `06:73`

**Init mémoire sprint :**
```bash
echo "# Sprint SDLC-36 — deploiement-help · $(date +%Y-%m-%d)" > .claude/sprint-memory.md
echo "# Spec : specs/Sprints/sprint-SDLC-36-deploiement-help.md" >> .claude/sprint-memory.md
```

---

## Plan de développement
*(étape 4d, écrite a posteriori — 09/12/2026, dépôt @ `cc59f91`)*

**Dépendances vérifiées :** baseline 12/12 · 32/32 · 72/72 (`sdlc-delta.sh` lit le toolkit dans `~/Downloads/Sandbox/SDLC`, `M-PROC-25` : chemin reproduit par lien symbolique dans le clone de travail) · les 5 templates `NN-*-SKILL-TEMPLATE.md` déclarent une ligne `Destination :` · `11` sans `$<chiffre>`.

**Plan d'exécution** (branche `sdlc-36`, un commit) :
1. (b) contrôle « un skill par template » et cas rouge `14-demo` dans `tests/sdlc-init-test.sh` → vus rouges (`help` absent, 73/76)
2. (a) `sdlc-init.sh` : `deploy_copy` de `11`, dossier, ligne du CHANGELOG du bootstrap → verts
3. (c) `sdlc-delta.sh` (inventaire + liste des templates), `04b` v2.4, cas de test `sdlc-delta.sh` → 78/78
4. (d) `M-ARCH-11` dans `07`
5. tests complets → `/wrap-up` (bump `v2.0+SDLC-36`)

**Plan de test :**
- A — `bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh && bash tests/sdlc-init-test.sh && bash -n sdlc-init.sh sdlc-delta.sh tests/sdlc-init-test.sh` + chaque grep des critères
- B — bootstrap jetable : 6 skills livrés · `sdlc-delta.sh` ancien et nouveau sur un projet sans `/help`
- C — N/A

---

## Corrections ajustées vs spec
*(complété au wrap-up — §Étape 3)*

*(09/12/2026 — revue du diff en worktree jetable, avant wrap-up)*

1. **Ordre 4a → 4d non suivi** — correctif écrit avant la spec, la mémoire de sprint et la branche ; spec et branche `sdlc-36` créées après la revue.
2. **Diff collé tronqué** — la dernière ligne du patch est une ligne de contexte réduite à une espace ; un copier-coller qui la supprime donne `corrupt patch at line 234` (reproduit). Le fichier livré était intact ; livraison suivante par bundle git.
3. **Correctif retiré, test gardé** (revue) : 74/78, dont « absents : .claude/skills/help/SKILL.md » — le rouge annoncé est confirmé.
4. **Réapplication locale** — commit `3677756` réappliqué sur `sdlc-36` par `git apply --recount` + même message, auteur et date d'auteur → `36c124c` (même stat : 6 fichiers, +203/−5).
5. **Script de rattrapage `sdlc-recuperer-help-reprise.sh`** — écarté au wrap-up : `/sdlc-sync` (`04b` v2.4) couvre `/help`, et `/reprise` est déjà inventorié.
