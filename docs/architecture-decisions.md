# Décisions d'architecture initiales

## AD-001 - Markdown comme format canonique

Contexte : le vault doit rester portable, lisible et durable.

Décision : tous les contenus initiaux sont des fichiers Markdown ordinaires.

Conséquences : Obsidian peut enrichir la navigation, mais n'est pas requis pour lire le vault.

## AD-002 - Scripts séparés de la structure du vault

Contexte : le dépôt logiciel ne doit pas se confondre avec le vault personnel généré.

Décision : les outils vivent dans `scripts/`, les tests dans `tests/`, la documentation de conception dans `docs/`, et les modèles embarqués dans `vault-templates/`.

Conséquences : il devient possible de versionner les outils indépendamment des vaults qu'ils créent.

## AD-003 - Initialisation idempotente et non destructive

Contexte : une commande d'initialisation sera relancée pendant l'usage réel.

Décision : les scripts créent uniquement ce qui manque et ne remplacent jamais un fichier existant.

Conséquences : les mises à jour futures des templates ne seront pas appliquées automatiquement aux vaults existants. Il faudra prévoir un mécanisme de revue si ce besoin apparaît.

## AD-004 - Git opportuniste

Contexte : Git est un pilier du système, mais tous les environnements ne garantissent pas sa présence.

Décision : les scripts initialisent Git lorsque la commande `git` est disponible et que le vault n'est pas déjà un dépôt Git.

Conséquences : l'absence de Git n'empêche pas la création du vault. Un avertissement explicite est affiché.

## AD-005 - Pas de CLI complexe dans la première tranche

Contexte : la vision contient de nombreuses commandes futures.

Décision : la première tranche se limite à `init-vault.sh` et `init-vault.ps1`.

Conséquences : l'API utilisateur est minimale et facile à tester. Les commandes futures seront conçues après observation des usages.

