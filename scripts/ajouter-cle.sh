#!/usr/bin/env bash
# Ajoute ou remplace une clé dans le coffre (~/.config/secrets/api-keys.env).
# Usage : scripts/ajouter-cle.sh NOM_DE_LA_CLE "Libellé affiché dans la fenêtre"
# La clé est saisie dans une fenêtre macOS masquée. Elle n'est jamais affichée,
# jamais écrite dans le terminal, jamais loguée.
set -euo pipefail

NOM="${1:-}"
LIBELLE="${2:-$NOM}"

# 1. Validation du nom (avant toute autre chose)
if [[ ! "$NOM" =~ ^[A-Z][A-Z0-9_]*$ ]]; then
  echo "Nom de clé refusé. Utilise des MAJUSCULES, des chiffres et des _ (exemple FATHOM_API_KEY)." >&2
  exit 2
fi

COFFRE_DIR="$HOME/.config/secrets"
COFFRE="$COFFRE_DIR/api-keys.env"

# 2. Création du coffre avec les bons droits s'il manque
umask 077
mkdir -p "$COFFRE_DIR"
chmod 700 "$COFFRE_DIR"
if [[ ! -f "$COFFRE" ]]; then
  : > "$COFFRE"
fi
chmod 600 "$COFFRE"

# 3. Fenêtre macOS à saisie masquée
if ! command -v osascript >/dev/null 2>&1; then
  echo "osascript est introuvable. Ce script fonctionne seulement sur Mac. Sur Windows, utilise scripts/windows/ajouter-cle.ps1." >&2
  exit 3
fi

if ! VALEUR="$(osascript - "$LIBELLE" "$NOM" <<'APPLESCRIPT'
on run argv
  set libelle to item 1 of argv
  set nom to item 2 of argv
  set reponse to display dialog ("Colle ici la clé pour " & libelle & " (" & nom & "). Elle ne sera pas affichée.") default answer "" with hidden answer with title "Coffre à clés Offbound" buttons {"Annuler", "Enregistrer"} default button "Enregistrer"
  return text returned of reponse
end run
APPLESCRIPT
)"; then
  echo "Saisie annulée. Rien n'a été enregistré." >&2
  exit 4
fi

# 4. Nettoyage : espaces et retours à la ligne en début et fin
VALEUR="${VALEUR#"${VALEUR%%[![:space:]]*}"}"
VALEUR="${VALEUR%"${VALEUR##*[![:space:]]}"}"

if [[ -z "$VALEUR" ]]; then
  echo "La saisie est vide. Rien n'a été enregistré." >&2
  exit 5
fi

# 5. Écriture : on retire l'ancienne ligne, puis on ajoute la nouvelle
TMP="$(mktemp "$COFFRE_DIR/.api-keys.XXXXXX")"
trap 'rm -f "$TMP"' EXIT
chmod 600 "$TMP"
{ grep -v "^${NOM}=" "$COFFRE" || true; } > "$TMP"
printf '%s=%s\n' "$NOM" "$VALEUR" >> "$TMP"
mv "$TMP" "$COFFRE"
chmod 600 "$COFFRE"
trap - EXIT

echo "clé ${NOM} enregistrée (${#VALEUR} caractères)"
