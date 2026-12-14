Statut : clos — 2026-12-13
# Sprint SDLC-44 — `/wrap-up` étape 3 : plus de « ✅ spec propre » sur une spec absente
<!-- Spec écrite par Claude Code depuis la ligne « Fix » de ROADMAP §Next (revue adversariale SDLC-43) et l'analyse validée par l'utilisateur le 13/12/2026 -->

**Type :** Fix
**Taille :** cœur XS (une commande, deux copies) · total S avec le suivi (`M-PROC-28`)
**Modèle exécutant :** claude-opus-5-5
**Surface :** étape `3-documentation.md` (gabarit et skill installé), `tests/sdlc-init-test.sh`, suivi
**Risque :** Faible — mots recherchés inchangés

---

## Contexte

La commande `grep … && echo "⚠️ …" || echo "✅ spec propre"` affiche « ✅ spec propre » quand le fichier n'existe pas : `grep` sort en 2 et la branche `||` s'exécute. Reproduit le 13/12/2026 sur un chemin inexistant. Une règle bloquante passe alors sans qu'aucune spec ait été lue.

## Objectif

« ✅ spec propre » ne s'affiche que si une spec non vide a été lue et ne contient aucun marqueur.

## Portée

**Inclus :** la commande dans les deux copies, 4 cas de test sur la commande livrée à un projet neuf, suivi, version `v2.0+SDLC-44`.
**Exclu :** marqueurs cités entre backticks, encore signalés (ROADMAP).

## Critères d'acceptation

- [x] Commande extraite du skill livré : spec propre → ✅ ; marqueur restant, spec absente, spec vide → ⚠️ sans ✅
- [x] Cas « absente » vu rouge avec l'ancienne commande
- [x] Même bloc de commande dans le gabarit et le skill installé
- [x] `bash sdlc-validate.sh`, `bash tests/sdlc-validate-test.sh`, `bash tests/sdlc-init-test.sh` verts

## Plan de développement

1. Ajouter les 4 cas, voir le rouge. 2. Remplacer la commande dans les deux copies. 3. Suivi et version. 4. `/wrap-up`.

**Plan de test :** A — `bash tests/sdlc-init-test.sh` · B — `bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh` · C — étape 3 du wrap-up de ce sprint.

## Corrections ajustées vs spec

- L'ancienne commande validait aussi une spec vide, pas seulement absente : deux cas vus rouges au lieu d'un.
- 5 cas ajoutés au lieu de 4 : le premier vérifie que la commande est bien extraite du skill livré.
