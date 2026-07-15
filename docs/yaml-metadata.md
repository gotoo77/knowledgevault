# Métadonnées YAML

Les métadonnées YAML servent à rendre les notes plus faciles à classer, filtrer et valider sans transformer le vault en base de données.

## Convention minimale

```yaml
---
type: journal
created: "{{date:YYYY-MM-DD}}"
status: draft
tags: []
---
```

## Champs recommandés

- `type` : catégorie principale de la note, par exemple `journal`, `project`, `concept`, `decision`, `playbook`, `observation`, `reference`.
- `created` : date de création au format `YYYY-MM-DD`.
- `status` : état léger, par exemple `draft`, `active`, `superseded`, `archived`.
- `tags` : liste courte de tags explicites.

## Champs contextuels

- `project` : projet concerné.
- `confidence` : niveau de confiance pour une observation, par exemple `low`, `medium`, `high`.
- `source` : source principale d'une observation ou référence.
- `review_after` : date utile pour réviser une décision ou une observation.
- `schema_version` : version globale du vault, conservée dans `.knowledge-vault.yml` plutôt que répétée dans chaque note.

## Règles

- Ne pas ajouter un champ sans usage clair.
- Ne pas encoder une ontologie complexe dans le YAML.
- Garder les informations essentielles aussi dans le corps Markdown lorsque leur compréhension humaine est importante.
