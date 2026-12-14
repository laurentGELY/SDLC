# wrap-up — Étape 0 : bilan de session
<!-- Template SDLC v2.6 · Destination : .claude/skills/wrap-up/etapes/0-bilan.md dans le repo cible -->

Fait partie du skill `/wrap-up` (`SKILL.md`). Étape suivante : `0f-revue-adversariale.md` si la spec est de taille M ou L ; sinon confirmer "✅ Adversarial Review — Taille XS/S, non applicable", puis `1-retrospective.md`.

---

## Étape 0 — Bilan de session

### 0a. Lire la mémoire sprint
```bash
cat .claude/sprint-memory.md 2>/dev/null || echo "— aucun fichier mémoire"
```
Si le fichier existe → source de vérité prioritaire `[✓ mémoire]` pour reconstruire le bilan.
Les entrées `EN ATTENTE [humain]` (QUESTION et BLOQUANT) deviennent des action items prioritaires.

**Second output — Synthèse signaux rétrospectifs** (si sprint-memory non vide) :
Extraire et résumer en 3 bullets maximum les entrées pertinentes :
- `PIVOT` — tout changement de plan survenu dans le sprint
- `BLOQUANT EN ATTENTE [humain]` — tout bloquant non résolu en fin de sprint
- `HOOK_CANDIDATE` / `[CONF: FAIBLE]` — action risquée non bloquée ou analyse à faible confiance
Afficher ce bloc avant les questions de §Étape 1 comme contexte — pas comme réponses suggérées.
Si aucun signal pertinent → confirmer "✅ Aucun signal rétrospectif notable".

### 0b. Identifier la référence de session
<!-- [→ ADAPTER] Document de référence du projet -->
Chercher dans la conversation le document de référence initial (PRD uploadé,
objectifs énoncés, liste de tâches du sprint). Si absent, utiliser `docs/ROADMAP.md §Now`.

### 0c. Ancrer sur git
Exécuter directement (pas de copier-coller demandé à l'utilisateur) :
```bash
git diff --stat HEAD
git status
```
Si la commande réussit → source de vérité primaire `[✓ git]`.
Si elle échoue (repo non-git, environnement restreint) → fallback : demander
à l'utilisateur de coller le résultat manuellement ; si toujours absent →
inférer depuis la conversation `[~ chat]` avec avertissement explicite.
Ne jamais bloquer le wrap-up sur cette étape.

**Garde-fou traçabilité (`M-PROC-44`, `LL-T08`) :** comparer l'ampleur du
diff au contenu de `.claude/sprint-memory.md` :
```bash
wc -l .claude/sprint-memory.md 2>/dev/null  # 2 = en-tête seul, aucune entrée
git diff --stat HEAD | tail -1
```
Si `sprint-memory.md` ne contient que son en-tête (2 lignes) **et** que le
diff touche ≥ 3 fichiers ou ≥ 50 lignes → signaler explicitement dans
`DETTE / EFFETS DE BORD` du bilan §0d : `⚠️ sprint-memory.md réduit à son
en-tête malgré un diff de N fichiers/M lignes — décisions probablement non
tracées en session (LL-T08)`. Non bloquant — un rappel, pas un HALT.

### 0d. Produire le bilan structuré

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📋 BILAN SESSION — [date]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Référence : [doc ou objectifs du sprint]

FAIT
✅ [item] [✓ git / ~ chat]

PARTIEL
🔶 [item] — ce qui manque

NON FAIT / REPORTÉ
❌ [item] — raison si connue
📌 [item] — à planifier prochain sprint

BLOQUANTS
🔴 [décision attendue] — de qui

HORS SCOPE (fait mais non prévu)
➕ [item] — impact éventuel

DETTE / EFFETS DE BORD
⚠️  [modification non prévue avec impact potentiel] → maison : [garde <test|hook> | reprise.md <action datée> | ROADMAP <ligne> · observé par : <qui>]

Objectifs réalisés : X / Y
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Maison des dettes** (`M-PROC-56`) — chaque ligne `⚠️` cite sa maison, par ordre de préférence :
(1) garde automatique (test, hook) qui échoue quand le risque se matérialise ; (2) action de
`.claude/reprise.md` avec déclencheur daté et vérifiable (R4 de `/reprise`) ; (3) ligne ROADMAP avec
déclencheur observable **et** observateur nommé (`observé par :`). Une dette sans maison, ou observée
par « personne », bloque la clôture comme une entrée LESSONS manquante. Une surveillance s'écrit dans
sa seule maison, ailleurs un renvoi ; avant de la clore ou de la reconduire : `grep -rn "<libellé>" .`
de toutes ses mentions. Un déclencheur qui cite une ligne de log la relève d'abord dans le code
(`fichier:ligne`).

### 0e. Revue objectif sprint

À partir de la spec sprint (§Objectif ou §Critères d'acceptation) et du git diff (`[✓ git]` ou `[~ chat]`) :

```
OBJECTIF PDR    : [objectif énoncé dans la spec sprint]
RÉSULTAT CONSTATÉ : [état livré — croisé avec le bilan §0d et le diff git]
VERDICT         : ATTEINT / PARTIEL / NON ATTEINT
Justification   : [citer ≥ 1 critère d'acceptation de la spec + son état observé dans le diff git]
```

Règle : un "fait à 90%" sans critère d'acceptation coché n'est pas ATTEINT.
Le verdict est ancré sur la spec et le diff git — pas sur une impression de session.

**Reste pour clore (`.claude/reprise.md`, M-PROC-55) :** si le bloc du sprint dans la reprise a encore
une case `[ ]` dans « Reste pour clore » autre que `wrap-up` (statut *clôturable* de `/reprise`) → refuser la clôture, citer les cases ouvertes, et ne
continuer que sur confirmation explicite de l'humain.
