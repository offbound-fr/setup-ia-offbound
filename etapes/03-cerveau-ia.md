# Étape 3 : le cerveau IA

**Pourquoi.** Claude ne se souvient de rien d'une conversation à l'autre. Le cerveau IA est un dossier sur ton ordinateur où Claude lit qui tu es au début de chaque tâche et note ce qu'il faut retenir à la fin. Plus tu l'utilises, plus Claude te connaît.

## Ce qu'on crée

Un dossier `Cerveau-IA` dans tes Documents (Mac : `~/Documents/Cerveau-IA/`, Windows : `%USERPROFILE%\Documents\Cerveau-IA\`) :

```
Cerveau-IA/
  AGENTS.md      qui tu es, ton entreprise, ton offre, ta cible, tes outils, tes règles, où ranger quoi
  CLAUDE.md      une seule ligne : @AGENTS.md (pour que Claude lise le fichier ci-dessus)
  memoire/       un fichier par fait durable (une décision, une préférence, une procédure)
  journal/       une note par jour : ce qui a été fait
  projets/       un dossier par projet
  a-faire.md     ce qui reste à faire
  ressources/    documents de référence (offre, tarifs, modèles de mails et de contrats)
    marque/      ton logo et ta charte (charte.md : couleurs, polices, ton)
    photos/      tes photos, celles de ton équipe et de tes réalisations, un sous-dossier par client ou projet, décrites dans INDEX.md
```

## Ce que tu fais (Claude guide)

1. **Annonce l'étape** : « On crée ton cerveau IA, un dossier de mémoire que je relirai à chaque tâche. »
2. **Demande l'accord** pour créer le dossier `Cerveau-IA` et ses fichiers. Vérifie d'abord qu'il n'existe pas déjà.
   - Mac :
     ```
     ls -d ~/Documents/Cerveau-IA 2>&1
     ```
   - Windows (PowerShell) :
     ```
     Test-Path "$HOME\Documents\Cerveau-IA"
     ```
     `True` veut dire qu'il existe déjà.
   S'il existe, ne touche à rien : demande au client ce qu'il veut faire (garder, compléter).
3. **Crée la structure** après l'accord.
   - Mac :
     ```
     mkdir -p ~/Documents/Cerveau-IA/{memoire,journal,projets,ressources/marque,ressources/photos}
     printf '@AGENTS.md\n' > ~/Documents/Cerveau-IA/CLAUDE.md
     : > ~/Documents/Cerveau-IA/a-faire.md
     ```
   - Windows (PowerShell) :
     ```
     $Cerveau = "$HOME\Documents\Cerveau-IA"
     New-Item -ItemType Directory -Force "$Cerveau\memoire","$Cerveau\journal","$Cerveau\projets","$Cerveau\ressources\marque","$Cerveau\ressources\photos" | Out-Null
     [System.IO.File]::WriteAllText("$Cerveau\CLAUDE.md", "@AGENTS.md`n", (New-Object System.Text.UTF8Encoding $false))
     [System.IO.File]::WriteAllText("$Cerveau\a-faire.md", "", (New-Object System.Text.UTF8Encoding $false))
     ```
     Cette écriture évite le caractère invisible que PowerShell ajoute parfois en tête d'un fichier et qui casserait la ligne `@AGENTS.md`. Fais pareil pour tout fichier que tu écris ensuite : utilise ton outil d'écriture de fichiers plutôt qu'une redirection PowerShell (`>` ou `Out-File`).
   Mets dans `a-faire.md` un titre `# À faire` et une ligne d'exemple que le client pourra effacer.
4. **Fais l'interview.** 7 questions, **une par une**, tu attends la réponse avant de poser la suivante. Si le client ne sait pas, note « à compléter » et continue. Les questions :
   1. Comment tu t'appelles et quel est ton rôle dans l'entreprise ?
   2. Comment s'appelle ton entreprise et qu'est-ce qu'elle fait, en deux phrases ?
   3. Quelle est ton offre principale (ce que tu vends, à quel prix, sous quelle forme) ?
   4. Qui est ta cible (le client idéal : métier, taille, problème qu'il a) ?
   5. Quelles sont tes règles à toi (ton, mots à éviter, ce que Claude ne doit jamais faire sans te demander) ?
   6. Quelles sont tes trois priorités du moment ?
   7. Qu'est-ce qui te prend le plus de temps chaque semaine et que tu aimerais déléguer ?

   Les outils ne se redemandent pas : ils viennent de l'étape 2.
5. **Remplis `AGENTS.md`** du cerveau à partir de `modeles/cerveau-AGENTS.md` (copie le modèle, remplace les parties entre crochets par les réponses). La section « Mes outils » se remplit avec la liste de l'étape 2 (relis la section « Outils » de `progression.md`), une ligne par catégorie. Après chaque outil, écris `(branchement : à voir)` : à l'étape 4, tu remplaceras cette mention par `connecteur` ou `clé`. Aucun crochet ne doit rester dans cette section (le script de vérification le contrôle). Montre le résultat au client, corrige avec lui.

6. **Prépare la boîte à assets.** C'est elle qui permettra plus tard de faire des pages, des artefacts et des visuels avec les vraies images du client, sans rien inventer.
   - Copie `modeles/charte.md` dans `ressources/marque/charte.md` et remplis-le avec le client : ses couleurs (codes si possible), ses polices, son ton. S'il ne sait pas, note « à compléter ».
   - Copie `modeles/photos-INDEX.md` dans `ressources/photos/INDEX.md`.
   - Demande au client de glisser dans `ressources/marque/` son logo (idéalement en PNG avec fond transparent), et dans `ressources/photos/` 5 à 10 photos pour commencer : lui, son équipe, ses réalisations. Un sous-dossier par client ou par projet (par exemple `photos/client-dupont/`).
   - Pour chaque photo : renomme-la avec un nom qui dit ce qu'on voit (par exemple `portrait-bureau.jpg`, `chantier-lyon-avant.jpg`), et ajoute une ligne dans `INDEX.md` (fichier, ce qu'on voit, où l'utiliser, accord de la personne ou du client : oui ou non). Demande l'accord avant de renommer.
   - Si une photo pèse plus de 2 Mo, propose d'en faire une copie plus légère pour le web, sans toucher à l'original.
   - Règles : seulement des photos qui appartiennent au client ou pour lesquelles il a l'accord ; le logo d'un client à lui seulement avec l'accord de ce client.
   Le client pourra compléter cette boîte quand il veut. Cette étape n'est pas bloquante : s'il n'a rien sous la main, passe à la suite et note-le dans `a-faire.md`.

6. **Ajoute le bloc « Cerveau IA » au fichier de règles globales `CLAUDE.md`** (Mac : `~/.claude/CLAUDE.md`, Windows : `%USERPROFILE%\.claude\CLAUDE.md`). Ce fichier est lu par Claude dans toutes les conversations.
   - **Montre d'abord le bloc** au client et demande son accord.
   - S'il n'existe pas : crée le dossier `.claude` et le fichier.
   - S'il existe : ajoute le bloc **à la fin**, sans rien supprimer ni modifier d'autre. Avant, vérifie que le bloc n'y est pas déjà, pour ne pas le doubler. Mac : `grep -n "Cerveau IA" ~/.claude/CLAUDE.md`. Windows : `Select-String -Path "$HOME\.claude\CLAUDE.md" -Pattern "Cerveau IA"`.

   Le bloc à ajouter. Remplace `[CHEMIN]` par le dossier du cerveau, écrit en entier : Mac `~/Documents/Cerveau-IA`, Windows le chemin complet, par exemple `C:\Users\Prénom\Documents\Cerveau-IA` (affiche-le avec `Resolve-Path "$HOME\Documents\Cerveau-IA"`).

   ```
   ## Cerveau IA
   - Au début de chaque tâche, lis [CHEMIN]/AGENTS.md : c'est qui je suis, mon entreprise, mes règles.
   - Quand tu apprends un fait durable (décision, préférence, procédure), écris-le dans [CHEMIN]/memoire/, un fichier par fait.
   - En fin de tâche, ajoute une ligne dans [CHEMIN]/journal/ (fichier du jour) pour dire ce qui a été fait.
   - Ce qui reste à faire va dans [CHEMIN]/a-faire.md.
   - Parle-moi en français simple, sans jargon.
   ```

## Preuve à montrer

Mac :

```
ls -la ~/Documents/Cerveau-IA
cat ~/Documents/Cerveau-IA/CLAUDE.md
grep -n "Cerveau IA" ~/.claude/CLAUDE.md
```

Windows (PowerShell) :

```
Get-ChildItem -Force "$HOME\Documents\Cerveau-IA"
Get-Content "$HOME\Documents\Cerveau-IA\CLAUDE.md"
Select-String -Path "$HOME\.claude\CLAUDE.md" -Pattern "Cerveau IA"
```

Montre aussi le début du `AGENTS.md` rempli (sans rien de confidentiel que le client voudrait cacher : demande-lui s'il veut relire avant que tu l'affiches).

## Test à faire avec le client

Ouvre une nouvelle conversation dans l'onglet Code et demande : « Qui suis-je et que fait mon entreprise ? ». Claude doit répondre à partir du cerveau. Si ce n'est pas le cas, vérifie le bloc dans le fichier `CLAUDE.md` de `.claude`.

## À la fin

Mets à jour `progression.md` : étape 3 = fait. Annonce l'étape 4.
