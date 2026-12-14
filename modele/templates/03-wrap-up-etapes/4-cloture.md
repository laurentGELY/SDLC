# wrap-up — Étapes 4, 5 et 6 : commit, session suivante, synchronisation
<!-- Template SDLC v2.6 · Destination : .claude/skills/wrap-up/etapes/4-cloture.md dans le repo cible -->

Fait partie du skill `/wrap-up` (`SKILL.md`). Étape suivante : aucune, la clôture est terminée.

---

## Étape 4 — Commit

Format : `type(module): résumé court`

Types valides : `feat` · `fix` · `refactor` · `tuning` · `docs` · `chore` · `test`

Corps du commit :
```
- [changement 1]
- [changement 2]
- Tests : [résultat niveau A] · [résultat niveau B si applicable]
```

**Après confirmation du commit — supprimer la mémoire sprint :**
```bash
rm -f .claude/sprint-memory.md && echo "✅ sprint-memory.md supprimé"
```
Supprimer *après* le commit — jamais avant. Si le commit échoue, conserver le fichier.

**Sprint mené dans un worktree — avant `git worktree remove` :**
```bash
git -C <worktree> status --ignored --porcelain
```
Tout fichier listé `!!` (ignoré par git : banc, sortie de mesure) est versé dans la spec ou déplacé
avant la suppression — `git worktree remove` le détruirait sans trace.

---

## Étape 5 — Amorce session suivante

Générer le bloc contexte session suivante et l'afficher dans le chat :

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🚀 CONTEXTE SESSION SUIVANTE — [date]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Sprint complété : [titre]
Commit : [hash court]

BLOQUANTS EN SUSPENS
🔴 [décision attendue — de qui] *(vide si aucun)*

DETTES OUVERTES
⚠️  [dette] → maison : [garde | reprise.md | ROADMAP · observé par] *(vide si aucune — sans maison : clôture bloquée, §0d)*

FIL FONCTIONNEL
[2 phrases max : état du système livrable après ce sprint — ce qui est opérationnel]

Référence : docs/ROADMAP.md §Now
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

**Écriture dans `docs/SESSION_BRIDGE.md` :**

Structure cible du fichier (créer si absent, sinon respecter les sections existantes) :

```markdown
# SESSION_BRIDGE — Contexte inter-session
<!-- §Actif : ≤ 3 entrées récentes — chargé automatiquement au §Démarrage -->
<!-- §Archive : entrées plus anciennes — chargé sur demande explicite uniquement -->

## §Actif

## §Archive
```

Vérification rétrocompat avant écriture :
```bash
grep -q "## §Actif" docs/SESSION_BRIDGE.md 2>/dev/null \
  || [créer le fichier avec la structure §Actif / §Archive ci-dessus]
```

**Écriture de la nouvelle entrée :**
Insérer en tête de `## §Actif` (entrée la plus récente en premier) :

```markdown
### [Sprint N — slug] · [AAAA-MM-JJ]
**Commit :** [hash court]
**Bloquants en suspens :** [liste ou "aucun"]
**Fil fonctionnel :** [2 phrases max — état du livrable après ce sprint]
```

**Extension hypothesis tracking (conditionnel) :**
Si le sprint était de type Diagnostic, BUG, ou BLOQUANT non résolu → ajouter
après le bloc standard de l'entrée §Actif :

```markdown
**§Hypothèses :**
| Hypothèse | Probabilité | Test | Statut |
|-----------|-------------|------|--------|
| [hypothèse] | Haute / Moyenne / Basse | [commande ou observation] | CONFIRMÉE / REJETÉE / EN ATTENTE |
```

Ne pas inclure la table si le sprint n'est pas de type diagnostic — overhead inutile.

**Archivage conditionnel :**
Compter les entrées `### ` dans `## §Actif` après l'ajout.
Si > 3 entrées → déplacer la plus ancienne (dernière entrée `###` de §Actif)
dans `## §Archive` (en tête de §Archive, même format).

**Critère de qualité — test STATELESS :**
Avant de valider l'entrée SESSION_BRIDGE, vérifier mentalement :
"La session suivante peut-elle reprendre uniquement depuis ce fichier,
sans accès à la conversation précédente ?"
Si non → enrichir les champs "bloquants" ou "fil fonctionnel" jusqu'à ce que la réponse soit oui.

**Ne pas inclure dans SESSION_BRIDGE :** liste de tâches ou next actions (rôle de `.claude/reprise.md`, et de `docs/ROADMAP.md §Now` pour le sprint en exécution).

Le contenu est versionné dans le même commit que le wrap-up du sprint.

---

## Étape 6 — Sync fichiers projet Claude.ai

<!-- [→ ADAPTER] Nom du projet Claude.ai cible -->

**Si `docs/CLAUDE_PROJECT.md` existe :**
Comparer les fichiers de gouvernance présents dans le repo (`.claude/`, `docs/`, `specs/`)
avec la liste dans `docs/CLAUDE_PROJECT.md`.
Si delta (fichier présent dans le repo mais absent de CLAUDE_PROJECT.md) :
```
⚠️  SYNC CLAUDE_PROJECT requis — fichiers à ajouter dans le projet Claude.ai `[Nom du projet]` :
  - [fichier 1]
  - [fichier 2]
→ Ouvrir les Project Files → "Sync now".
```

**Si `docs/CLAUDE_PROJECT.md` absent (sprint SDLC-05b non exécuté) :**
Reminder : "Sync now" dans les Project Files du projet Claude.ai `[Nom du projet]`.
Si des fichiers ont été modifiés dans `.claude/` ou les templates de gouvernance :
les fichiers projet Claude.ai sont **hors repo git** — mise à jour manuelle requise.
