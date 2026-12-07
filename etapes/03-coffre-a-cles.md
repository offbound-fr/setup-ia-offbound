# Étape 3 : le coffre à clés

**Pourquoi.** Pour que Claude agisse dans tes outils (lire tes appels, tes rendez-vous, tes notes), il a besoin de clés d'accès. Une clé, c'est un mot de passe réservé aux programmes. Si elle traîne dans une conversation, elle peut fuiter. On la range donc dans un coffre sur ton ordinateur, et on la saisit dans une fenêtre masquée, jamais dans le chat.

## Le principe

- Le coffre est le fichier `api-keys.env`, dans un dossier `.config/secrets`. Mac : `~/.config/secrets/api-keys.env`. Windows : `%USERPROFILE%\.config\secrets\api-keys.env`.
- Mac : le fichier est en droits `600` (toi seul peux le lire) et le dossier en droits `700`. Windows : seul ton compte a accès au fichier et au dossier (les droits des autres comptes sont retirés avec `icacls`).
- Une ligne par clé, sous la forme `NOM=valeur`.
- On ajoute une clé **uniquement** avec le script `ajouter-cle` de ton système : Mac `bash scripts/ajouter-cle.sh NOM "Libellé"`, Windows `powershell -ExecutionPolicy Bypass -File scripts\windows\ajouter-cle.ps1 NOM "Libellé"`. Il ouvre une fenêtre où la saisie est masquée, il écrit ou remplace la ligne, et il confirme par « clé NOM enregistrée (N caractères) » sans jamais afficher la clé.
- Un script qui a besoin d'une clé la lit sans l'afficher. Mac :
  ```
  grep '^NOM=' ~/.config/secrets/api-keys.env | cut -d= -f2-
  ```
  Windows (PowerShell) :
  ```
  ((Select-String -Path "$HOME\.config\secrets\api-keys.env" -Pattern '^NOM=').Line -replace '^NOM=','')
  ```

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « On crée un coffre pour tes clés d'accès. Tu les saisiras dans une fenêtre masquée, elles ne passeront jamais par le chat. »
2. **Demande l'accord** pour créer le coffre dans le dossier `.config/secrets` de ton dossier utilisateur (un dossier hors de ton espace de travail : c'est le cas où l'accord est obligatoire).
3. **Crée le coffre** avec les bons droits, sans écraser un coffre existant.
   - Mac :
     ```
     mkdir -p ~/.config/secrets
     chmod 700 ~/.config/secrets
     touch ~/.config/secrets/api-keys.env
     chmod 600 ~/.config/secrets/api-keys.env
     ```
   - Windows (PowerShell) :
     ```
     $Dossier = "$HOME\.config\secrets"
     $Coffre = "$Dossier\api-keys.env"
     $Sid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
     New-Item -ItemType Directory -Force $Dossier | Out-Null
     if (-not (Test-Path $Coffre)) { New-Item -ItemType File $Coffre | Out-Null }
     icacls $Dossier /inheritance:r /grant:r "*${Sid}:(OI)(CI)F"
     icacls $Coffre /inheritance:r /grant:r "*${Sid}:F"
     ```
4. **Repère les scripts** (dans le dossier du setup). Il n'y a rien à rendre exécutable : on les lance avec `bash` sur Mac et avec `powershell -ExecutionPolicy Bypass -File` sur Windows. Les scripts Mac sont dans `scripts/`, ceux de Windows dans `scripts\windows\`.
5. **Explique la fenêtre masquée** : quand on lancera le script `ajouter-cle`, une petite fenêtre s'ouvrira sur l'ordinateur, le client colle la clé dedans, elle s'affiche en points, il clique « Enregistrer ». Il ne doit rien taper d'autre ailleurs.
6. **Ajoute la règle du coffre au bloc du fichier de règles globales `CLAUDE.md`** (Mac : `~/.claude/CLAUDE.md`, Windows : `%USERPROFILE%\.claude\CLAUDE.md`). Montre d'abord la ligne au client, demande l'accord, puis ajoute-la **à la suite du bloc « Cerveau IA »** (sans rien supprimer), si elle n'y est pas déjà (Mac : `grep -n "coffre" ~/.claude/CLAUDE.md`, Windows : `Select-String -Path "$HOME\.claude\CLAUDE.md" -Pattern "coffre"`). La ligne, avec le chemin complet du coffre de ton système (Mac `~/.config/secrets/api-keys.env`, Windows par exemple `C:\Users\Prénom\.config\secrets\api-keys.env`) :
   ```
   - Les clés sont dans le coffre ([CHEMIN-DU-COFFRE]) : ne jamais les afficher ni les demander dans le chat.
   ```
7. **Test sans risque.** Pour vérifier que le script refuse un mauvais nom sans ouvrir de fenêtre, lance la commande de ton système.
   - Mac :
     ```
     bash ~/Documents/Setup-IA-Offbound/scripts/ajouter-cle.sh "mauvais nom" "Test"
     ```
   - Windows (PowerShell) :
     ```
     powershell -ExecutionPolicy Bypass -File "$HOME\Documents\Setup-IA-Offbound\scripts\windows\ajouter-cle.ps1" "mauvais nom" "Test"
     ```

   Il doit répondre « Nom de clé refusé » et ne rien créer. On saisira de vraies clés à l'étape suivante.

## Preuve à montrer

Mac :

```
ls -ld ~/.config/secrets
ls -l ~/.config/secrets/api-keys.env
grep -n "coffre" ~/.claude/CLAUDE.md
```

Les droits doivent être `drwx------` pour le dossier et `-rw-------` pour le fichier.

Windows (PowerShell) :

```
icacls "$HOME\.config\secrets"
icacls "$HOME\.config\secrets\api-keys.env"
Select-String -Path "$HOME\.claude\CLAUDE.md" -Pattern "coffre"
```

Chaque `icacls` ne doit lister que ton compte (ton nom d'utilisateur) avec le droit `F` (accès complet). Aucune ligne `Users`, `Everyone` ni `Authenticated Users`.

Ne fais jamais de `cat` (Mac) ni de `Get-Content` (Windows) sur le coffre.

## À la fin

Mets à jour `progression.md` : étape 3 = fait. Annonce l'étape 4.
