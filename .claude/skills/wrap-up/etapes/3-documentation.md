# wrap-up — Étapes 3 et 3.5 : documentation et vérification pré-commit
<!-- Adapté depuis modele/templates/03-wrap-up-etapes/3-documentation.md (SDLC v2.7) · Sprint SDLC-43 -->

Fait partie du skill `/wrap-up` (`SKILL.md`). Étape suivante : `4-cloture.md`.

---

## Étape 3 — Mise à jour documentation

### Obligatoire à chaque sprint

**`CHANGELOG.md`** — nouvelle entrée :
```
## [X.Y] — AAAA-MM-JJ · Sprint N · [Titre]
- **`fichier.md` vX.Y** : [description modification]
- **Tests** : [résultat]
```
Règles format : zéro `###` dans les entrées · bullets plats · **bold** pour noms de fichiers.

**`07-DECISIONS-SDLC.md`** — nouvelle entrée si le sprint introduit une
décision structurante sur le modèle (cohérent avec `CLAUDE.md §Rôle` —
ce fichier tient lieu de `docs/DECISIONS.md` générique pour ce projet).
Si le sprint est un Doc pur sans décision structurante → confirmer
explicitement "✅ 07-DECISIONS-SDLC.md — RAS, aucune décision structurante".

**`docs/ROADMAP.md`** — mettre à jour :
- Sprint complété → déplacer en §Historique
- §Now → prochain sprint ou "— En attente"
- §Next / §Later → ajuster si nécessaire

**`docs/DIAGNOSTIC_CMDS.md`** — obligatoire, auto-exécuté :
Relire la conversation. Extraire toute commande utilisée ou affinée ce sprint.
Ajouter si nouvelle. Si aucune commande nouvelle : confirmer explicitement "✅ DIAGNOSTIC_CMDS — RAS".

**`specs/Sprints/sprint-N-slug.md`** — obligatoire, auto-exécuté :
Vérifier que le fichier existe (créé en étape 4a du démarrage).
Si absent : signaler l'anomalie explicitement — `⚠️ specs/Sprints/sprint-N-slug.md absent`.
Si présent : compléter la section §Corrections ajustées vs spec si ≥ 1 divergence par rapport à la spec initiale.
Si aucune divergence : confirmer explicitement "✅ spec sprint — aucune correction ajustée".
Enforcement placeholders résiduels :
```bash
SPEC=specs/Sprints/sprint-N-slug.md
if [ ! -s "$SPEC" ]; then
  echo "⚠️ spec introuvable ou vide : $SPEC — corriger le chemin avant commit"
elif grep -En "\[À REMPLIR\]|\[ \]|\[→ ADAPTER\]|TBD|à implémenter plus tard|gestion d'erreur appropriée|cas limites appropriés|similaire à la tâche" "$SPEC"; then
  echo "⚠️ placeholders résiduels — corriger avant commit"
else
  echo "✅ spec propre"
fi
```
Résultat attendu : `✅ spec propre`. Une ligne `⚠️` est une erreur bloquante.

### Nettoyage artefacts — auto-exécuté, rapporter le résultat

**Artefacts périmés (Q1) :**
Lire `git diff --name-only HEAD` pour obtenir les fichiers touchés ce sprint.
Dans chacun de ces fichiers, chercher les marqueurs `[ ]`, `[À FAIRE]`, `[sprint dédié]`.
Si le sprint résout l'item → cocher/nettoyer dans le fichier source.
Rapporter :
```
🧹 NETTOYAGE ARTEFACTS
✅ [fichier] ligne [N] — [marqueur] coché
— aucun marqueur périmé trouvé dans les fichiers touchés
```

**Marqueur de spec et purge de la reprise (M-PROC-55) :**
```bash
SPEC=specs/Sprints/sprint-<N>-<slug>.md
sed -i "1s/^Statut : ouvert\$/Statut : clos — $(date +%Y-%m-%d)/" "$SPEC" && head -1 "$SPEC"
REPRISE="$(git worktree list --porcelain | sed -n '1s/^worktree //p')/.claude/reprise.md"
# <ID> = identifiant du sprint tel qu'écrit dans le bloc (ex. S12, SDLC-33)
grep -n "^### <ID> " "$REPRISE" 2>/dev/null || echo "— aucun bloc de reprise pour ce sprint"
```
Attendu : `Statut : clos — AAAA-MM-JJ` (date du commit de wrap-up). Supprimer le bloc du sprint dans
`$REPRISE` (règle R3 de `/reprise`) après avoir versé dans la spec ce qui n'y figure pas encore.

