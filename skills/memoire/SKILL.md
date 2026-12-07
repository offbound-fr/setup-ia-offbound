---
name: memoire
description: Range ce qui doit être retenu dans le cerveau IA de l'utilisateur (dossier ~/Documents/Cerveau-IA) : un fait durable dans memoire/, une ligne dans le journal du jour, la mise à jour de a-faire.md. À utiliser quand l'utilisateur dit « retiens ça », « note dans ma mémoire », « n'oublie pas », « fin de tâche », ou quand une tâche se termine avec une décision, une préférence ou une procédure qui doit survivre à la conversation.
---

# Mémoire

Claude ne se souvient pas d'une conversation à l'autre. Ce skill range ce qui compte dans le cerveau IA, pour que la prochaine conversation le retrouve.

## Où ça va

Tout se passe dans `~/Documents/Cerveau-IA/` :

- `memoire/` : un fichier par fait durable.
- `journal/` : un fichier par jour, nommé `AAAA-MM-JJ.md`.
- `a-faire.md` : ce qui reste à faire.

Si le dossier `~/Documents/Cerveau-IA/` n'existe pas, ne le crée pas toi-même : dis à l'utilisateur qu'il faut d'abord faire l'étape 2 du setup Offbound (le cerveau IA).

## Ce qu'il faut faire

### 1. Un fait durable dans `memoire/`

1. Repère ce qui mérite d'être retenu : une décision, une préférence, une règle, une procédure, une information stable sur l'entreprise, un client, un outil. Pas les détails passagers d'une tâche.
2. **Vérifie qu'il n'existe pas déjà.** Cherche dans `memoire/` :
   ```
   ls ~/Documents/Cerveau-IA/memoire/
   grep -ril "mot clé" ~/Documents/Cerveau-IA/memoire/
   ```
   S'il existe déjà un fichier sur ce sujet, **mets-le à jour** (ajoute ou corrige), ne crée pas de doublon.
3. Sinon, **crée un fichier** avec un nom clair en minuscules et tirets (par exemple `delai-de-paiement-clients.md`). Une seule idée par fichier. Contenu :
   - une ligne de titre,
   - le fait, en une à trois phrases,
   - la date et le contexte (pourquoi on le sait).
4. Ne note jamais de clé, de mot de passe ni de donnée bancaire dans la mémoire.

### 2. Une ligne dans le journal du jour

Dans `~/Documents/Cerveau-IA/journal/AAAA-MM-JJ.md` (crée le fichier s'il n'existe pas, avec la date du jour en titre), ajoute une ligne : ce qui a été fait, en une phrase. Ne remplace jamais les lignes déjà présentes.

### 3. Mise à jour de `a-faire.md`

- Ajoute les tâches qui restent à faire, une ligne chacune.
- Marque comme faites celles que cette tâche vient de terminer (par exemple en les précédant de `[x]`), sans les effacer.

## À la fin

Dis à l'utilisateur, en trois lignes, ce que tu as rangé : le fichier de mémoire créé ou mis à jour, la ligne ajoutée au journal, les changements dans l'à-faire. Montre-lui le chemin des fichiers.

## Règles

- Ne supprime jamais un fichier : si une information est devenue fausse, corrige-la dans le fichier en indiquant la date du changement.
- Écris en français simple, comme si l'utilisateur te relisait dans six mois.
