# Changelog

Chaque version dit ce qui change. Quand le client met à jour son setup, Claude lit ce fichier et guide sur les étapes nouvelles ou modifiées.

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