**Décisions évoluées (Q2) :**
Lire `07-DECISIONS-SDLC.md`. Identifier les entrées existantes liées au travail de ce sprint.
Si une décision existante a évolué → ajouter un sous-bloc sous l'entrée originale :
`→ Mise à jour [date] : [description de l'évolution]`
Ne jamais réécrire l'entrée source — préserver l'historique.
Rapporter :
```
📋 07-DECISIONS-SDLC.md
✅ §[titre décision] — sous-bloc "→ Mise à jour" ajouté
— aucune décision existante impactée
```

**Règle de doc mécanisable** (`M-PROC-57`) — une règle « si X change, mettre à jour Y » dont X est
détectable (fichier ajouté, clé modifiée) s'applique par un test pre-commit (`hooks-reference.md`
§pre-commit git, squelette d'inventaire), pas seulement ici. Une telle règle appliquée à la main pendant
ce wrap-up → `[HOOK_CANDIDATE]`.

### Conditionnels (déclencher si applicable)

| Condition | Action |
|-----------|--------|
| Convention du modèle modifiée (numérotation, structure de fichier) | Mettre à jour `specs/SPEC.md` |
| Fichier registre ajouté/supprimé/renommé (`07-DECISIONS-SDLC.md`, `00-CONTEXT.md`) | Mettre à jour `STANDARDS.md §Modules partagés` — même commit |
| Entrée `[CLOS]` dans `docs/SESSION_BRIDGE.md`, ou > 5 entrées sans nettoyage | Nettoyer `docs/SESSION_BRIDGE.md` — supprimer les entrées `[CLOS]` · avertir si > 5 sans nettoyage |
| Nouveau fichier de gouvernance créé ce sprint (`.claude/`, `docs/`, `specs/`) | Vérifier `docs/CLAUDE_PROJECT.md` — noter les fichiers manquants → §Étape 6 |
| Template de skill modifié ce sprint (`03-wrap-up`, `09-retrospective`, etc.) | Répercuter les mêmes changements dans `.claude/skills/<skill>/` (`SKILL.md` et `etapes/`) — même commit |

---

## Étape 3.5 — Vérification pré-commit

```bash
bash sdlc-validate.sh    # contrôles structurels du modèle
bash tests/sdlc-validate-test.sh   # suite de tests du validateur — chaque contrôle vu rouge
bash tests/sdlc-init-test.sh       # bootstrap jetable — mécanismes livrés vérifiés (M-ARCH-10)
git diff --stat          # uniquement les fichiers attendus
git status               # rien d'oublié, rien d'en trop
```

Leurs résultats (N/M et N/N cas, codes de sortie) remplacent la ligne `**Tests**`
du `CHANGELOG.md` — `N/A (gouvernance uniquement)` n'est plus une réponse valide
pour un sprint touchant les fichiers du modèle (`M-PROC-40`). La suite est lancée
à chaque wrap-up, pas seulement quand `sdlc-validate.sh` change : une suite que
rien n'appelle dérive en silence (ECO-8).

Checklist :
- [ ] CHANGELOG : version +0.1 cohérente avec la précédente
- [ ] Chaque total cité dans l'entrée CHANGELOG et dans SESSION_BRIDGE relancé par sa commande (`LL-T14`)
- [ ] ROADMAP : aucun sprint futur écrasé
- [ ] Tests : niveau A passé (obligatoire), B si fichier registre touché
- [ ] DoD : `STANDARDS.md §Definition of Done` vérifiée (en plus des critères
      d'acceptation du sprint, jamais à leur place)
- [ ] Zéro fichier hors portée dans le diff
- [ ] Bilan session (Étape 0) cohérent avec le diff git
