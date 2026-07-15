# Invariants

Ces invariants décrivent ce qui doit rester vrai pendant l'évolution du projet.

## Contenu

- Markdown est la source de vérité.
- Une note importante doit rester compréhensible sans Obsidian, sans IA et sans base propriétaire.
- Les métadonnées sont minimales, explicites et documentées.
- Les décisions conservent le contexte, les options, le choix, les raisons, les conséquences et les conditions de révision.
- Les expériences conservent l'hypothèse, la procédure, les observations et le résultat.
- Les playbooks décrivent quand les utiliser, leurs prérequis, leur procédure, leurs contrôles, leurs pièges et leurs variantes.
- Les observations ne sont pas présentées comme des vérités permanentes.

## Outils

- L'automatisation ne doit pas dégrader la lisibilité humaine.
- Toute modification automatique de contenu humain doit être traçable et réversible.
- Les scripts d'initialisation doivent être idempotents.
- Les scripts ne doivent pas écraser les fichiers existants.
- Git est initialisé seulement lorsque cela est possible.
- L'architecture ne dépend pas exclusivement d'Obsidian.
- Le vault conserve, relie, documente et versionne ; le raisonnement automatisé reste une responsabilité externe.

## Evolution

- La structure initiale est une hypothèse de départ, pas un dogme.
- Les nouvelles abstractions doivent répondre à un usage observé.
- Les ambiguïtés doivent être consignées plutôt que masquées.
- Les conventions doivent être testables lorsque c'est raisonnable.
