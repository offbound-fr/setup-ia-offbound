# Étape 3 : le coffre à clés

**Pourquoi.** Pour que Claude agisse dans tes outils (lire tes appels, tes rendez-vous, tes notes), il a besoin de clés d'accès. Une clé, c'est un mot de passe réservé aux programmes. Si elle traîne dans une conversation, elle peut fuiter. On la range donc dans un coffre sur ton Mac, et on la saisit dans une fenêtre masquée, jamais dans le chat.

## Le principe

- Le coffre est le fichier `~/.config/secrets/api-keys.env`, dans un dossier `~/.config/secrets`.
- Le fichier est en droits `600` (toi seul peux le lire) et le dossier en droits `700`.
- Une ligne par clé, sous la forme `NOM=valeur`.
- On ajoute une clé **uniquement** avec `scripts/ajouter-cle.sh NOM "Libellé"`. Il ouvre une fenêtre macOS où la saisie est masquée, il écrit ou remplace la ligne, et il confirme par « clé NOM enregistrée (N caractères) » sans jamais afficher la clé.
- Un script qui a besoin d'une clé la lit sans l'afficher :
  ```
  grep '^NOM=' ~/.config/secrets/api-keys.env | cut -d= -f2-
  ```

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « On crée un coffre pour tes clés d'accès. Tu les saisiras dans une fenêtre masquée, elles ne passeront jamais par le chat. »
2. **Demande l'accord** pour créer le coffre dans `~/.config/secrets/` (un dossier hors de ton espace de travail : c'est le cas où l'accord est obligatoire).
3. **Crée le coffre** avec les bons droits, sans écraser un coffre existant :
   ```
   mkdir -p ~/.config/secrets
   chmod 700 ~/.config/secrets
   touch ~/.config/secrets/api-keys.env
   chmod 600 ~/.config/secrets/api-keys.env
   ```
4. **Rends les scripts exécutables** (dans le dossier du setup) :
   ```
   chmod +x ~/Documents/Setup-IA-Offbound/scripts/*.sh
   ```
5. **Explique la fenêtre masquée** : quand on lancera `ajouter-cle.sh`, une petite fenêtre s'ouvrira sur le Mac, le client colle la clé dedans, elle s'affiche en points, il clique « Enregistrer ». Il ne doit rien taper d'autre ailleurs.
6. **Ajoute la règle du coffre au bloc de `~/.claude/CLAUDE.md`.** Montre d'abord la ligne au client, demande l'accord, puis ajoute-la **à la suite du bloc « Cerveau IA »** (sans rien supprimer), si elle n'y est pas déjà (`grep -n "coffre" ~/.claude/CLAUDE.md`). La ligne :
   ```
   - Les clés sont dans le coffre (~/.config/secrets/api-keys.env) : ne jamais les afficher ni les demander dans le chat.
   ```
7. **Test sans risque.** Pour vérifier que le script refuse un mauvais nom sans ouvrir de fenêtre, lance :
   ```
   ~/Documents/Setup-IA-Offbound/scripts/ajouter-cle.sh "mauvais nom" "Test"
   ```
   Il doit répondre « Nom de clé refusé » et ne rien créer. On saisira de vraies clés à l'étape suivante.

## Preuve à montrer

```
ls -ld ~/.config/secrets
ls -l ~/.config/secrets/api-keys.env
grep -n "coffre" ~/.claude/CLAUDE.md
```

Les droits doivent être `drwx------` pour le dossier et `-rw-------` pour le fichier. Ne fais jamais de `cat` sur le coffre.

## À la fin

Mets à jour `progression.md` : étape 3 = fait. Annonce l'étape 4.
