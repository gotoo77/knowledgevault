# Questions ouvertes

- Le vault généré doit-il toujours s'appeler `Knowledge`, ou le nom doit-il devenir une convention configurable ?
- Faut-il éviter d'initialiser Git lorsque le vault est créé à l'intérieur d'un dépôt Git parent ?
- Quelle granularité doit avoir le journal : entrée par jour, par session ou par événement significatif ?
- À partir de quel moment un élément quitte `00 Inbox` ?
- Quelle convention utiliser pour nommer les fichiers de décisions : date, slug, numéro séquentiel ou combinaison ?
- Comment distinguer simplement fait, observation, interprétation, hypothèse, décision et question ouverte sans alourdir chaque note ?
- Comment intégrer des conversations IA sans les archiver comme de simples blocs de texte ?
- Quelle part des validations doit rester dans des scripts simples avant d'introduire un vrai outil `knowledge validate` ?
- Comment gérer l'évolution des templates déjà copiés dans des vaults existants ?
- Quels artefacts Delibra devrait-il produire en premier pour apporter de la valeur sans rendre le vault dépendant de Delibra ?
- Quelle politique adopter lorsqu'un vault cible appartient déjà à un dépôt Git parent ?
- Quand faudra-t-il introduire un mécanisme `upgrade --dry-run` pour comparer les templates locaux aux templates du générateur ?
- Quels réglages `.obsidian/` méritent d'être versionnés sans capturer l'état local d'une machine ?
- Comment permettre à plusieurs projets de se relier via le vault sans créer une dépendance forte à un outil, un skill ou un moteur d'analyse particulier ?
- Le nom `Knowledge Vault` décrira-t-il encore correctement le projet si celui-ci devient davantage un substrat vivant entre projets qu'un coffre de notes ?
- Quand le besoin observé justifie-t-il un premier `create_capture(request) -> created_note` plutôt qu'une simple capture manuelle ?
