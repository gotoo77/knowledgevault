# Configuration Obsidian

Le vault généré est immédiatement ouvrable dans Obsidian, mais il n'impose pas encore de configuration `.obsidian/`.

## Configuration recommandée

Dans Obsidian :

1. Ouvrir le dossier `Knowledge/` comme vault.
2. Activer le plugin natif `Templates`.
3. Configurer le dossier de templates sur `99 Templates`.
4. Activer le plugin natif `Daily notes` si le journal quotidien est utile.
5. Configurer le dossier des notes quotidiennes sur `01 Journal`.

## Dates dans les templates

Les modèles utilisent la syntaxe native d'Obsidian :

```text
{{date:YYYY-MM-DD}}
```

Cette syntaxe est remplacée par Obsidian lors de l'insertion d'un template. Sans Obsidian, elle reste lisible comme placeholder explicite.

## Fichiers Obsidian et Git

Le vault généré ignore par défaut :

- `.obsidian/workspace.json`
- `.obsidian/workspace-mobile.json`
- `.trash/`
- les fichiers système courants comme `.DS_Store`, `Thumbs.db` et `desktop.ini`

Le projet ne décide pas encore quels autres fichiers `.obsidian/` doivent être versionnés. Ce choix dépendra de l'usage réel.
