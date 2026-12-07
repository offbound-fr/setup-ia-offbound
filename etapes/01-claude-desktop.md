# Étape 1 : Claude Desktop

**Pourquoi.** Tout le reste s'appuie sur l'application Claude Desktop et son onglet Code. C'est là que Claude peut lire tes fichiers, en créer et agir sur ton ordinateur, avec ton accord.

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** au client en une phrase : « On vérifie que Claude Desktop est bien installé et réglé, et je t'explique comment lui parler pour qu'il travaille vraiment. »
2. **Vérifie que l'application est là.** Lance :
   ```
   ls -d /Applications/Claude.app
   ```
   Si le dossier n'existe pas, demande au client d'installer l'application depuis https://claude.ai/download (c'est lui qui le fait, tu ne l'installes pas à sa place), puis de la rouvrir et de recoller le prompt d'entrée.
3. **Vérifie l'onglet Code.** Le client est déjà dedans puisqu'il te parle. Confirme-lui que c'est le bon endroit et explique en une phrase : l'onglet Code permet à Claude de travailler sur un dossier de son ordinateur, pas seulement de discuter.
4. **Vérifie l'abonnement.** Demande au client quel abonnement il a. Il faut Claude Pro au minimum. Si tu as un doute sur ce que l'abonnement inclut aujourd'hui, cherche la page officielle (claude.ai) avant de répondre.
5. **Vérifie le modèle.** Dis au client de regarder le nom du modèle affiché dans la zone de saisie, et de choisir le modèle le plus performant proposé pour son abonnement pour les tâches importantes. Ne cite pas de nom de modèle de mémoire, lis ce qui est affiché à l'écran avec lui.
6. **Explique les deux habitudes qui changent tout.**
   - **Un nouveau chat par tâche.** Une conversation longue devient lourde et Claude perd le fil. Une tâche = une conversation. Ce qui doit rester (décisions, faits) va dans le cerveau IA, que tu crées à l'étape suivante.
   - **Parler en objectif, pas en consigne.** Au lieu de dire à Claude quoi faire pas à pas, tu lui donnes le résultat voulu et tu lui demandes la preuve. Le format :
     > Objectif : [ce que je veux obtenir]. Quand tu as fini, prouve-moi que c'est terminé.
     Exemple : « Objectif : avoir la liste de mes 3 prochains rendez-vous de la semaine dans un fichier. Quand tu as fini, prouve-moi que c'est terminé. »
7. **Petit exercice.** Demande au client d'écrire lui-même un objectif simple (par exemple « Objectif : créer un fichier test.txt dans mon dossier Documents qui contient la date du jour. Quand tu as fini, prouve-moi que c'est terminé. »). Fais la tâche, montre la preuve (`cat` du fichier), puis demande l'accord pour déplacer ce fichier de test à la Corbeille.

## Preuve à montrer

- Le résultat de `ls -d /Applications/Claude.app`.
- Le fichier de test créé et son contenu.

## À la fin

Mets à jour `progression.md` : étape 1 = fait, avec la date. Annonce l'étape 2.
