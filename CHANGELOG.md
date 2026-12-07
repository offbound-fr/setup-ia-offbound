# Changelog

Chaque version dit ce qui change. Quand le client met à jour son setup, Claude lit ce fichier et guide sur les étapes nouvelles ou modifiées.

## v1.3 (2026-12-07)

La boîte à assets du cerveau IA.

- `ressources/` contient maintenant `marque/` (logo et `charte.md` : couleurs, polices, ton) et `photos/` (un sous-dossier par client ou projet, décrit dans `INDEX.md`).
- L'étape 3 aide à la remplir : charte, logo, 5 à 10 photos renommées et décrites. Étape non bloquante.
- Le modèle du cerveau ajoute une règle : pour une page, un artefact ou un visuel, Claude prend les couleurs, le logo et les photos dans cette boîte, jamais d'image inventée.
- Mise à jour depuis la v1.2 : Claude crée les deux dossiers et les deux modèles s'ils manquent, sans toucher au reste.

## v1.2 (2026-12-07)

Connecteurs d'abord, une seule fenêtre pour les clés.

- Nouvel ordre : 1 Claude Desktop, 2 Tes outils, 3 Cerveau IA, 4 Connecteurs, 5 Clés (optionnelle), 6 Skills, 7 Vérification. Les fichiers de `etapes/` sont renumérotés.
- Nouvelle étape 2 « Tes outils » : un questionnaire court sur tes outils du quotidien. La liste est écrite dans `progression.md`, puis dans la section « Mes outils » de ton cerveau IA.
- L'étape 4 passe en premier sur les connecteurs officiels : pour chaque outil de ta liste, Claude cherche dans l'annuaire des connecteurs, te dit à quoi il servira pour toi, le branche et le teste par une lecture. Elle ajoute pour tout le monde GitHub, Vercel et Supabase (la stack pour faire un site) et l'extension Claude dans Chrome, avec un tableau « outil, à quoi ça sert, connecteur ou clé ».
- L'étape 5 (le coffre et les clés) devient optionnelle : seulement pour les outils sans connecteur. Tu colles toutes tes clés dans une seule fenêtre masquée, avec un champ par clé : `scripts/ajouter-cles.sh` (Mac) et `scripts/windows/ajouter-cles.ps1` (Windows). Les scripts à une seule clé restent pour les ajouts ponctuels. Sans clé à fournir, l'étape est ignorée.
- `verifier.sh` et `verifier.ps1` contrôlent aussi la liste d'outils du cerveau, ne demandent plus de clé, et testent seulement les clés présentes dans le coffre. Les connecteurs sont listés par Claude à l'étape 7.
- Pour mettre à jour depuis la 1.0 ou la 1.1 : écris « Mets à jour mon setup Offbound ». Claude renumérote ton `progression.md` et te propose l'étape 2.

## v1.1 (2026-12-07)

Compatible Windows.

- Le setup marche sur un ordinateur Mac ou Windows. Le prompt d'entrée et chaque étape donnent la commande des deux systèmes.
- Nouveaux scripts Windows : `scripts/windows/ajouter-cle.ps1` (saisie masquée de la clé, droits du coffre limités à ton compte) et `scripts/windows/verifier.ps1` (mêmes contrôles que `verifier.sh`).
- Claude détecte le système au démarrage, le note dans `progression.md` et utilise les commandes du bon système.
- Sur Windows, si Git manque, Claude guide l'installation de Git for Windows (avec ton accord) ou passe par le zip.
- Les trois skills et le modèle du cerveau IA parlent de « le dossier Cerveau-IA dans tes Documents », valable sur les deux systèmes.
- Pour mettre à jour : écris « Mets à jour mon setup Offbound ». Claude ajoute la ligne « Système » dans ton `progression.md`.

## v1.0 (2026-12-07)

Première version.

- Étape 1 : Claude Desktop, onglet Code, parler en objectif.
- Étape 2 : cerveau IA (dossier de mémoire persistante) et bloc dans `~/.claude/CLAUDE.md`.
- Étape 3 : coffre à clés et `scripts/ajouter-cle.sh` (saisie masquée).
- Étape 4 : clés Fathom, Cal.com, Notion, Lemlist, Stripe (lecture seule).
- Étape 5 : connecteurs Notion, Gmail, Google Agenda, Slack, Claude dans Chrome.
- Étape 6 : skills `questionne-moi`, `paperasse-france`, `memoire`, et création de ses propres skills.
- Étape 7 : `scripts/verifier.sh` et résumé final.
