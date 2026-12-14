---
name: wrap-up
description: Clôture de sprint. Utiliser quand l'utilisateur dit « clôture », « wrap-up », « fin de sprint », ou quand les tests A et B du sprint sont verts.
---
# wrap-up — SKILL
<!-- Template SDLC v2.6 · Destination : .claude/skills/wrap-up/SKILL.md dans le repo cible -->
<!-- Adapter uniquement les sections marquées [→ ADAPTER], dans les étapes 0-bilan (0b), 3-documentation et 4-cloture -->

Procédure de clôture de sprint. Exécuter dans l'ordre strict.
Ne pas sauter d'étape, même pour un sprint Doc ou Spike.

**Principe d'exécution** : Claude fait le travail et rapporte ce qu'il a fait.
Ne pas poser de questions quand l'information est accessible dans la conversation
ou les fichiers. La seule vraie question utilisateur est la rétrospective (Étape 1).
Toutes les autres étapes sont auto-exécutées avec rapport de résultat.

---

## Déroulé — un fichier par étape

À l'entrée d'une étape, lire son fichier en entier, l'exécuter, puis passer au suivant. Les fichiers sont
dans `.claude/skills/wrap-up/etapes/`. Ne pas exécuter une étape de mémoire : après une compaction, relire
ce `SKILL.md` et le fichier de l'étape en cours (Claude Code ne garde que le début d'un skill).

| Étapes | Fichier à lire | Terminé quand |
|--------|----------------|---------------|
| 0a à 0e | `etapes/0-bilan.md` | Bilan affiché, chaque dette avec sa maison, verdict sur l'objectif du sprint |
| 0f | `etapes/0f-revue-adversariale.md` | Taille lue dans l'en-tête de la spec du sprint. M/L : constats triés. XS/S : ne pas lire le fichier, confirmer "✅ Adversarial Review — Taille XS/S, non applicable" |
| 1, 2, 2b | `etapes/1-retrospective.md` | Réponse humaine reçue aux trois questions, entrée LESSONS écrite |
| 3, 3.5 | `etapes/3-documentation.md` | Documents à jour, vérifications relancées et lues |
| 4, 5, 6 | `etapes/4-cloture.md` | Commit fait, mémoire de sprint supprimée, `docs/SESSION_BRIDGE.md` à jour, synchronisation rappelée |

## Règles bloquantes

Rappel des arrêts définis dans les étapes et dans `CLAUDE.md` §Test ; ils valent même si le détail de l'étape n'est plus en contexte :
- **0d** — une dette sans maison, ou une entrée LESSONS manquante, bloque la clôture.
- **0e** — case ouverte dans « Reste pour clore » (autre que `wrap-up`) → refuser la clôture, sauf confirmation explicite de l'humain.
- **0f** — ≥ 1 constat `🔴 décision_requise` → pas de commit avant résolution ou aval explicite.
- **1** — attendre la réponse humaine aux trois questions avant de continuer.
- **3** — placeholder résiduel dans la spec du sprint → corriger avant le commit.
- **3.5** — aucun test déclaré vert sans sa sortie lue dans cette session ; zéro fichier hors portée dans le diff.
- **4** — `.claude/sprint-memory.md` supprimé *après* le commit, jamais avant. L'entrée de `docs/SESSION_BRIDGE.md` (étape 5) part dans ce même commit : la rédiger avant de commiter, en désignant le commit par son titre et son parent (son hash n'existe pas encore).
- **4** — sprint mené dans un worktree : fichiers ignorés par git (`!!`) mis à l'abri avant `git worktree remove`, qui les détruit.

---

## Référence rapide — Déclencheurs étape 3

```
Nouvelle feature ou fix         → CHANGELOG + SPEC si comportement change
Tuning seuils/prompts           → CHANGELOG + DECISIONS (mesure avant/après)
Module partagé ±                → STANDARDS §Modules (même commit)
Spike                           → DECISIONS uniquement (pas de code)
Sprint Doc                      → CHANGELOG uniquement (zéro code)
Incident / rollback             → LESSONS_LEARNED §Action proposée prioritaire
[HOOK_CANDIDATE] en Étape 1     → LESSONS_LEARNED champ Hook candidat → décision différée à /retrospective
[SDLC_CANDIDATE] en Étape 1     → docs/REMONTEE_SDLC.md (entrée + « Remontées en attente ») · LESSONS : renvoi
Sprint Fix hook                 → modele/templates/08-hooks-TEMPLATE.md §1 à synchroniser (schéma, extractions, smoke test)
```
