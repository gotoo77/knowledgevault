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

## AD-006 - Métadonnée globale de schéma

Contexte : un futur outil `doctor` ou `upgrade` devra reconnaître un vault Knowledge Vault sans inspecter toute son arborescence.

Décision : les scripts créent un fichier `.knowledge-vault.yml` minimal avec `schema_version` et l'identité du générateur.

Conséquences : ce fichier sert d'identifiant technique léger. Il ne doit pas devenir une base de données ni contenir l'état vivant du vault.

## AD-007 - Configuration Obsidian documentée plutôt qu'imposée

Contexte : Obsidian peut être configuré par des fichiers `.obsidian/`, mais leurs formats sont externes au projet.

Décision : la première tranche documente la configuration manuelle recommandée au lieu de générer un dossier `.obsidian/`.

Conséquences : le vault est immédiatement ouvrable dans Obsidian, mais l'utilisateur doit activer les plugins natifs utiles. Cela évite de figer trop tôt une configuration Obsidian propriétaire.

## AD-008 - Historique limité des déploiements de développement

Contexte : un déploiement GitHub Pages sur un chemin de développement unique, comme `/dev/`, écrase l'état précédent. Cette simplicité est pratique pour pointer vers la dernière version, mais elle rend plus difficile la comparaison avec un build récent ou l'analyse d'une régression.

Décision : le chemin `/dev/` représente toujours le dernier build de développement. Chaque déploiement de développement peut aussi être publié sous `/dev/history/<commit>/`, où `<commit>` est l'identifiant court du commit déployé. Cet historique de développement est limité aux 10 derniers builds. Les builds associés à des tags Git utilisent un espace séparé, `/releases/<tag>/`, et ne sont pas soumis à cette limite.

Conséquences : `/dev/` reste l'entrée stable pour tester l'état courant, tandis que `/dev/history/<commit>/` fournit une mémoire courte des versions récentes sans faire croître indéfiniment l'hébergement Pages. Les releases taguées restent distinguées des builds de développement et peuvent être conservées durablement. Cette décision définit la convention de publication ; elle n'implémente pas encore le workflow de déploiement.
