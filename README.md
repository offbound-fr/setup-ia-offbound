# Setup IA Offbound

Un dépôt qui installe ton environnement IA, étape par étape, avec Claude comme guide. Tu n'as rien à coder. Tu colles un seul texte, Claude fait le reste et te prouve à chaque étape que ça marche.

## Ce que tu auras à la fin

- Claude Desktop installé et bien réglé, avec l'onglet Code.
- La liste de tes outils au quotidien (agenda, mails, notes, appels, CRM, prospection, paiements, design, site web).
- Un cerveau IA, c'est-à-dire un dossier de mémoire que Claude relit au début de chaque tâche : qui tu es, ton entreprise, tes outils, tes règles, ce qui a été fait, ce qui reste à faire.
- Tes outils branchés à Claude par les connecteurs officiels, quand il en existe un (par exemple Notion, Gmail, Google Agenda, Slack, Fathom, Canva, un CRM, Stripe), plus GitHub, Vercel et Supabase pour construire un site, et l'extension Claude dans Chrome. Claude agit au lieu de te conseiller.
- Seulement si un de tes outils n'a pas de connecteur : un coffre pour ses clés d'accès. Tu les colles toutes d'un coup dans une seule fenêtre masquée, et elles ne passent jamais par le chat.
- Trois skills prêts à l'emploi : un qui te pose les bonnes questions avant d'agir, un pour l'administratif en France, un pour la mémoire.
- La méthode pour transformer tes propres process en skills.

## Ce qu'il te faut avant

- Un ordinateur, Mac ou Windows.
- Un abonnement Claude Pro au minimum (claude.ai).
- Entre 30 et 45 minutes tranquilles.
- Tes accès aux outils que tu utilises (Notion, Fathom, Cal.com...). Pas besoin de les préparer, Claude te guide.

## Les 3 gestes

1. **Installe Claude Desktop** depuis https://claude.ai/download, puis connecte-toi avec ton compte.
2. **Ouvre l'onglet Code** dans l'application et choisis ton dossier Documents comme dossier de travail.
3. **Colle le prompt d'entrée** ci-dessous dans la conversation, puis appuie sur Entrée.

## Le prompt d'entrée

Copie tout le bloc ci-dessous (le même texte est dans le fichier `PROMPT-ENTREE.md`).

```
Je veux installer mon environnement IA Offbound.

Télécharge le dépôt https://github.com/offbound-fr/setup-ia-offbound dans le dossier Setup-IA-Offbound de mon dossier Documents avec git clone (sur Mac : ~/Documents/Setup-IA-Offbound ; sur Windows : %USERPROFILE%\Documents\Setup-IA-Offbound). Si git n'est pas installé, télécharge le zip de la branche main (https://github.com/offbound-fr/setup-ia-offbound/archive/refs/heads/main.zip) et dézippe-le pour que son contenu soit directement dans ce dossier. Si ce dossier existe déjà, ne le retélécharge pas, ouvre son fichier progression.md et reprends là où on s'est arrêtés.

Ensuite lis le fichier AGENTS.md en entier et suis les étapes dans l'ordre, une seule à la fois. Avant chaque étape, dis-moi en une phrase ce qu'on va faire et pourquoi. À la fin de chaque étape, prouve-moi qu'elle est terminée avant de passer à la suivante. Je ne suis pas technique, parle simple.
```

## Comment ça se passe

Claude te dit ce qu'il va faire, te demande ton accord avant d'installer ou de créer un fichier, le fait, puis te montre la preuve que c'est fait. Si tu fermes la conversation, tu peux reprendre plus tard : Claude relit `progression.md` et repart de la dernière étape.

## Mettre à jour

Quand Offbound ajoute une étape ou améliore un skill, tu n'as rien à réinstaller. Ouvre l'onglet Code, choisis le dossier Documents, puis écris :

```
Mets à jour mon setup Offbound
```

Claude récupère la dernière version, te montre ce qui a changé (voir `CHANGELOG.md`) et te guide sur les étapes nouvelles. Il te demande ton accord avant de remplacer un skill que tu as déjà.

## Règles de sécurité

- **Aucune clé dans le chat, jamais.** Une clé API, c'est comme un mot de passe. Les clés se saisissent uniquement dans la fenêtre masquée que Claude ouvre sur ton ordinateur.
- Si tu as collé une clé dans le chat par erreur, dis-le à Claude. Tu la révoques chez l'outil, tu en recrées une, et tu la saisis dans la fenêtre masquée.
- Claude te demande ton accord avant d'installer quoi que ce soit ou de modifier un fichier en dehors du dossier du setup.
- Claude ne supprime rien.
- Tes clés restent sur ton ordinateur, dans `~/.config/secrets/api-keys.env` (Mac) ou `%USERPROFILE%\.config\secrets\api-keys.env` (Windows). Elles ne sont jamais envoyées à Offbound.

## Ce que contient le dépôt

| Fichier ou dossier | Rôle |
|---|---|
| `PROMPT-ENTREE.md` | Le texte à coller pour démarrer |
| `AGENTS.md` | Les règles de Claude pendant l'installation |
| `etapes/` | Les 7 étapes, une par fichier (la 5, les clés, est facultative) |
| `modeles/` | Le modèle du fichier principal de ton cerveau IA |
| `scripts/` | Les scripts qui enregistrent des clés en sécurité (plusieurs d'un coup, ou une seule), et celui qui vérifie tout (versions Mac à la racine, versions Windows dans `scripts/windows/`) |
| `skills/` | Les 3 skills installés à l'étape 6 |
| `CHANGELOG.md` | Ce qui change à chaque version |

## Licence

MIT, voir `LICENSE`.
