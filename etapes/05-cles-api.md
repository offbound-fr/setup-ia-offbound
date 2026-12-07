# Étape 5 : les clés (optionnelle)

**Pourquoi.** Un connecteur ne couvre pas tous les outils. Pour ceux qui n'en ont pas, Claude a besoin d'une clé d'accès : un mot de passe réservé aux programmes. Si elle traîne dans une conversation, elle peut fuiter. On la range donc dans un coffre sur ton ordinateur, et on la saisit dans une fenêtre masquée, jamais dans le chat. Et il n'y a **qu'une seule fenêtre** pour toutes tes clés.

**Cette étape est facultative.** Si tous les outils du client ont un connecteur (tableau de l'étape 4), il n'y a aucune clé à fournir : écris « ignoré (aucune clé nécessaire, tout passe par des connecteurs) » à l'étape 5 de `progression.md`, annonce l'étape 6 et ne crée pas de coffre.

## Quels outils demandent une clé

Seulement les outils du tableau de l'étape 4 marqués « clé ». Quelques exemples :

| Outil | À quoi sert la clé | Nom dans le coffre | Accueil |
|---|---|---|---|
| Cal.com | Lire et suivre tes prises de rendez-vous | `CALCOM_API_KEY` | https://cal.com |
| Lemlist | Suivre tes campagnes de prospection | `LEMLIST_API_KEY` | https://www.lemlist.com |
| Fathom, Notion, Stripe | Seulement si l'annuaire n'a pas (ou plus) de connecteur. Stripe : clé restreinte en LECTURE seule | `FATHOM_API_KEY`, `NOTION_API_KEY`, `STRIPE_RESTRICTED_KEY` | https://fathom.ai, https://www.notion.com, https://stripe.com |
| Tout autre outil sans connecteur | Ce que Claude doit lire ou faire dans cet outil | un nom en MAJUSCULES que tu proposes, par exemple `NOMOUTIL_API_KEY` | la page de l'outil |

## Le principe du coffre

- Le coffre est le fichier `api-keys.env`, dans un dossier `.config/secrets`. Mac : `~/.config/secrets/api-keys.env`. Windows : `%USERPROFILE%\.config\secrets\api-keys.env`.
- Mac : le fichier est en droits `600` (toi seul peux le lire) et le dossier en droits `700`. Windows : seul ton compte a accès au fichier et au dossier (les droits des autres comptes sont retirés avec `icacls`).
- Une ligne par clé, sous la forme `NOM=valeur`.
- On ajoute des clés **uniquement** avec les scripts du setup, qui ouvrent une fenêtre où la saisie est masquée, écrivent ou remplacent les lignes, et confirment sans jamais afficher une clé.
  - `ajouter-cles` : une seule fenêtre avec un champ masqué par clé. C'est le script de cette étape.
  - `ajouter-cle` : une seule clé, pour un ajout ponctuel plus tard.
- Un script qui a besoin d'une clé la lit sans l'afficher. Mac :
  ```
  grep '^NOM=' ~/.config/secrets/api-keys.env | cut -d= -f2-
  ```
  Windows (PowerShell) :
  ```
  ((Select-String -Path "$HOME\.config\secrets\api-keys.env" -Pattern '^NOM=').Line -replace '^NOM=','')
  ```

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « Certains de tes outils n'ont pas de connecteur. On va récupérer leurs clés, puis tu les colleras toutes dans une seule fenêtre masquée. »
2. **Dresse la liste des clés à fournir.** Reprends les outils marqués « clé » à l'étape 4. S'il n'y en a aucun, marque l'étape « ignorée » et passe à l'étape 6. Sinon, écris la liste (nom de la variable, libellé, outil), montre-la au client et fais-la valider. Maximum 10 clés par fenêtre.
3. **Demande l'accord** pour créer le coffre dans le dossier `.config/secrets` de ton dossier utilisateur (un dossier hors de ton espace de travail : c'est le cas où l'accord est obligatoire).
4. **Crée le coffre** avec les bons droits, sans écraser un coffre existant.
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
5. **Ajoute la règle du coffre au fichier de règles globales `CLAUDE.md`** (Mac : `~/.claude/CLAUDE.md`, Windows : `%USERPROFILE%\.claude\CLAUDE.md`). Montre d'abord la ligne au client, demande l'accord, puis ajoute-la **à la suite du bloc « Cerveau IA »** (sans rien supprimer), si elle n'y est pas déjà (Mac : `grep -n "coffre" ~/.claude/CLAUDE.md`, Windows : `Select-String -Path "$HOME\.claude\CLAUDE.md" -Pattern "coffre"`). La ligne, avec le chemin complet du coffre de ton système (Mac `~/.config/secrets/api-keys.env`, Windows par exemple `C:\Users\Prénom\.config\secrets\api-keys.env`) :
   ```
   - Les clés sont dans le coffre ([CHEMIN-DU-COFFRE]) : ne jamais les afficher ni les demander dans le chat.
   ```
6. **Guide le client pour obtenir chaque clé, un outil à la fois.**
   1. Dis en une phrase à quoi servira la clé.
   2. **Cherche la page officielle actuelle** de l'outil qui explique comment créer une clé API (documentation ou aide de l'outil). Ne te fie pas à ta mémoire : les menus changent. Ne donne au client que ce que tu as lu sur cette page.
   3. **Guide le client écran par écran.** Une action à la fois : « Ouvre cette page. Dis-moi ce que tu vois. » Attends sa réponse avant de donner la suite. Si ce qu'il voit ne correspond pas, reprends la page officielle.
   4. Pour **Notion**, rappelle que l'intégration ne voit que les pages qu'on a partagées avec elle : le client devra partager avec elle les pages que Claude doit lire.
   5. Pour **Stripe**, la clé doit être **restreinte** et en **lecture seule** : explique-le au client avant de commencer, et refuse une clé complète.
   6. **Demande au client de laisser la page de la clé ouverte** dans un onglet du navigateur (un onglet par outil). Beaucoup d'outils n'affichent la clé qu'une fois : il ne doit pas fermer l'onglet avant d'avoir collé la clé dans la fenêtre.
