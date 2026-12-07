# Étape 5 : les connecteurs

**Pourquoi.** Ne sois plus l'assistant de l'IA. Si tu dois copier des informations d'un outil vers Claude, c'est toi qui travailles pour lui. Un connecteur permet à Claude d'aller lire (et, avec ton accord, agir) directement dans tes outils.

## Les connecteurs à brancher

- **Notion** : tes pages et bases de données.
- **Gmail** : tes mails.
- **Google Agenda** : tes rendez-vous.
- **Slack**, seulement si le client l'utilise.
- **Claude dans Chrome** : l'extension qui permet à Claude d'utiliser ton navigateur pour les sites sans connecteur.

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « On branche tes outils à Claude pour qu'il puisse agir directement, et on teste chacun avec une vraie lecture. »
2. **Demande au client quels outils il utilise** parmi la liste. Note les autres comme « ignoré ».
3. **Pour chaque connecteur, un par un :**
   1. Dis en une phrase ce que ça permet.
   2. Demande au client d'ouvrir les réglages de Claude, rubrique **Connecteurs** (dans l'application Claude), de repérer l'outil et de le connecter. Si l'écran ne correspond pas à ce que tu décris, cherche la page d'aide officielle actuelle de Claude sur les connecteurs et guide-le à partir de cette page, écran par écran.
   3. Le client se connecte avec son propre compte et accepte les accès demandés. Dis-lui de lire ce qu'il accepte. Ce ne sont jamais des clés collées dans le chat : la connexion passe par la page de l'outil.
   4. **Teste par une vraie action en lecture**, jamais en écriture :
      - Google Agenda : « Liste mes 3 prochains rendez-vous. »
      - Gmail : « Montre-moi l'objet et l'expéditeur de mes 3 derniers mails reçus. »
      - Notion : « Liste 3 pages récentes de mon Notion. »
      - Slack : « Liste les noms de 3 canaux auxquels je suis abonné. »
   5. Montre au client la réponse obtenue et demande-lui si elle correspond bien à la réalité. C'est la preuve.
4. **Claude dans Chrome.** Cherche la page officielle actuelle qui explique comment installer l'extension, guide le client pour l'installer depuis la boutique officielle de Chrome, puis teste : « Ouvre un nouvel onglet sur https://example.com et dis-moi le titre de la page. » Précise au client que l'extension ne voit que les onglets qu'il lui confie, et qu'il doit être connecté au bon compte dans ce Chrome. C'est la même démarche sur Mac et sur Windows. Si le client n'a pas Chrome sur son ordinateur, propose de l'installer depuis la page officielle de Google Chrome (accord d'abord).
5. **Rappelle le principe.** Désormais, au lieu de demander « comment faire X dans mon outil », le client demande « fais X dans mon outil ». Claude agit, et propose avant d'écrire, d'envoyer ou de modifier quoi que ce soit.

## Règles

- Aucun envoi de message à la place du client : Claude prépare un brouillon, le client appuie sur Envoyer.
- Les tests sont en lecture seule.
- Si un connecteur échoue, ne contourne pas : dis ce qui se passe, cherche la page d'aide officielle, retente une fois. Sinon note-le « à reprendre » dans `progression.md`.

## Preuve à montrer

Pour chaque connecteur utilisé, la réponse du test de lecture, validée par le client.

## À la fin

Mets à jour `progression.md` : étape 5 = fait (avec la liste des connecteurs branchés). Annonce l'étape 6.
