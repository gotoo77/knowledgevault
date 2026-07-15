# Revue critique

## Risques de sur-ingénierie

- Introduire trop tôt une ontologie riche rendrait la rédaction plus coûteuse que la capture de connaissance.
- Créer une CLI complète avant d'observer les usages risquerait de figer de mauvaises abstractions.
- Automatiser l'extraction depuis des conversations sans mécanisme de revue pourrait produire une mémoire faussement structurée.
- Multiplier les métadonnées YAML pourrait rendre les notes difficiles à maintenir manuellement.
- Imposer la structure interne complète à chaque projet créerait des dossiers vides et une impression de rigidité.

## Risques techniques

- Les différences de comportement entre Bash, PowerShell, Linux, macOS et Windows peuvent créer des divergences silencieuses.
- L'initialisation Git opportuniste peut surprendre si elle est exécutée dans un dossier où l'utilisateur ne voulait pas de dépôt.
- Les templates copiés une seule fois ne se mettent pas à jour automatiquement.
- Les tests ne valident pas encore le comportement dans tous les shells et systèmes de fichiers.

## Choix de réduction du risque

- Limiter la première tranche à l'initialisation du vault.
- Tester l'idempotence et la non-destruction avant d'ajouter des commandes métier.
- Documenter explicitement les invariants et questions ouvertes.
- Garder les templates assez courts pour qu'ils soient utiles sans devenir prescriptifs.

## Ce qui reste expérimental

- La convention exacte des métadonnées YAML.
- Les frontières entre journal, décision, expérience, observation et playbook.
- Les futurs protocoles d'extraction assistée par IA.
- La relation pratique entre ce vault et Delibra.

## Ajustements retenus après revue

- Aligner Bash et PowerShell sur la copie récursive des templates.
- Supprimer la dépendance Bash à `sort -z`.
- Ajouter un `.gitignore` de vault pour les états locaux d'Obsidian et fichiers système.
- Ajouter `.knowledge-vault.yml` comme métadonnée globale minimale.
- Ajouter des templates `experiment` et `friction`, cohérents avec l'ambition du projet.
- Utiliser les variables de date du plugin natif Templates d'Obsidian dans les modèles.

## Ajustements différés

- Détection fine des dépôts Git parents.
- CLI `knowledge`.
- Mécanisme d'upgrade avec revue de diff.
- Configuration `.obsidian/` générée automatiquement.
- CI GitHub Actions multi-OS.
