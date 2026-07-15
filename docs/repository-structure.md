# Arborescence du dépôt

Proposition initiale :

```text
knowledgevault/
├── docs/
│   ├── architecture-decisions.md
│   ├── critical-review.md
│   ├── future-mcp.md
│   ├── invariants.md
│   ├── obsidian-setup.md
│   ├── open-questions.md
│   ├── philosophy.md
│   ├── repository-structure.md
│   ├── vision.md
│   └── yaml-metadata.md
├── scripts/
│   ├── init-vault.ps1
│   └── init-vault.sh
├── tests/
│   ├── test-init-bash.sh
│   └── test-init-powershell.ps1
├── vault-templates/
│   ├── 99 Templates/
│   ├── README.md
│   └── index.md
└── README.md
```

## Rôles

- `docs/` contient la documentation de conception du projet logiciel.
- `scripts/` contient les outils d'initialisation actuellement supportés.
- `tests/` contient les tests exécutables sans framework externe.
- `vault-templates/` contient les fichiers copiés dans un nouveau vault.

## Frontières

Le dépôt logiciel n'est pas le vault personnel. Il sert à produire des vaults.

Cette séparation évite de mélanger :

- l'évolution des outils ;
- le contenu humain d'un vault ;
- les tests de comportement ;
- les décisions de conception du projet Knowledge Vault lui-même.