7. **Quand toutes les clés sont prêtes, lance la fenêtre unique.** Explique d'abord : une fenêtre va s'ouvrir avec un champ par outil, le client copie la clé depuis l'onglet de l'outil, la colle dans le champ qui porte le nom de l'outil (elle s'affiche en points), puis passe à l'outil suivant. La fenêtre reste au premier plan. Quand tous les champs sont remplis, il clique « Enregistrer ». Un champ laissé vide ne change rien. Si le collage au clavier ne marche pas sur Mac, clic droit dans le champ puis « Coller ».
   - Mac (exemple avec deux clés) :
     ```
     bash ~/Documents/Setup-IA-Offbound/scripts/ajouter-cles.sh CALCOM_API_KEY "Cal.com" LEMLIST_API_KEY "Lemlist"
     ```
   - Windows (PowerShell) :
     ```
     powershell -ExecutionPolicy Bypass -File "$HOME\Documents\Setup-IA-Offbound\scripts\windows\ajouter-cles.ps1" CALCOM_API_KEY "Cal.com" LEMLIST_API_KEY "Lemlist"
     ```
   Le script répond « clés enregistrées : NOM1 (N caractères), NOM2 (N caractères) ». Montre cette ligne : c'est la preuve que les clés sont rangées, sans qu'elles soient affichées. Si une clé est dans la ligne « laissées vides », relance le script avec seulement cette clé.
8. **Si le client colle une clé dans le chat** malgré tout : arrête-toi, dis-lui de la révoquer chez l'outil, d'en créer une nouvelle, et de la saisir dans la fenêtre masquée. Ne réutilise jamais la clé collée.
9. **Test sans risque du refus d'un mauvais nom** (une seule fois, pour montrer que le script protège) : il doit répondre « Nom de clé refusé » sans ouvrir de fenêtre.
   - Mac :
     ```
     bash ~/Documents/Setup-IA-Offbound/scripts/ajouter-cles.sh "mauvais nom" "Test"
     ```
   - Windows (PowerShell) :
     ```
     powershell -ExecutionPolicy Bypass -File "$HOME\Documents\Setup-IA-Offbound\scripts\windows\ajouter-cles.ps1" "mauvais nom" "Test"
     ```
10. **Teste les clés** quand tout est rangé.
    - Mac :
      ```
      bash ~/Documents/Setup-IA-Offbound/scripts/verifier.sh
      ```
    - Windows (PowerShell) :
      ```
      powershell -ExecutionPolicy Bypass -File "$HOME\Documents\Setup-IA-Offbound\scripts\windows\verifier.ps1"
      ```
    Pour les clés connues (Fathom, Cal.com, Notion, Lemlist, Stripe), le script fait un appel de test et n'affiche que le code de réponse. Une clé acceptée donne `OK`. Une clé refusée donne `À FAIRE` : on la recrée et on la ressaisit. Pour toute autre clé, le script n'affiche que son nom : teste-la avec le client par une action en lecture seule, en lisant la clé dans le coffre sans l'afficher.

## Preuve à montrer

- La ligne « clés enregistrées : ... » du script.
- Les droits du coffre. Mac : `ls -ld ~/.config/secrets` et `ls -l ~/.config/secrets/api-keys.env` (`drwx------` et `-rw-------`). Windows : `icacls "$HOME\.config\secrets"` et `icacls "$HOME\.config\secrets\api-keys.env"`, qui ne doivent lister que ton compte avec le droit `F`, sans ligne `Users`, `Everyone` ni `Authenticated Users`.
- La sortie du script `verifier` de ton système pour la partie des clés (une ligne par clé).
- Ne fais jamais de `cat` (Mac) ni de `Get-Content` (Windows) sur le coffre. Rien ne doit montrer une clé.

## À la fin

Mets à jour `progression.md` : étape 5 = fait (avec les noms des clés rangées, jamais leurs valeurs), ou « ignoré (aucune clé nécessaire) ». Annonce l'étape 6.
