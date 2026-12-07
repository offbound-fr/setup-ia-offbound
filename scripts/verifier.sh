#!/usr/bin/env bash
# Vérifie l'installation du setup IA Offbound.
# Ne montre jamais une clé : seulement des noms et des codes de réponse.
# Chaque point affiche OK ou À FAIRE.
# Les connecteurs ne se testent pas ici : Claude liste avec toi ceux testés à l'étape 4.
set -uo pipefail

COFFRE_DIR="$HOME/.config/secrets"
COFFRE="$COFFRE_DIR/api-keys.env"
CERVEAU="$HOME/Documents/Cerveau-IA"
CLAUDE_MD="$HOME/.claude/CLAUDE.md"
SKILLS_DIR="$HOME/.claude/skills"

A_FAIRE=0

ok()     { printf 'OK       %s\n' "$1"; }
afaire() { printf 'À FAIRE  %s\n' "$1"; A_FAIRE=$((A_FAIRE + 1)); }

droits() {
  # Droits d'un fichier ou dossier (macOS puis Linux)
  stat -f '%Lp' "$1" 2>/dev/null || stat -c '%a' "$1" 2>/dev/null || echo "?"
}

lire_cle() {
  # Lit une clé dans le coffre. Ne l'affiche pas : la valeur va dans une variable.
  grep "^$1=" "$COFFRE" 2>/dev/null | head -n 1 | cut -d= -f2-
}

echapper() {
  # Prépare une valeur pour un fichier de config curl (guillemets et antislash)
  local v="$1"
  v="${v//\\/\\\\}"
  v="${v//\"/\\\"}"
  printf '%s' "$v"
}

code_http() {
  # code_http TYPE CLE URL [en-tête supplémentaire]
  # La clé passe par l'entrée standard de curl (option -K -) : elle n'apparaît pas dans ps.
  local type="$1" cle url="$3" extra="${4:-}" cfg
  cle="$(echapper "$2")"
  case "$type" in
    xapikey) cfg="header = \"X-Api-Key: ${cle}\"" ;;
    bearer)  cfg="header = \"Authorization: Bearer ${cle}\"" ;;
    basic_vide_cle) cfg="user = \":${cle}\"" ;;
    basic_cle_vide) cfg="user = \"${cle}:\"" ;;
    *) echo "000"; return ;;
  esac
  if [[ -n "$extra" ]]; then
    cfg="${cfg}"$'\n'"header = \"${extra}\""
  fi
  printf '%s\n' "$cfg" | curl -s -o /dev/null -w '%{http_code}' --max-time 15 -K - "$url" 2>/dev/null || echo "000"
}

tester_cle() {
  # tester_cle NOM_VARIABLE "Nom de l'outil" TYPE URL [en-tête] [obligatoire_si_utilise]
  local var="$1" outil="$2" type="$3" url="$4" extra="${5:-}" requis="${6:-non}" cle code
  cle="$(lire_cle "$var")"
  if [[ -z "$cle" ]]; then
    if [[ "$requis" == "oui" ]]; then
      afaire "Clé ${var} absente (${outil}). Ignore ce point si tu n'utilises pas ${outil}."
    else
      ok "Clé ${var} non configurée (${outil}, optionnel)"
    fi
    return
  fi
  code="$(code_http "$type" "$cle" "$url" "$extra")"
  cle=""
  if [[ "$code" == "200" ]]; then
    ok "Clé ${var} acceptée par ${outil} (réponse ${code})"
  elif [[ "$code" == "401" || "$code" == "403" ]]; then
    afaire "Clé ${var} refusée par ${outil} (réponse ${code}). Recrée la clé et relance ajouter-cles.sh (ou ajouter-cle.sh pour une seule clé)."
  elif [[ "$code" == "000" ]]; then
    afaire "Clé ${var} non testée (pas de connexion à ${outil}). Vérifie ta connexion internet."
  else
    afaire "Clé ${var} réponse inattendue de ${outil} (${code}). Demande à Claude de regarder."
  fi
}

echo "Vérification du setup IA Offbound"
echo "---------------------------------"

# 1. Application Claude
if [[ -d "/Applications/Claude.app" || -d "$HOME/Applications/Claude.app" ]]; then
  ok "Application Claude présente"
else
  afaire "Application Claude introuvable (télécharge-la sur claude.ai/download)"
fi

# 2. Cerveau IA
if [[ -d "$CERVEAU" ]]; then
  ok "Dossier Cerveau-IA présent"
else
  afaire "Dossier ~/Documents/Cerveau-IA absent (étape 3)"
fi
for f in AGENTS.md CLAUDE.md a-faire.md; do
  if [[ -f "$CERVEAU/$f" ]]; then
    ok "Cerveau-IA/$f présent"
  else
    afaire "Cerveau-IA/$f absent (étape 3)"
  fi
