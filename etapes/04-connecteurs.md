# Étape 4 : les connecteurs

**Pourquoi.** Ne sois plus l'assistant de l'IA. Si tu dois copier des informations d'un outil vers Claude, c'est toi qui travailles pour lui. Un connecteur permet à Claude d'aller lire (et, avec ton accord, agir) directement dans tes outils, sans clé à manipuler. Aujourd'hui, la plupart des outils courants ont un connecteur officiel dans Claude. On commence donc toujours par là.

## Ce qu'on branche

- **Chaque outil de la liste de l'étape 2**, s'il a un connecteur officiel dans l'annuaire des connecteurs de Claude. Par exemple, selon ce que le client utilise : Notion, Notion Calendar, Gmail, Google Agenda, Google Drive, Slack, Fathom, Canva, un CRM comme HubSpot ou Attio, Stripe. Cette liste est une piste, pas une promesse : l'annuaire change, tu vérifies toujours dedans.
- **La stack pour faire un site, pour tout le monde** (le module suivant du parcours en a besoin) : GitHub, Vercel et Supabase.
  - GitHub garde le code du site, avec son historique.
  - Vercel met le site en ligne, à une adresse que tout le monde peut ouvrir.
  - Supabase sert de base de données si le site doit retenir des choses (des inscriptions, des commandes). Si le client n'en a pas besoin tout de suite, le branchement reste utile pour plus tard.
- **L'extension Claude dans Chrome**, pour les sites qui n'ont pas de connecteur.

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « On branche tes outils à Claude pour qu'il puisse agir directement, et on teste chacun avec une vraie lecture. »
2. **Prépare le tableau.** Relis la liste de l'étape 2 dans `progression.md` et construis avec le client un tableau « outil, à quoi ça sert, connecteur ou clé ». Une ligne par outil de sa liste, plus GitHub, Vercel, Supabase et Claude dans Chrome. La colonne « à quoi ça sert » dit ce que Claude fera concrètement pour CE client (par exemple « lire tes mails pour préparer ta journée », pas une définition générale). La colonne « connecteur ou clé » reste « à vérifier » tant que tu n'as pas regardé l'annuaire. Exemple de forme :

   | Outil | À quoi ça sert pour toi | Connecteur ou clé |
   |---|---|---|
   | Gmail | Lire tes mails et préparer des brouillons de réponse | à vérifier |
   | Cal.com | Suivre tes prises de rendez-vous | à vérifier |
   | GitHub | Garder le code de ton futur site | à vérifier |

3. **Pour chaque outil du tableau, un par un :**
   1. **Cherche dans l'annuaire des connecteurs** de Claude (réglages de l'application, rubrique **Connecteurs**) si l'outil a un connecteur officiel. Si l'écran ne correspond pas à ce que tu décris, cherche la page d'aide officielle actuelle de Claude sur les connecteurs et guide le client à partir de cette page, écran par écran. N'invente jamais un chemin de menu.
   2. **Connecteur trouvé :** dis en une phrase à quoi il servira concrètement pour ce client, demande au client d'ouvrir l'annuaire, de repérer l'outil et de le connecter avec son propre compte. Dis-lui de lire ce qu'il accepte. Ce ne sont jamais des clés collées dans le chat : la connexion passe par la page de l'outil. Si l'outil n'existe pas encore chez le client (GitHub, Vercel, Supabase), il crée son compte depuis la page officielle de l'outil. Cherche la page actuelle et vérifie avec lui les conditions et le prix avant qu'il s'inscrive.
   3. **Pas de connecteur :** écris « clé » dans le tableau. On s'en occupe à l'étape 5.
   4. **Teste par une vraie action en lecture**, jamais en écriture :
      - Google Agenda ou Notion Calendar : « Liste mes 3 prochains rendez-vous. »
      - Gmail : « Montre-moi l'objet et l'expéditeur de mes 3 derniers mails reçus. »
      - Notion : « Liste 3 pages récentes de mon Notion. »
      - Google Drive : « Liste 3 fichiers récents de mon Drive. »
      - Slack : « Liste les noms de 3 canaux auxquels je suis abonné. »
      - Fathom : « Liste mes 3 derniers appels enregistrés. »
      - CRM (HubSpot, Attio ou autre) : « Liste 3 contacts récents. »
      - Stripe : « Liste mes 3 derniers paiements. » Lecture seule : refuse toute action qui crée ou modifie quelque chose.
      - Canva : « Liste 3 de mes designs récents. »
      - GitHub : « Liste mes dépôts. »
      - Vercel : « Liste mes projets. »
      - Supabase : « Liste mes projets. »
      - Pour GitHub, Vercel et Supabase, un compte neuf est vide : une réponse sans erreur qui dit « rien pour l'instant » prouve que le branchement marche.
   5. Montre au client la réponse obtenue et demande-lui si elle correspond bien à la réalité. C'est la preuve.
   6. Mets à jour la ligne du tableau (« connecteur testé » ou « clé »), et la mention `(branchement : à voir)` de cet outil dans la section « Mes outils » du `AGENTS.md` du cerveau (remplace par `connecteur` ou `clé`).
4. **Claude dans Chrome.** Cherche la page officielle actuelle qui explique comment installer l'extension, guide le client pour l'installer depuis la boutique officielle de Chrome, puis teste : « Ouvre un nouvel onglet sur https://example.com et dis-moi le titre de la page. » Précise au client que l'extension ne voit que les onglets qu'il lui confie, et qu'il doit être connecté au bon compte dans ce Chrome. C'est la même démarche sur Mac et sur Windows. Si le client n'a pas Chrome sur son ordinateur, propose de l'installer depuis la page officielle de Google Chrome (accord d'abord).
5. **Note le résultat dans `progression.md`** : la liste des connecteurs branchés et testés (c'est elle que Claude relira à l'étape 7), et la liste des outils sans connecteur (les clés de l'étape 5).
6. **Rappelle le principe.** Désormais, au lieu de demander « comment faire X dans mon outil », le client demande « fais X dans mon outil ». Claude agit, et propose avant d'écrire, d'envoyer ou de modifier quoi que ce soit.

## Règles

- Aucun envoi de message à la place du client : Claude prépare un brouillon, le client appuie sur Envoyer.
- Les tests sont en lecture seule.
- Si un connecteur échoue, ne contourne pas : dis ce qui se passe, cherche la page d'aide officielle, retente une fois. Sinon note-le « à reprendre » dans `progression.md`.
- Pas de connecteur ne veut pas dire « impossible » : cela veut dire « clé » (étape 5), seulement pour cet outil.

## Preuve à montrer

Le tableau rempli, et pour chaque connecteur utilisé la réponse du test de lecture, validée par le client.

## À la fin

Mets à jour `progression.md` : étape 4 = fait (avec la liste des connecteurs branchés et testés). Annonce l'étape 5.
