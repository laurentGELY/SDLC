Statut : clos — 2026-12-13
# Sprint SDLC-42 — `sdlc-delta.sh` lit le toolkit dont il fait partie
<!-- Spec écrite par Claude Code depuis la ligne « Fix » de ROADMAP §Next (observée le 13/12/2026) et l'analyse validée par l'utilisateur le même jour -->

**Type :** Fix
**Taille :** cœur XS (1 ligne de code, 3 cas de test) · total S avec le suivi (`M-PROC-28`)
**Modèle exécutant :** claude-opus-5-5
**Surface :** `sdlc-delta.sh`, `tests/sdlc-init-test.sh`, `07-DECISIONS-SDLC.md`, suivi
**Risque :** Faible — sortie inchangée depuis le chemin habituel
**Version :** hors bump (`v2.0+SDLC-41` conservée, pas d'entrée CHANGELOG) — validé par l'utilisateur : rien de ce que reçoit un projet ne change, un bump les afficherait tous en retard

---

## Contexte

`sdlc-delta.sh:11` fixe `SDLC_SRC="$HOME/Downloads/Sandbox/SDLC"`, alors que `sdlc-init.sh:13` et `sdlc-validate.sh:19` lisent leur propre répertoire. Reproduit sur un clone de `50bbd77` :

- sans toolkit au chemin habituel : `Toolkit  : INCONNU`, `tests/sdlc-init-test.sh` à 79/80 ;
- avec un toolkit au chemin habituel : le clone lit celui-là au lieu du sien, sans avertir, et les tests restent à 80/80.

## Objectif

`sdlc-delta.sh` compare le projet cible au toolkit dont il fait partie, où qu'il soit installé.

## Portée

**Inclus :** `sdlc-delta.sh` (l. 11 et en-tête) · 3 cas « toolkit déplacé » · note sous `M-ENV-01` · suivi.
**Exclu :** `modele/` · commande de `00-CONTEXT.md:76` (juste sur cette machine) · lancement par un lien symbolique placé ailleurs : même limite que `sdlc-init.sh`, aucun lien de ce type relevé.

## Critères d'acceptation

- [x] Nouveaux cas vus rouges avec l'ancien script, verts avec le nouveau
- [x] `bash tests/sdlc-init-test.sh` → 83/83, y compris avec un `HOME` sans toolkit
- [x] Sortie depuis le chemin habituel identique avant/après (`diff` vide)
- [x] `grep -c 'HOME/Downloads' sdlc-delta.sh` → 0
- [x] `bash sdlc-validate.sh` 12/12 · `bash tests/sdlc-validate-test.sh` 39/39 · `git diff --stat -- modele` vide

## Plan de développement

1. Ajouter les 3 cas, les voir rouges. 2. Corriger le script. 3. Relancer les tests et comparer la sortie. 4. Note sous `M-ENV-01`, suivi.

**Plan de test :** A — `bash tests/sdlc-init-test.sh` · B — `bash sdlc-validate.sh && bash tests/sdlc-validate-test.sh`, `git diff --stat -- modele` · C — N/A.

## Corrections ajustées vs spec

Aucune.
