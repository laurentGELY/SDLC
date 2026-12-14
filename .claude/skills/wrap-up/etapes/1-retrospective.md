# wrap-up — Étapes 1, 2 et 2b : rétrospective et leçons
<!-- Adapté depuis modele/templates/03-wrap-up-etapes/1-retrospective.md (SDLC v2.6) · Sprint SDLC-43 -->

Fait partie du skill `/wrap-up` (`SKILL.md`). Étape suivante : `3-documentation.md`.

---

## Étape 1 — Question rétrospective

*Contexte : utiliser la synthèse des signaux produite en §0a (PIVOT · BLOQUANT · HOOK_CANDIDATE / CONF FAIBLE) pour formuler l'avis éclairé ci-dessous.*

Lire l'index `docs/LESSONS_LEARNED.md` §Index des patterns.
Formuler un avis éclairé : ce sprint confirme-t-il un pattern connu ?

Poser les trois questions en un seul bloc — attendre la réponse humaine avant de continuer :

**"Qu'est-ce qui s'est bien ou mal passé dans ce sprint ?"**

**"Y a-t-il eu une action risquée, une hésitation sur une commande, ou une règle
appliquée manuellement que Claude Code aurait dû bloquer automatiquement ?"**
*(Si oui → sera capturé comme `[HOOK_CANDIDATE]` à l'étape 2)*

**"Y a-t-il quelque chose dans ce sprint qui devrait changer le modèle SDLC lui-même —
un template, une procédure, un invariant ?"**
*(Si oui → ici (modèle) : ligne ROADMAP §Later à l'étape 2 ; dans un projet cible : file `docs/REMONTEE_SDLC.md` — `M-PROC-61`)*

---

## Étape 2 — Entrée Lessons Learned

Ajouter une entrée dans `docs/LESSONS_LEARNED.md` §Entrées par sprint.

Format obligatoire (5 lignes max) :
```
### Sprint N — JJ/MM/AAAA — [Titre]
**Code :** [observations techniques — ou "N/A"]
**Processus :** [observations de processus — ou "RAS"]
**Lien pattern :** [confirme LL-TXX / infirme LL-TXX / nouveau LL-TXX / aucun]
**Action proposée :** [action + destination (ex: CLAUDE.md §X)] → décision : [en attente]
**Hook candidat :** [HOOK_CANDIDATE] [description action risquée] → ligne bash : `[commande grep/pattern]` — décision : [en attente]
**SDLC candidat :** → docs/REMONTEE_SDLC.md [SDLC_CANDIDATE] JJ/MM-N — [titre]
```

Le champ `**Hook candidat :**` est optionnel — n'inclure que si l'Étape 1 a produit une réponse positive sur la 2e question.
Le champ `**SDLC candidat :**` est optionnel — n'inclure que si l'Étape 1 a produit une réponse positive sur la 3e question.
Il ne garde qu'un renvoi (`→ docs/REMONTEE_SDLC.md [SDLC_CANDIDATE] JJ/MM-N`) : le contenu va dans la file.

**File de remontées `docs/REMONTEE_SDLC.md`** (`M-PROC-61` · variante locale `doc/`) — chaque nouveau
candidat y ajoute une entrée `[SDLC_CANDIDATE] JJ/MM-N — titre`, puis 2 à 4 lignes : constat (avec
preuve : commit, fichier, incident) · fichier cible du modèle · nature (règle, contrôle, procédure) ·
proposition ; et une ligne au tableau « Remontées en attente » (statut : à reporter). La file a
3 sections : entrées · « Remontées en attente » (à reporter · report à confirmer · non tranché
localement) · « Décisions demandées au projet SDLC ». *Ce dépôt est le modèle : il n'a pas de file
locale, il reçoit celles des projets ; un candidat d'ici va directement en ROADMAP §Later.*
Omettre les lignes entières si RAS.

---

## Étape 2b — Corrections ajustées vs spec

Si ≥ 1 correction ajustée par rapport à la spec initiale :
Ajouter un bloc dans l'entrée CHANGELOG du sprint :

```
**Corrections ajustées vs spec** — [description de la divergence et raison]
  - Fichiers à relire dans Claude.ai : [si applicable]
```
