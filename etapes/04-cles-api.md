# Étape 4 : les clés des outils de ton business

**Pourquoi.** Avec ces clés, Claude peut lire tes appels enregistrés, tes rendez-vous, tes notes, et même tes prospects, au lieu que tu lui recopies tout. Tu ne donnes une clé que pour les outils que tu utilises vraiment.

## Les outils

| Outil | Statut | À quoi sert la clé | Nom dans le coffre | Accueil |
|---|---|---|---|---|
| Fathom | À faire si tu l'utilises | Lire tes appels enregistrés, leurs résumés et transcriptions | `FATHOM_API_KEY` | https://fathom.ai |
| Cal.com | À faire si tu l'utilises | Lire et suivre tes prises de rendez-vous | `CALCOM_API_KEY` | https://cal.com |
| Notion | À faire si tu l'utilises | Lire et écrire dans tes pages Notion (une « intégration interne ») | `NOTION_API_KEY` | https://www.notion.com |
| Lemlist | Optionnelle | Suivre tes campagnes de prospection | `LEMLIST_API_KEY` | https://www.lemlist.com |
| Stripe | Optionnelle | Lire tes paiements, avec une clé restreinte en LECTURE seule | `STRIPE_RESTRICTED_KEY` | https://stripe.com |

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « On va récupérer les clés des outils que tu utilises, une par une, et les ranger dans le coffre. »
2. **Demande au client quels outils il utilise** parmi les cinq. Note les autres comme « ignoré » dans `progression.md` pour cette étape.
3. **Pour chaque outil utilisé, un par un :**
   1. Dis en une phrase à quoi servira la clé.
   2. **Cherche la page officielle actuelle** de l'outil qui explique comment créer une clé API (documentation ou aide de l'outil). Ne te fie pas à ta mémoire : les menus changent. Ne donne au client que ce que tu as lu sur cette page.
   3. **Guide le client écran par écran.** Une action à la fois : « Ouvre cette page. Dis-moi ce que tu vois. » Attends sa réponse avant de donner la suite. Si ce qu'il voit ne correspond pas, reprends la page officielle.
   4. Pour **Notion**, rappelle que l'intégration ne voit que les pages qu'on a partagées avec elle : le client devra partager avec elle les pages que Claude doit lire.
   5. Pour **Stripe**, la clé doit être **restreinte** et en **lecture seule** : explique-le au client avant de commencer, et refuse une clé complète.
   6. Quand le client a la clé sous les yeux, **lance la fenêtre masquée**.
      - Mac :
        ```
        bash ~/Documents/Setup-IA-Offbound/scripts/ajouter-cle.sh NOM_DE_LA_VARIABLE "Nom de l'outil"
        ```
      - Windows (PowerShell) :
        ```
        powershell -ExecutionPolicy Bypass -File "$HOME\Documents\Setup-IA-Offbound\scripts\windows\ajouter-cle.ps1" NOM_DE_LA_VARIABLE "Nom de l'outil"
        ```

      Rappelle-lui : il colle la clé dans cette fenêtre, et nulle part ailleurs.
   7. Le script répond « clé NOM enregistrée (N caractères) ». Montre cette ligne : c'est la preuve que la clé est rangée, sans qu'elle soit affichée.
4. **Si le client colle une clé dans le chat** malgré tout : arrête-toi, dis-lui de la révoquer chez l'outil, d'en créer une nouvelle, et de la saisir dans la fenêtre masquée. Ne réutilise jamais la clé collée.
5. **Teste les clés** quand tout est rangé.
   - Mac :
     ```
     bash ~/Documents/Setup-IA-Offbound/scripts/verifier.sh
     ```
   - Windows (PowerShell) :
     ```
     powershell -ExecutionPolicy Bypass -File "$HOME\Documents\Setup-IA-Offbound\scripts\windows\verifier.ps1"
     ```

   Pour chaque clé, le script fait un appel de test et n'affiche que le code de réponse. Une clé acceptée donne `OK`. Une clé refusée donne `À FAIRE` : on la recrée et on la ressaisit.

## Preuve à montrer

La sortie du script `verifier` de ton système (`scripts/verifier.sh` ou `scripts\windows\verifier.ps1`) pour la partie des clés (une ligne OK ou À FAIRE par clé). Rien d'autre ne doit montrer une clé.

## À la fin

Mets à jour `progression.md` : étape 4 = fait (ou « ignoré » pour les outils non utilisés). Annonce l'étape 5.
