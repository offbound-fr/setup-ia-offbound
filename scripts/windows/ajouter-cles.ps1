# Ajoute ou remplace plusieurs clés d'un coup dans le coffre (%USERPROFILE%\.config\secrets\api-keys.env).
# Usage : powershell -ExecutionPolicy Bypass -File scripts\windows\ajouter-cles.ps1 NOM1 "Libellé 1" NOM2 "Libellé 2" ...
# Une seule fenêtre, avec un champ masqué par clé. Un champ laissé vide = clé non modifiée.
# Les clés ne sont jamais affichées, jamais écrites dans le terminal, jamais loguées.
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Paires
)
$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch { }

function Echec($message, $code) {
    [Console]::Error.WriteLine($message)
    exit $code
}

if (-not $Paires -or ($Paires.Count % 2) -ne 0) {
    Echec 'Usage : ajouter-cles.ps1 NOM1 "Libellé 1" NOM2 "Libellé 2" ...' 2
}
if ($Paires.Count -gt 20) {
    Echec "Dix clés au maximum par fenêtre. Fais deux fois la commande." 2
}

$Noms = @()
$Libelles = @()
for ($i = 0; $i -lt $Paires.Count; $i += 2) {
    $Noms += $Paires[$i]
    $Libelles += $Paires[$i + 1]
}

# 1. Validation des noms (avant toute autre chose)
for ($i = 0; $i -lt $Noms.Count; $i++) {
    if ($Noms[$i] -cnotmatch '^[A-Z][A-Z0-9_]*\z') {
        Echec "Nom de clé refusé. Utilise des MAJUSCULES, des chiffres et des _ (exemple FATHOM_API_KEY)." 2
    }
    for ($j = 0; $j -lt $i; $j++) {
        if ($Noms[$j] -ceq $Noms[$i]) { Echec "Le nom $($Noms[$i]) est donné deux fois." 2 }
    }
}

$CoffreDir = Join-Path $env:USERPROFILE '.config\secrets'
$Coffre = Join-Path $CoffreDir 'api-keys.env'
$Sid = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value

function Restreindre($chemin, $droit) {
    # Retire les droits hérités et ne laisse l'accès qu'à l'utilisateur courant.
    & icacls.exe $chemin /inheritance:r /grant:r "*${Sid}:${droit}" | Out-Null
    if ($LASTEXITCODE -ne 0) { Echec "Impossible de restreindre les droits de $chemin." 6 }
}

# 2. Création du coffre avec les bons droits s'il manque
if (-not (Test-Path -LiteralPath $CoffreDir)) {
    New-Item -ItemType Directory -Path $CoffreDir -Force | Out-Null
}
Restreindre $CoffreDir '(OI)(CI)F'
if (-not (Test-Path -LiteralPath $Coffre)) {
    New-Item -ItemType File -Path $Coffre -Force | Out-Null
}
Restreindre $Coffre 'F'

# 3. Saisie masquée : une fenêtre avec un champ par clé, sinon une saisie masquée par clé dans le terminal
function Saisie-Fenetre($noms, $libelles) {
    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    $n = $noms.Count
    $hauteurLigne = 52
    $hauteurListe = [Math]::Min($n * $hauteurLigne, 420)

    $form = New-Object System.Windows.Forms.Form
    $form.Text = 'Coffre à clés Offbound'
    $form.StartPosition = 'CenterScreen'
    $form.FormBorderStyle = 'FixedDialog'
    $form.MaximizeBox = $false
    $form.MinimizeBox = $false
    $form.TopMost = $true
    $form.ClientSize = New-Object System.Drawing.Size(460, (70 + $hauteurListe + 50))

    $intro = New-Object System.Windows.Forms.Label
    $intro.Text = "Colle chaque clé dans son champ. Elles ne seront pas affichées. Un champ laissé vide ne change rien."
    $intro.Location = New-Object System.Drawing.Point(15, 12)
    $intro.Size = New-Object System.Drawing.Size(430, 40)
    $form.Controls.Add($intro)

    $panneau = New-Object System.Windows.Forms.Panel
    $panneau.Location = New-Object System.Drawing.Point(15, 60)
    $panneau.Size = New-Object System.Drawing.Size(435, $hauteurListe)
    $panneau.AutoScroll = $true
    $form.Controls.Add($panneau)

    $champs = @()
    for ($i = 0; $i -lt $n; $i++) {
        $y = $i * $hauteurLigne
        $etiquette = New-Object System.Windows.Forms.Label
        $etiquette.Text = "$($libelles[$i]) ($($noms[$i]))"
        $etiquette.Location = New-Object System.Drawing.Point(0, $y)
        $etiquette.Size = New-Object System.Drawing.Size(410, 20)
        $panneau.Controls.Add($etiquette)

        $champ = New-Object System.Windows.Forms.TextBox
        $champ.UseSystemPasswordChar = $true
        $champ.Location = New-Object System.Drawing.Point(0, ($y + 22))
        $champ.Size = New-Object System.Drawing.Size(410, 24)
        $panneau.Controls.Add($champ)
        $champs += $champ
    }

    $yBoutons = 70 + $hauteurListe + 8
    $ok = New-Object System.Windows.Forms.Button
    $ok.Text = 'Enregistrer'
    $ok.Location = New-Object System.Drawing.Point(255, $yBoutons)
    $ok.Size = New-Object System.Drawing.Size(95, 28)
    $ok.DialogResult = [System.Windows.Forms.DialogResult]::OK
    $form.Controls.Add($ok)
    $form.AcceptButton = $ok

    $annuler = New-Object System.Windows.Forms.Button
    $annuler.Text = 'Annuler'
    $annuler.Location = New-Object System.Drawing.Point(355, $yBoutons)
    $annuler.Size = New-Object System.Drawing.Size(90, 28)
    $annuler.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
    $form.Controls.Add($annuler)
    $form.CancelButton = $annuler

    $form.ActiveControl = $champs[0]
    $form.Add_Shown({ param($expediteur, $evenement) $expediteur.Activate() })
    $resultat = $form.ShowDialog()
    $valeurs = @()
    foreach ($c in $champs) { $valeurs += $c.Text }
    foreach ($c in $champs) { $c.Text = '' }
    $form.Dispose()
    if ($resultat -ne [System.Windows.Forms.DialogResult]::OK) { return $null }
    return , $valeurs
}

