# Modèle de capture Knowledge Vault

## Intention

Knowledge Vault est un protocole pour transformer les connaissances utiles produites pendant les sessions de travail en mémoire durable et révisable.

Le modèle de capture sert à préserver les connaissances qui resteraient autrement enfermées dans des conversations, des terminaux, des investigations locales ou des raisonnements temporaires. Ce n'est ni un gestionnaire de tâches, ni une base de connaissances autonome, ni un remplacement du jugement humain.

## Séparation des responsabilités

Ce dépôt documente le modèle conceptuel de Knowledge Vault.

Les intégrations opérationnelles, comme le skill Codex, implémentent ce modèle dans un environnement spécifique. Elles peuvent créer des brouillons, appliquer des règles de sécurité locales ou adapter le protocole à une interface donnée, mais elles ne sont pas l'unique source de vérité du modèle.

Le modèle doit rester compréhensible sans lire une intégration particulière. Les intégrations doivent rester remplaçables sans modifier le sens des catégories de capture.

## Types de capture

### note

Une capture de type `note` est une capture durable générale qui n'a pas besoin d'une catégorie plus spécifique. Elle peut préserver un contexte, une idée réutilisable, une synthèse courte ou une connaissance qui mérite d'être revue plus tard.

Ce n'est pas un réceptacle pour des résumés complets de conversation, des transcriptions brutes ou du contenu sans usage futur plausible.

### observation

Une capture de type `observation` enregistre quelque chose qui a été vu, mesuré, reproduit ou autrement ancré dans une session concrète.

Ce n'est pas une vérité permanente, une conclusion générale ou une règle inférée, sauf si les preuves et l'incertitude sont explicites.

### friction

Une capture de type `friction` enregistre un point concret où l'usage, l'outillage, l'architecture, la documentation ou le processus crée un effort évitable, de la confusion, du risque ou une pression au contournement.

Ce n'est pas automatiquement un élément de backlog, une exigence produit ou un mandat pour une solution spécifique.

### experiment

Une capture de type `experiment` enregistre une investigation avec une variable modifiée, une comparaison contrôlée, une hypothèse, une exécution, une observation, un résultat ou un résultat négatif significatif.

Ce n'est pas de l'avancement ordinaire d'implémentation, une exécution routinière de tests ou un journal de travail générique.

### question

Une capture de type `question` enregistre un point non résolu dont la forme durable utile est la question elle-même, avec le contexte et les inconnues connues nécessaires pour y revenir.

Ce n'est pas une TODO, une action assignée ou une décision déguisée.

### method

Une capture de type `method` enregistre une pratique de travail réutilisable, une boucle de revue, une procédure de débogage, une règle de mesure ou un principe d'interprétation.

Ce n'est pas une loi universelle. Son périmètre, son degré de maturité et ses limites doivent rester visibles, surtout lorsqu'elle provient d'un petit nombre d'observations.

### decision-draft

Une capture de type `decision-draft` enregistre une décision provisoire candidate destinée à la revue humaine.

Ce n'est pas une décision acceptée, une décision d'architecture finale ou une trace d'approbation. Elle doit préserver l'incertitude et les conditions nécessaires à sa validation.

## Frontières clés

- Une `question` n'est pas une TODO.
- Une `decision-draft` n'est pas une décision acceptée.
- Une `experiment` n'est pas de l'avancement ordinaire d'implémentation.
- Une `friction` n'est pas automatiquement un élément de backlog.
- Une `method` n'est pas une loi universelle.
- Capturer n'est pas promouvoir.

La capture préserve de la matière pour revue. Elle ne valide pas, n'accepte pas, ne fusionne pas, ne généralise pas et ne réorganise pas cette matière par elle-même.

## Captures matériellement distinctes

« Des captures matériellement distinctes représentent des connaissances durables différentes plutôt que différentes facettes d'une même investigation. Chaque capture doit rester utile indépendamment si les autres n'existaient pas. »

Cette frontière garde les captures assez petites pour être revues et évite qu'une investigation soit découpée en fragments artificiels. Si deux brouillons ne prennent sens qu'ensemble, ils devraient généralement former une seule capture ou être explicitement liés pendant la revue.

## Cycle de vie

Le cycle de vie prévu est :

```text
conversation
-> brouillon de capture
-> revue humaine
-> promotion / rejet / liaison
-> connaissance consolidée
```

Le brouillon de capture est une étape d'entrée. La revue humaine décide si le brouillon devient une connaissance consolidée, est rejeté ou est lié à du contenu existant.

## Frontière agent

Les agents peuvent créer des brouillons de capture nécessitant une revue dans l'inbox configurée.

Les agents ne doivent pas :

- modifier des notes consolidées existantes ;
- promouvoir des brouillons ;
- marquer des décisions comme acceptées ;
- réorganiser le vault ;
- supprimer ou déplacer des notes ;
- écrire en dehors de l'inbox configurée.

Le contenu produit par un agent n'est pas fiable tant qu'il n'a pas été revu par un humain. Cette frontière rend l'automatisation utile sans en faire une source d'autorité.
