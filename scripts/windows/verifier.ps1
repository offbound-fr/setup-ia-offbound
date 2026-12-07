# Vérifie l'installation du setup IA Offbound (Windows).
# Ne montre jamais une clé : seulement des noms et des codes de réponse.
# Les connecteurs ne se testent pas ici : Claude liste avec toi ceux testés à l'étape 4.
# Chaque point affiche OK ou À FAIRE. Le code de sortie est toujours 0.
# Usage : powershell -ExecutionPolicy Bypass -File scripts\windows\verifier.ps1
$ErrorActionPreference = 'Continue'
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch { }
try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch { }

$Profil = $env:USERPROFILE
$CoffreDir = Join-Path $Profil '.config\secrets'
$Coffre = Join-Path $CoffreDir 'api-keys.env'
$ClaudeMd = Join-Path $Profil '.claude\CLAUDE.md'
$SkillsDir = Join-Path $Profil '.claude\skills'

# Le dossier Documents peut être rangé dans OneDrive : on regarde les deux emplacements.
$Candidats = @()
try { $Candidats += [Environment]::GetFolderPath('MyDocuments') } catch { }
$Candidats += (Join-Path $Profil 'Documents')
$Cerveau = $null
foreach ($c in $Candidats) {
    if ($c -and (Test-Path -LiteralPath (Join-Path $c 'Cerveau-IA'))) { $Cerveau = Join-Path $c 'Cerveau-IA'; break }
}
if (-not $Cerveau) { $Cerveau = Join-Path (Join-Path $Profil 'Documents') 'Cerveau-IA' }

$script:AFaire = 0

function Ok($texte) { Write-Output ("OK       " + $texte) }
function AFaire($texte) { Write-Output ("À FAIRE  " + $texte); $script:AFaire++ }

function Lire-Cle($nom) {
    # Lit une clé dans le coffre. Ne l'affiche pas : la valeur va dans une variable.
    if (-not (Test-Path -LiteralPath $Coffre)) { return '' }
    try {
        foreach ($ligne in [System.IO.File]::ReadAllLines($Coffre)) {
            if ($ligne.StartsWith("$nom=", [System.StringComparison]::Ordinal)) {
                return $ligne.Substring($nom.Length + 1).Trim()
            }
        }
    } catch { }
    return ''
}

function Code-Http($type, $cle, $url, $extra) {
    # Renvoie seulement le code HTTP (000 si pas de réponse). La clé n'est jamais affichée.
    $entetes = @{}
    switch ($type) {
        'xapikey' { $entetes['X-Api-Key'] = $cle }
        'bearer' { $entetes['Authorization'] = "Bearer $cle" }
        'basic_vide_cle' {
            $octets = [System.Text.Encoding]::UTF8.GetBytes(":$cle")
            $entetes['Authorization'] = 'Basic ' + [Convert]::ToBase64String($octets)
        }
        'basic_cle_vide' {
            $octets = [System.Text.Encoding]::UTF8.GetBytes("${cle}:")
            $entetes['Authorization'] = 'Basic ' + [Convert]::ToBase64String($octets)
        }
        default { return '000' }
    }
    if ($extra) {
        $morceaux = $extra -split ':', 2
        $entetes[$morceaux[0].Trim()] = $morceaux[1].Trim()
    }
    try {
        $reponse = Invoke-WebRequest -Uri $url -Headers $entetes -Method Get -UseBasicParsing -TimeoutSec 15 -ErrorAction Stop
        return [string][int]$reponse.StatusCode
    } catch {
        try {
            if ($_.Exception.Response) { return [string][int]$_.Exception.Response.StatusCode }
        } catch { }
        return '000'
    }
}

function Tester-Cle($var, $outil, $type, $url, $extra, $requis) {
    $cle = Lire-Cle $var
    if (-not $cle) {
        if ($requis -eq 'oui') {
            AFaire "Clé $var absente ($outil). Ignore ce point si tu n'utilises pas $outil."
        } else {
            Ok "Clé $var non configurée ($outil, optionnel)"
        }
        return
    }
    $code = Code-Http $type $cle $url $extra
    $cle = $null
    if ($code -eq '200') {
        Ok "Clé $var acceptée par $outil (réponse $code)"
    } elseif ($code -eq '401' -or $code -eq '403') {
        AFaire "Clé $var refusée par $outil (réponse $code). Recrée la clé et relance ajouter-cles.ps1 (ou ajouter-cle.ps1 pour une seule clé)."
    } elseif ($code -eq '000') {
        AFaire "Clé $var non testée (pas de connexion à $outil). Vérifie ta connexion internet."
    } else {
        AFaire "Clé $var réponse inattendue de $outil ($code). Demande à Claude de regarder."
    }
}

