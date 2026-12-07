#!/usr/bin/env bash
# Ajoute ou remplace plusieurs clés d'un coup dans le coffre (~/.config/secrets/api-keys.env).
# Usage : bash scripts/ajouter-cles.sh NOM1 "Libellé 1" NOM2 "Libellé 2" ...
# Une seule fenêtre macOS, avec un champ masqué par clé. Un champ laissé vide = clé non modifiée.
# Les clés ne sont jamais affichées, jamais écrites dans le terminal, jamais loguées.
set -euo pipefail

if [[ $# -lt 2 || $(( $# % 2 )) -ne 0 ]]; then
  echo "Usage : ajouter-cles.sh NOM1 \"Libellé 1\" NOM2 \"Libellé 2\" ..." >&2
  exit 2
fi
if [[ $# -gt 20 ]]; then
  echo "Dix clés au maximum par fenêtre. Fais deux fois la commande." >&2
  exit 2
fi

NOMS=()
LIBELLES=()
while [[ $# -gt 0 ]]; do
  NOMS+=("$1")
  LIBELLES+=("$2")
  shift 2
done

# 1. Validation des noms (avant toute autre chose)
for i in "${!NOMS[@]}"; do
  if [[ ! "${NOMS[$i]}" =~ ^[A-Z][A-Z0-9_]*$ ]]; then
    echo "Nom de clé refusé. Utilise des MAJUSCULES, des chiffres et des _ (exemple FATHOM_API_KEY)." >&2
    exit 2
  fi
  for j in "${!NOMS[@]}"; do
    if [[ "$j" -lt "$i" && "${NOMS[$j]}" == "${NOMS[$i]}" ]]; then
      echo "Le nom ${NOMS[$i]} est donné deux fois." >&2
      exit 2
    fi
  done
done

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

# 3. Une fenêtre macOS avec un champ masqué par clé (JXA, la version JavaScript d'osascript)
if ! command -v osascript >/dev/null 2>&1; then
  echo "osascript est introuvable. Ce script fonctionne seulement sur Mac. Sur Windows, utilise scripts/windows/ajouter-cles.ps1." >&2
  exit 3
fi

ARGS=()
for i in "${!NOMS[@]}"; do
  ARGS+=("${NOMS[$i]}" "${LIBELLES[$i]}")
done

# La saisie revient sur la sortie standard, une ligne par clé, dans l'ordre (ligne vide = champ vide).
if ! SAISIE="$(osascript -l JavaScript - "${ARGS[@]}" 2>/dev/null <<'JXA'
ObjC.import('Cocoa');

function menuEdition(app) {
  // Sans menu "Édition", Cmd+V ne colle rien dans une fenêtre lancée depuis un script.
  const barre = $.NSMenu.alloc.init;
  const itemApp = $.NSMenuItem.alloc.init;
  barre.addItem(itemApp);
  const menu = $.NSMenu.alloc.initWithTitle($('Édition'));
  menu.addItemWithTitleActionKeyEquivalent($('Couper'), 'cut:', $('x'));
  menu.addItemWithTitleActionKeyEquivalent($('Copier'), 'copy:', $('c'));
  menu.addItemWithTitleActionKeyEquivalent($('Coller'), 'paste:', $('v'));
  menu.addItemWithTitleActionKeyEquivalent($('Tout sélectionner'), 'selectAll:', $('a'));
  const itemEdition = $.NSMenuItem.alloc.init;
  itemEdition.submenu = menu;
  barre.addItem(itemEdition);
  app.mainMenu = barre;
}

function run(argv) {
  const n = argv.length / 2;
  const app = $.NSApplication.sharedApplication;
  app.setActivationPolicy($.NSApplicationActivationPolicyRegular);
  menuEdition(app);

  const largeur = 400;
  const hauteurLigne = 52;
  const vue = $.NSView.alloc.initWithFrame($.NSMakeRect(0, 0, largeur, n * hauteurLigne));
  const champs = [];
  for (let i = 0; i < n; i++) {
    const nom = argv[2 * i];
    const libelle = argv[2 * i + 1];
    const y = (n - 1 - i) * hauteurLigne;
    const etiquette = $.NSTextField.alloc.initWithFrame($.NSMakeRect(0, y + 28, largeur, 18));
    etiquette.stringValue = $(libelle + ' (' + nom + ')');
    etiquette.bezeled = false;
    etiquette.drawsBackground = false;
    etiquette.editable = false;
    etiquette.selectable = false;
    const champ = $.NSSecureTextField.alloc.initWithFrame($.NSMakeRect(0, y, largeur, 24));
    vue.addSubview(etiquette);
    vue.addSubview(champ);
    champs.push(champ);
  }
  for (let i = 0; i < n; i++) {
    champs[i].nextKeyView = champs[(i + 1) % n];
  }

  const alerte = $.NSAlert.alloc.init;
  alerte.messageText = $('Coffre à clés Offbound');
  alerte.informativeText = $('Colle chaque clé dans son champ. Elles ne seront pas affichées. Un champ laissé vide ne change rien.');
  alerte.addButtonWithTitle($('Enregistrer'));
  alerte.addButtonWithTitle($('Annuler'));
  alerte.accessoryView = vue;
  alerte.window.initialFirstResponder = champs[0];
  alerte.window.level = 3; // reste au-dessus du navigateur pour pouvoir copier les clés une par une
  app.activateIgnoringOtherApps(true);

  const reponse = alerte.runModal;
  if (Number(reponse) !== 1000) {
    throw new Error('annule');
  }
  let sortie = '';
  for (let i = 0; i < n; i++) {
    sortie += ObjC.unwrap(champs[i].stringValue) + '\n';
  }
  $.NSFileHandle.fileHandleWithStandardOutput.writeData($(sortie).dataUsingEncoding($.NSUTF8StringEncoding));
}
JXA
)"; then
  echo "Saisie annulée. Rien n'a été enregistré." >&2
  exit 4
fi

# 4. Lecture de la saisie, nettoyage (espaces en début et fin) et écriture
TMP="$(mktemp "$COFFRE_DIR/.api-keys.XXXXXX")"
trap 'rm -f "$TMP" "$TMP.nouveau"' EXIT
chmod 600 "$TMP"
cp "$COFFRE" "$TMP"

ENREGISTRES=()
VIDES=()
i=0
while IFS= read -r VALEUR && [[ $i -lt ${#NOMS[@]} ]]; do
  NOM="${NOMS[$i]}"
  i=$((i + 1))
  VALEUR="${VALEUR#"${VALEUR%%[![:space:]]*}"}"
  VALEUR="${VALEUR%"${VALEUR##*[![:space:]]}"}"
  if [[ -z "$VALEUR" ]]; then
    VIDES+=("$NOM")
    continue
  fi
  # On retire l'ancienne ligne, puis on ajoute la nouvelle
  { grep -v "^${NOM}=" "$TMP" || true; } > "$TMP.nouveau"
  printf '%s=%s\n' "$NOM" "$VALEUR" >> "$TMP.nouveau"
  mv "$TMP.nouveau" "$TMP"
  chmod 600 "$TMP"
  ENREGISTRES+=("${NOM} (${#VALEUR} caractères)")
  VALEUR=""
done <<< "$SAISIE"
SAISIE=""
# Les champs vides en fin de liste n'ont pas de ligne dans la saisie : on les compte aussi
while [[ $i -lt ${#NOMS[@]} ]]; do
  VIDES+=("${NOMS[$i]}")
  i=$((i + 1))
done

if [[ ${#ENREGISTRES[@]} -eq 0 ]]; then
  echo "Tous les champs sont vides. Rien n'a été enregistré." >&2
  exit 5
fi

mv "$TMP" "$COFFRE"
chmod 600 "$COFFRE"
trap - EXIT

LISTE="$(printf '%s, ' "${ENREGISTRES[@]}")"
echo "clés enregistrées : ${LISTE%, }"
if [[ ${#VIDES[@]} -gt 0 ]]; then
  VIDES_LISTE="$(printf '%s, ' "${VIDES[@]}")"
  echo "laissées vides, non modifiées : ${VIDES_LISTE%, }"
fi
