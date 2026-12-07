# Étape 6 : les skills

**Pourquoi.** Un skill est une fiche de procédure que Claude suit chaque fois que tu en as besoin. Une fois écrite, tu n'as plus jamais à réexpliquer. Ton meilleur levier : transformer tes propres process en skills.

## Les 3 skills du dépôt

| Skill | À quoi il sert | Comment le déclencher |
|---|---|---|
| `questionne-moi` | Quand ta demande est floue, Claude te pose des questions (5 maximum à la fois, avec une réponse conseillée) avant d'agir, puis résume et te demande confirmation | « questionne-moi », « pose-moi des questions », « aide-moi à clarifier » |
| `paperasse-france` | L'administratif d'un dirigeant en France (société, URSSAF, TVA, factures, contrats, CGV, mentions légales, RGPD, embauche), toujours vérifié sur les sources officielles | « J'ai une question sur ma facture / ma TVA / mon contrat... » |
| `memoire` | Range un fait durable dans ton cerveau IA, ajoute une ligne au journal et met à jour ton à-faire | « retiens ça », « note dans ma mémoire », « fin de tâche » |

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « On installe trois skills et on teste chacun. »
2. **Regarde ce qui existe déjà.**
   - Mac :
     ```
     ls ~/.claude/skills 2>&1
     ```
   - Windows (PowerShell) :
     ```
     Get-ChildItem "$HOME\.claude\skills" -ErrorAction SilentlyContinue
     ```
3. **Demande l'accord** de copier les skills dans le dossier des skills (Mac : `~/.claude/skills/`, Windows : `%USERPROFILE%\.claude\skills\`). C'est en dehors du dossier du setup.
4. **Copie un skill à la fois.** Pour chaque skill, si le dossier `<nom>` existe déjà dans le dossier des skills, **ne l'écrase pas** : compare les deux versions, explique la différence en une phrase, et demande si on garde l'ancienne, la nouvelle ou si on renomme. Sinon :
   - Mac :
     ```
     mkdir -p ~/.claude/skills
     cp -R ~/Documents/Setup-IA-Offbound/skills/questionne-moi ~/.claude/skills/
     cp -R ~/Documents/Setup-IA-Offbound/skills/paperasse-france ~/.claude/skills/
     cp -R ~/Documents/Setup-IA-Offbound/skills/memoire ~/.claude/skills/
     ```
   - Windows (PowerShell) :
     ```
     New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null
     Copy-Item -Recurse "$HOME\Documents\Setup-IA-Offbound\skills\questionne-moi" "$HOME\.claude\skills\"
     Copy-Item -Recurse "$HOME\Documents\Setup-IA-Offbound\skills\paperasse-france" "$HOME\.claude\skills\"
     Copy-Item -Recurse "$HOME\Documents\Setup-IA-Offbound\skills\memoire" "$HOME\.claude\skills\"
     ```

   (une commande seulement pour les skills que le client a acceptés).
5. **Explique chaque skill** en une phrase, avec un exemple de phrase à dire.
6. **Teste chaque skill** avec le client, dans une nouvelle conversation si Claude ne le voit pas tout de suite :
   - `questionne-moi` : le client dit « J'ai une idée floue, questionne-moi : je voudrais mieux suivre mes prospects. » Claude doit poser des questions par lots de 5 maximum, chacune avec une réponse conseillée, puis résumer et demander confirmation.
   - `paperasse-france` : le client demande « Quelles sont les mentions obligatoires sur une facture ? » Claude doit citer une source officielle avec son lien et finir par la phrase de validation par l'expert-comptable ou l'avocat.
   - `memoire` : le client dit « Retiens que mes factures sont payables à 30 jours. » Claude doit créer un fichier dans le dossier `memoire` du Cerveau-IA (dans tes Documents), ajouter une ligne dans `journal/` et mettre à jour `a-faire.md` si besoin. Montre le fichier créé.
7. **Montre comment créer un skill** (la partie la plus utile). Explique : « Chaque tâche que tu répètes peut devenir un skill. Claude a un outil intégré qui s'appelle skill-creator. » Fais un exemple réel avec le client : on vient de faire quelque chose ensemble (par exemple, ta demande de test), alors dis « crée un skill avec ce que l'on vient de faire », laisse Claude poser ses questions, relis le résultat avec le client, et demande l'accord avant d'enregistrer. Si le skill-creator n'est pas disponible dans son installation, cherche la page officielle actuelle sur les skills et guide-le.

## Preuve à montrer

Mac : `ls ~/.claude/skills`. Windows (PowerShell) : `Get-ChildItem "$HOME\.claude\skills"`.

Et la réponse de chacun des trois tests.

## À la fin

Mets à jour `progression.md` : étape 6 = fait. Annonce l'étape 7.
