# Étape 7 : vérification finale

**Pourquoi.** On ne dit pas que c'est installé, on le prouve. Un seul script contrôle le cerveau, la liste d'outils, le coffre et les skills, sans jamais montrer une clé. Les connecteurs, eux, se contrôlent avec Claude : il liste ceux testés à l'étape 4.

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « On lance la vérification complète, et je te fais un résumé. »
2. **Lance le script de ton système.**
   - Mac :
     ```
     bash ~/Documents/Setup-IA-Offbound/scripts/verifier.sh
     ```
   - Windows (PowerShell) :
     ```
     powershell -ExecutionPolicy Bypass -File "$HOME\Documents\Setup-IA-Offbound\scripts\windows\verifier.ps1"
     ```

3. **Montre le résultat tel quel** au client. Chaque ligne est `OK` ou `À FAIRE`. Le script teste les clés qui sont dans le coffre, et seulement celles-là : s'il n'y a pas de coffre parce que tout passe par des connecteurs, c'est normal.
4. **Liste les connecteurs.** Relis `progression.md` et montre au client la liste des connecteurs branchés et testés à l'étape 4, avec la date du test. Propose de refaire une lecture rapide pour chacun (la même phrase que pendant l'étape 4) : un connecteur peut avoir expiré depuis. Note « à reprendre » pour celui qui échoue, et reprends l'étape 4 pour lui.
5. **Pour chaque ligne `À FAIRE`**, explique en une phrase ce qui manque, et propose de le corriger tout de suite en revenant à l'étape concernée. Ignore les lignes qui concernent un outil que le client n'utilise pas (note-le dans `progression.md`). Relance le script après correction.
6. **Résume en cinq lignes** ce qui est installé : le cerveau IA, la liste d'outils, les connecteurs, les clés (ou « aucune clé nécessaire »), les skills.
7. **Donne au client les 5 phrases à essayer demain** :
   1. « Objectif : préparer ma journée à partir de mon agenda et de mes mails. Quand tu as fini, prouve-moi que c'est terminé. »
   2. « Questionne-moi : je voudrais [une tâche floue de ta semaine]. »
   3. « Résume mon dernier appel enregistré et dis-moi les actions à faire. » (si Fathom est branché)
   4. « Retiens que [une règle ou une préférence que tu viens de dire]. »
   5. « Crée un skill avec ce que l'on vient de faire. » (à dire après une tâche que tu referas souvent)
8. **Rappelle le rituel de mise à jour** : quand Offbound ajoute du nouveau, il suffit d'écrire dans l'onglet Code (dossier Documents) : « Mets à jour mon setup Offbound ».
9. **Rappelle les trois règles** : une conversation par tâche, aucune clé dans le chat, tout ce qui compte va dans le cerveau IA.

## Preuve à montrer

La sortie complète du script `verifier` de ton système (`scripts/verifier.sh` ou `scripts\windows\verifier.ps1`), avec zéro `À FAIRE` non expliqué, et la liste des connecteurs testés.

## À la fin

Mets à jour `progression.md` : étape 7 = fait, avec la date et la version du setup. Félicite le client en une phrase.
