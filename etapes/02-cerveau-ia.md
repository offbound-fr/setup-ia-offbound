# Étape 2 : le cerveau IA

**Pourquoi.** Claude ne se souvient de rien d'une conversation à l'autre. Le cerveau IA est un dossier sur ton Mac où Claude lit qui tu es au début de chaque tâche et note ce qu'il faut retenir à la fin. Plus tu l'utilises, plus Claude te connaît.

## Ce qu'on crée

Un dossier `~/Documents/Cerveau-IA/` :

```
Cerveau-IA/
  AGENTS.md      qui tu es, ton entreprise, ton offre, ta cible, tes outils, tes règles, où ranger quoi
  CLAUDE.md      une seule ligne : @AGENTS.md (pour que Claude lise le fichier ci-dessus)
  memoire/       un fichier par fait durable (une décision, une préférence, une procédure)
  journal/       une note par jour : ce qui a été fait
  projets/       un dossier par projet
  a-faire.md     ce qui reste à faire
  ressources/    documents de référence (offre, tarifs, charte, modèles)
```

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « On crée ton cerveau IA, un dossier de mémoire que je relirai à chaque tâche. »
2. **Demande l'accord** pour créer le dossier `~/Documents/Cerveau-IA/` et ses fichiers. Vérifie d'abord qu'il n'existe pas déjà :
   ```
   ls -d ~/Documents/Cerveau-IA 2>&1
   ```
   S'il existe, ne touche à rien : demande au client ce qu'il veut faire (garder, compléter).
3. **Crée la structure** après l'accord :
   ```
   mkdir -p ~/Documents/Cerveau-IA/{memoire,journal,projets,ressources}
   printf '@AGENTS.md\n' > ~/Documents/Cerveau-IA/CLAUDE.md
   : > ~/Documents/Cerveau-IA/a-faire.md
   ```
   Mets dans `a-faire.md` un titre `# À faire` et une ligne d'exemple que le client pourra effacer.
4. **Fais l'interview.** 8 questions, **une par une**, tu attends la réponse avant de poser la suivante. Si le client ne sait pas, note « à compléter » et continue. Les questions :
   1. Comment tu t'appelles et quel est ton rôle dans l'entreprise ?
   2. Comment s'appelle ton entreprise et qu'est-ce qu'elle fait, en deux phrases ?
   3. Quelle est ton offre principale (ce que tu vends, à quel prix, sous quelle forme) ?
   4. Qui est ta cible (le client idéal : métier, taille, problème qu'il a) ?
   5. Quels outils utilises-tu au quotidien (agenda, mails, CRM, facturation, visio, notes) ?
   6. Quelles sont tes règles à toi (ton, mots à éviter, ce que Claude ne doit jamais faire sans te demander) ?
   7. Quelles sont tes trois priorités du moment ?
   8. Qu'est-ce qui te prend le plus de temps chaque semaine et que tu aimerais déléguer ?
5. **Remplis `AGENTS.md`** du cerveau à partir de `modeles/cerveau-AGENTS.md` (copie le modèle, remplace les parties entre crochets par les réponses). Montre le résultat au client, corrige avec lui.
6. **Ajoute le bloc « Cerveau IA » à `~/.claude/CLAUDE.md`.** Ce fichier est lu par Claude dans toutes les conversations.
   - **Montre d'abord le bloc** au client et demande son accord.
   - Si `~/.claude/CLAUDE.md` n'existe pas : crée le dossier et le fichier.
   - S'il existe : ajoute le bloc **à la fin**, sans rien supprimer ni modifier d'autre. Avant, vérifie que le bloc n'y est pas déjà (`grep -n "Cerveau IA" ~/.claude/CLAUDE.md`) pour ne pas le doubler.

   Le bloc à ajouter :

   ```
   ## Cerveau IA
   - Au début de chaque tâche, lis ~/Documents/Cerveau-IA/AGENTS.md : c'est qui je suis, mon entreprise, mes règles.
   - Quand tu apprends un fait durable (décision, préférence, procédure), écris-le dans ~/Documents/Cerveau-IA/memoire/, un fichier par fait.
   - En fin de tâche, ajoute une ligne dans ~/Documents/Cerveau-IA/journal/ (fichier du jour) pour dire ce qui a été fait.
   - Ce qui reste à faire va dans ~/Documents/Cerveau-IA/a-faire.md.
   - Parle-moi en français simple, sans jargon.
   ```

## Preuve à montrer

```
ls -la ~/Documents/Cerveau-IA
cat ~/Documents/Cerveau-IA/CLAUDE.md
grep -n "Cerveau IA" ~/.claude/CLAUDE.md
```

Montre aussi le début du `AGENTS.md` rempli (sans rien de confidentiel que le client voudrait cacher : demande-lui s'il veut relire avant que tu l'affiches).

## Test à faire avec le client

Ouvre une nouvelle conversation dans l'onglet Code et demande : « Qui suis-je et que fait mon entreprise ? ». Claude doit répondre à partir du cerveau. Si ce n'est pas le cas, vérifie le bloc dans `~/.claude/CLAUDE.md`.

## À la fin

Mets à jour `progression.md` : étape 2 = fait. Annonce l'étape 3.