function Acces-Restreint($chemin) {
    # Vrai si seul l'utilisateur courant (et le système, les administrateurs) a accès.
    $monSid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
    $permis = @($monSid, 'S-1-5-18', 'S-1-5-32-544')
    $acl = Get-Acl -LiteralPath $chemin
    foreach ($regle in $acl.Access) {
        if ($regle.AccessControlType -ne 'Allow') { continue }
        try {
            $sid = $regle.IdentityReference.Translate([System.Security.Principal.SecurityIdentifier]).Value
        } catch { return $false }
        if ($permis -notcontains $sid) { return $false }
    }
    return $true
}

Write-Output "Vérification du setup IA Offbound"
Write-Output "---------------------------------"

# 1. Application Claude (emplacement variable selon la version : on cherche à plusieurs endroits)
$AppTrouvee = $false
$Emplacements = @(
    (Join-Path $env:LOCALAPPDATA 'AnthropicClaude'),
    (Join-Path $env:LOCALAPPDATA 'Programs\Claude'),
    (Join-Path $env:LOCALAPPDATA 'Programs\Claude Desktop')
)
foreach ($e in $Emplacements) { if (Test-Path -LiteralPath $e) { $AppTrouvee = $true } }
if (-not $AppTrouvee) {
    $Menus = @(
        (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'),
        (Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs')
    )
    foreach ($m in $Menus) {
        if (Test-Path -LiteralPath $m) {
            $raccourci = Get-ChildItem -LiteralPath $m -Recurse -Filter 'Claude*.lnk' -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($raccourci) { $AppTrouvee = $true }
        }
    }
}
if (-not $AppTrouvee) {
    try {
        if (Get-AppxPackage -Name '*Claude*' -ErrorAction SilentlyContinue) { $AppTrouvee = $true }
    } catch { }
}
if ($AppTrouvee) {
    Ok "Application Claude présente"
} else {
    AFaire "Application Claude introuvable (télécharge-la sur claude.ai/download). Si tu me parles dans l'application, ignore ce point."
}

# 2. Cerveau IA
if (Test-Path -LiteralPath $Cerveau -PathType Container) {
    Ok "Dossier Cerveau-IA présent"
} else {
    AFaire "Dossier Documents\Cerveau-IA absent (étape 3)"
}
foreach ($f in @('AGENTS.md', 'CLAUDE.md', 'a-faire.md')) {
    if (Test-Path -LiteralPath (Join-Path $Cerveau $f) -PathType Leaf) {
        Ok "Cerveau-IA/$f présent"
    } else {
        AFaire "Cerveau-IA/$f absent (étape 3)"
    }
}
foreach ($d in @('memoire', 'journal', 'projets', 'ressources')) {
    if (Test-Path -LiteralPath (Join-Path $Cerveau $d) -PathType Container) {
        Ok "Cerveau-IA/$d/ présent"
    } else {
        AFaire "Cerveau-IA/$d/ absent (étape 3)"
    }
}

# 2 bis. Liste d'outils dans le cerveau (section « Mes outils », sans crochet restant)
$AgentsCerveau = Join-Path $Cerveau 'AGENTS.md'
if (Test-Path -LiteralPath $AgentsCerveau -PathType Leaf) {
    $Outils = @()
    $dedans = $false
    foreach ($ligne in [System.IO.File]::ReadAllLines($AgentsCerveau)) {
        if ($ligne -match '^## Mes outils') { $dedans = $true; continue }
        if ($ligne -match '^## ') { $dedans = $false }
        if ($dedans -and $ligne.Trim().Length -gt 0) { $Outils += $ligne }
    }
    if ($Outils.Count -eq 0) {
        AFaire "Section « Mes outils » vide dans Cerveau-IA/AGENTS.md (étapes 2 et 3)"
    } elseif (@($Outils | Where-Object { $_.Contains('[') }).Count -gt 0) {
        AFaire "Section « Mes outils » encore à compléter dans Cerveau-IA/AGENTS.md (étapes 2 et 3)"
    } else {
        Ok "Liste d'outils renseignée dans Cerveau-IA/AGENTS.md"
    }
}

# 3. Bloc dans .claude\CLAUDE.md
if ((Test-Path -LiteralPath $ClaudeMd) -and (Select-String -LiteralPath $ClaudeMd -SimpleMatch 'Cerveau IA' -CaseSensitive -Quiet)) {
    Ok "Bloc « Cerveau IA » présent dans .claude\CLAUDE.md"
} else {
    AFaire "Bloc « Cerveau IA » absent de .claude\CLAUDE.md (étape 3)"
}

# 4. Coffre à clés : facultatif. Sans clé à ranger (tout passe par des connecteurs), il n'y en a pas.
if (Test-Path -LiteralPath $Coffre -PathType Leaf) {
    if (Acces-Restreint $Coffre) {
        Ok "Coffre présent, accessible à toi seul"
    } else {
        AFaire "Coffre présent mais d'autres comptes y ont accès (reprends l'étape 5 pour restreindre les droits)"
    }
    if ((Test-Path -LiteralPath $CoffreDir) -and (Acces-Restreint $CoffreDir)) {
        Ok "Dossier du coffre accessible à toi seul"
    } else {
        AFaire "Dossier du coffre ouvert à d'autres comptes (reprends l'étape 5 pour restreindre les droits)"
    }
    if ((Test-Path -LiteralPath $ClaudeMd) -and (Select-String -LiteralPath $ClaudeMd -SimpleMatch 'coffre' -Quiet)) {
        Ok "Règle du coffre à clés présente dans .claude\CLAUDE.md"
    } else {
        AFaire "Règle du coffre à clés absente de .claude\CLAUDE.md (étape 5)"
    }
} else {
    Ok "Pas de coffre à clés : aucune clé à ranger (étape 5 ignorée)"
}

# 5. Clés présentes dans le coffre (noms seulement, un appel de test, code de réponse affiché)
if (Test-Path -LiteralPath $Coffre -PathType Leaf) {
    Tester-Cle 'FATHOM_API_KEY' 'Fathom' 'xapikey' 'https://api.fathom.ai/external/v1/meetings' '' 'non'
    Tester-Cle 'CALCOM_API_KEY' 'Cal.com' 'bearer' 'https://api.cal.com/v2/me' 'cal-api-version: 2024-08-13' 'non'
    Tester-Cle 'NOTION_API_KEY' 'Notion' 'bearer' 'https://api.notion.com/v1/users/me' 'Notion-Version: 2022-06-28' 'non'
    Tester-Cle 'LEMLIST_API_KEY' 'Lemlist' 'basic_vide_cle' 'https://api.lemlist.com/api/team' '' 'non'
    Tester-Cle 'STRIPE_RESTRICTED_KEY' 'Stripe' 'basic_cle_vide' 'https://api.stripe.com/v1/balance' '' 'non'
    # Les autres clés du coffre : le nom seulement, pas de test automatique
    $Connues = @('FATHOM_API_KEY', 'CALCOM_API_KEY', 'NOTION_API_KEY', 'LEMLIST_API_KEY', 'STRIPE_RESTRICTED_KEY')
    try {
        foreach ($ligne in [System.IO.File]::ReadAllLines($Coffre)) {
            if ($ligne -cmatch '^([A-Z][A-Z0-9_]*)=') {
                $nomCle = $Matches[1]
                if ($Connues -cnotcontains $nomCle) {
                    Ok "Clé $nomCle présente (pas de test automatique, Claude la teste avec toi)"
                }
            }
        }
    } catch { }
}

# 6. Skills installés
foreach ($s in @('questionne-moi', 'paperasse-france', 'memoire')) {
    if (Test-Path -LiteralPath (Join-Path (Join-Path $SkillsDir $s) 'SKILL.md') -PathType Leaf) {
        Ok "Skill $s installé"
    } else {
        AFaire "Skill $s absent de .claude\skills (étape 6)"
    }
}

Write-Output "---------------------------------"
if ($script:AFaire -eq 0) {
    Write-Output "Tout est en place."
} else {
    Write-Output "$($script:AFaire) point(s) à faire. Dis-le à Claude, il reprend là où ça manque."
}
exit 0