done
for d in memoire journal projets ressources; do
  if [[ -d "$CERVEAU/$d" ]]; then
    ok "Cerveau-IA/$d/ présent"
  else
    afaire "Cerveau-IA/$d/ absent (étape 3)"
  fi
done

# 2 bis. Liste d'outils dans le cerveau (section « Mes outils », sans crochet restant)
if [[ -f "$CERVEAU/AGENTS.md" ]]; then
  OUTILS="$(awk '/^## Mes outils/{f=1;next} /^## /{f=0} f && NF' "$CERVEAU/AGENTS.md")"
  if [[ -z "$OUTILS" ]]; then
    afaire "Section « Mes outils » vide dans Cerveau-IA/AGENTS.md (étapes 2 et 3)"
  elif grep -q '\[' <<<"$OUTILS"; then
    afaire "Section « Mes outils » encore à compléter dans Cerveau-IA/AGENTS.md (étapes 2 et 3)"
  else
    ok "Liste d'outils renseignée dans Cerveau-IA/AGENTS.md"
  fi
fi

# 3. Bloc dans ~/.claude/CLAUDE.md
if [[ -f "$CLAUDE_MD" ]] && grep -q "Cerveau IA" "$CLAUDE_MD" 2>/dev/null; then
  ok "Bloc « Cerveau IA » présent dans ~/.claude/CLAUDE.md"
else
  afaire "Bloc « Cerveau IA » absent de ~/.claude/CLAUDE.md (étape 3)"
fi

# 4. Coffre à clés : facultatif. Sans clé à ranger (tout passe par des connecteurs), il n'y en a pas.
if [[ -f "$COFFRE" ]]; then
  if [[ "$(droits "$COFFRE")" == "600" ]]; then
    ok "Coffre présent, droits 600"
  else
    afaire "Coffre présent mais droits $(droits "$COFFRE") au lieu de 600 (chmod 600 ~/.config/secrets/api-keys.env)"
  fi
  if [[ "$(droits "$COFFRE_DIR")" == "700" ]]; then
    ok "Dossier du coffre en droits 700"
  else
    afaire "Dossier du coffre en droits $(droits "$COFFRE_DIR") au lieu de 700 (chmod 700 ~/.config/secrets)"
  fi
  if [[ -f "$CLAUDE_MD" ]] && grep -qi "coffre" "$CLAUDE_MD" 2>/dev/null; then
    ok "Règle du coffre à clés présente dans ~/.claude/CLAUDE.md"
  else
    afaire "Règle du coffre à clés absente de ~/.claude/CLAUDE.md (étape 5)"
  fi
else
  ok "Pas de coffre à clés : aucune clé à ranger (étape 5 ignorée)"
fi

# 5. Clés présentes dans le coffre (noms seulement, un appel de test, code de réponse affiché)
if [[ -f "$COFFRE" ]]; then
  tester_cle FATHOM_API_KEY  "Fathom"  xapikey "https://api.fathom.ai/external/v1/meetings" "" non
  tester_cle CALCOM_API_KEY  "Cal.com" bearer  "https://api.cal.com/v2/me" "cal-api-version: 2024-08-13" non
  tester_cle NOTION_API_KEY  "Notion"  bearer  "https://api.notion.com/v1/users/me" "Notion-Version: 2022-06-28" non
  tester_cle LEMLIST_API_KEY "Lemlist" basic_vide_cle "https://api.lemlist.com/api/team" "" non
  tester_cle STRIPE_RESTRICTED_KEY "Stripe" basic_cle_vide "https://api.stripe.com/v1/balance" "" non
  # Les autres clés du coffre : le nom seulement, pas de test automatique
  while IFS= read -r AUTRE; do
    case "$AUTRE" in
      FATHOM_API_KEY|CALCOM_API_KEY|NOTION_API_KEY|LEMLIST_API_KEY|STRIPE_RESTRICTED_KEY) ;;
      *) ok "Clé ${AUTRE} présente (pas de test automatique, Claude la teste avec toi)" ;;
    esac
  done < <(grep -E '^[A-Z][A-Z0-9_]*=' "$COFFRE" 2>/dev/null | cut -d= -f1)
fi

# 6. Skills installés
for s in questionne-moi paperasse-france memoire; do
  if [[ -f "$SKILLS_DIR/$s/SKILL.md" ]]; then
    ok "Skill $s installé"
  else
    afaire "Skill $s absent de ~/.claude/skills (étape 6)"
  fi
done

echo "---------------------------------"
if [[ "$A_FAIRE" -eq 0 ]]; then
  echo "Tout est en place."
else
  echo "${A_FAIRE} point(s) à faire. Dis-le à Claude, il reprend là où ça manque."
fi
exit 0
