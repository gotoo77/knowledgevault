# Knowledge Vault

Knowledge Vault est une fondation légère pour créer une mémoire de projet durable avec Markdown, Obsidian et Git.

Le dépôt fournit uniquement la première tranche technique :

- un script Bash d'initialisation ;
- un script PowerShell équivalent ;
- une structure minimale de vault Markdown ;
- quelques modèles de notes ;
- des tests d'idempotence et de non-destruction ;
- une documentation des invariants, décisions, questions ouvertes et risques.

Le projet ne fournit pas encore de CLI complexe. La réussite attendue est volontairement simple : depuis un répertoire vide, une commande crée un vault minimal, lisible, versionnable, réexécutable sans destruction et immédiatement ouvrable dans Obsidian.

## Utilisation

Depuis la racine de ce dépôt :

```bash
./scripts/init-vault.sh /chemin/vers/Knowledge
```

Sous PowerShell :

```powershell
./scripts/init-vault.ps1 -Path C:\chemin\vers\Knowledge
```

Si aucun chemin n'est fourni, les scripts créent un dossier `Knowledge` dans le répertoire courant.

## Ce que crée l'initialisation

```text
Knowledge/
├── 00 Inbox/
├── 01 Journal/
├── 02 Projects/
├── 03 Concepts/
├── 04 Playbooks/
├── 05 Decisions/
├── 06 Observatory/
├── 07 References/
├── 09 Archive/
├── 99 Templates/
├── README.md
└── index.md
```

Les scripts copient aussi des modèles Markdown dans `99 Templates/` si ces fichiers n'existent pas encore.
Ils créent également un `.gitignore` adapté aux états locaux d'Obsidian et un fichier `.knowledge-vault.yml` indiquant la version de schéma du vault.

## Garanties initiales

- Les scripts peuvent être relancés.
- Les fichiers existants ne sont pas écrasés.
- Git est initialisé dans le vault seulement si `git` est disponible et si le vault n'est pas déjà un dépôt Git.
- Le contenu généré reste du Markdown lisible sans Obsidian.
- Les métadonnées YAML restent minimales et documentées.

## Tests

Tests Bash :

```bash
./tests/test-init-bash.sh
```

Tests PowerShell :

```powershell
pwsh ./tests/test-init-powershell.ps1
```

Les tests créent des répertoires temporaires et vérifient la structure, l'idempotence, la non-destruction et l'initialisation Git lorsque l'environnement le permet.

## Documentation

- [Vision](docs/vision.md)
- [Philosophie](docs/philosophy.md)
- [Arborescence du dépôt](docs/repository-structure.md)
- [Invariants](docs/invariants.md)
- [Configuration Obsidian](docs/obsidian-setup.md)
- [Future MCP integration](docs/future-mcp.md)
- [Décisions d'architecture initiales](docs/architecture-decisions.md)
- [Questions ouvertes](docs/open-questions.md)
- [Revue critique](docs/critical-review.md)
- [Métadonnées YAML](docs/yaml-metadata.md)