function Saisie-Terminal($noms, $libelles) {
    $valeurs = @()
    for ($i = 0; $i -lt $noms.Count; $i++) {
        $secure = Read-Host -Prompt "Colle ici la clé pour $($libelles[$i]) ($($noms[$i])), ou Entrée pour passer" -AsSecureString
        $bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
        try { $valeurs += [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr) }
        finally { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }
    }
    return , $valeurs
}

$Valeurs = $null
$SaisieFaite = $false
if ([Environment]::UserInteractive) {
    try {
        $Valeurs = Saisie-Fenetre $Noms $Libelles
        $SaisieFaite = $true
    } catch {
        $SaisieFaite = $false
    }
}
if (-not $SaisieFaite) {
    try {
        $Valeurs = Saisie-Terminal $Noms $Libelles
        $SaisieFaite = $true
    } catch {
        Echec "Impossible d'ouvrir une zone de saisie masquée. Rien n'a été enregistré." 3
    }
}
if ($null -eq $Valeurs) { Echec "Saisie annulée. Rien n'a été enregistré." 4 }

# 4. Nettoyage (espaces en début et fin) puis écriture : on retire l'ancienne ligne, on ajoute la nouvelle
$Utf8SansBom = New-Object System.Text.UTF8Encoding($false)
$Lignes = @()
if (Test-Path -LiteralPath $Coffre) {
    $Lignes = @([System.IO.File]::ReadAllLines($Coffre, $Utf8SansBom))
}
$Enregistres = @()
$Vides = @()
for ($i = 0; $i -lt $Noms.Count; $i++) {
    $valeur = ([string]$Valeurs[$i]).Trim()
    if ($valeur.Length -eq 0) { $Vides += $Noms[$i]; continue }
    $nom = $Noms[$i]
    $Lignes = @($Lignes | Where-Object { -not $_.StartsWith("$nom=", [System.StringComparison]::Ordinal) })
    $Lignes += "$nom=$valeur"
    $Enregistres += "$nom ($($valeur.Length) caractères)"
    $valeur = $null
}
$Valeurs = $null

if ($Enregistres.Count -eq 0) { Echec "Tous les champs sont vides. Rien n'a été enregistré." 5 }

$Tmp = Join-Path $CoffreDir ('.api-keys.' + [guid]::NewGuid().ToString('N') + '.tmp')
try {
    [System.IO.File]::WriteAllText($Tmp, (($Lignes -join "`n") + "`n"), $Utf8SansBom)
    Restreindre $Tmp 'F'
    Move-Item -LiteralPath $Tmp -Destination $Coffre -Force
} finally {
    if (Test-Path -LiteralPath $Tmp) { Remove-Item -LiteralPath $Tmp -Force }
}
Restreindre $Coffre 'F'
$Lignes = $null

Write-Output ("clés enregistrées : " + ($Enregistres -join ', '))
if ($Vides.Count -gt 0) {
    Write-Output ("laissées vides, non modifiées : " + ($Vides -join ', '))
}
exit 0
