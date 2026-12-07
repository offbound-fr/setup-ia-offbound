# Ajoute ou remplace une clé dans le coffre (%USERPROFILE%\.config\secrets\api-keys.env).
# Usage : powershell -ExecutionPolicy Bypass -File scripts\windows\ajouter-cle.ps1 NOM_DE_LA_CLE "Libellé affiché dans la fenêtre"
# La clé est saisie dans une fenêtre masquée (ou, à défaut, dans le terminal avec saisie masquée).
# Elle n'est jamais affichée, jamais écrite dans le terminal, jamais loguée.
param(
    [string]$Nom = "",
    [string]$Libelle = ""
)
$ErrorActionPreference = 'Stop'
if (-not $Libelle) { $Libelle = $Nom }

try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch { }

function Echec($message, $code) {
    [Console]::Error.WriteLine($message)
    exit $code
}

# 1. Validation du nom (avant toute autre chose)
if ($Nom -cnotmatch '^[A-Z][A-Z0-9_]*\z') {
    Echec "Nom de clé refusé. Utilise des MAJUSCULES, des chiffres et des _ (exemple FATHOM_API_KEY)." 2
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

# 3. Saisie masquée : fenêtre Windows si possible, sinon saisie masquée dans le terminal
function Saisie-Fenetre($libelle, $nom) {
    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    $form = New-Object System.Windows.Forms.Form
    $form.Text = 'Coffre à clés Offbound'
    $form.StartPosition = 'CenterScreen'
    $form.FormBorderStyle = 'FixedDialog'
    $form.MaximizeBox = $false
    $form.MinimizeBox = $false
    $form.TopMost = $true
    $form.ClientSize = New-Object System.Drawing.Size(420, 140)

    $label = New-Object System.Windows.Forms.Label
    $label.Text = "Colle ici la clé pour $libelle ($nom). Elle ne sera pas affichée."
    $label.Location = New-Object System.Drawing.Point(15, 15)
    $label.Size = New-Object System.Drawing.Size(390, 40)
    $form.Controls.Add($label)

    $champ = New-Object System.Windows.Forms.TextBox
    $champ.UseSystemPasswordChar = $true
    $champ.Location = New-Object System.Drawing.Point(15, 60)
    $champ.Size = New-Object System.Drawing.Size(390, 24)
    $form.Controls.Add($champ)

    $ok = New-Object System.Windows.Forms.Button
    $ok.Text = 'Enregistrer'
    $ok.Location = New-Object System.Drawing.Point(215, 100)
    $ok.Size = New-Object System.Drawing.Size(95, 28)
    $ok.DialogResult = [System.Windows.Forms.DialogResult]::OK
    $form.Controls.Add($ok)
    $form.AcceptButton = $ok

    $annuler = New-Object System.Windows.Forms.Button
    $annuler.Text = 'Annuler'
    $annuler.Location = New-Object System.Drawing.Point(315, 100)
    $annuler.Size = New-Object System.Drawing.Size(90, 28)
    $annuler.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
    $form.Controls.Add($annuler)
    $form.CancelButton = $annuler

    $form.ActiveControl = $champ
    $form.Add_Shown({ param($expediteur, $evenement) $expediteur.Activate() })
    $resultat = $form.ShowDialog()
    $saisie = $null
    if ($resultat -eq [System.Windows.Forms.DialogResult]::OK) { $saisie = $champ.Text }
    $champ.Text = ''
    $form.Dispose()
    return $saisie
}

function Saisie-Terminal($libelle, $nom) {
    $secure = Read-Host -Prompt "Colle ici la clé pour $libelle ($nom). Elle ne sera pas affichée" -AsSecureString
    $bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
    try { return [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr) }
    finally { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }
}

$Valeur = $null
$FenetreOk = $false
if ([Environment]::UserInteractive) {
    try {
        $Valeur = Saisie-Fenetre $Libelle $Nom
        $FenetreOk = $true
    } catch {
        $FenetreOk = $false
    }
}
if (-not $FenetreOk) {
    try {
        $Valeur = Saisie-Terminal $Libelle $Nom
        $FenetreOk = $true
    } catch {
        Echec "Impossible d'ouvrir une zone de saisie masquée. Rien n'a été enregistré." 3
    }
}
if ($null -eq $Valeur) { Echec "Saisie annulée. Rien n'a été enregistré." 4 }

# 4. Nettoyage : espaces et retours à la ligne en début et fin
$Valeur = $Valeur.Trim()
if ($Valeur.Length -eq 0) { Echec "La saisie est vide. Rien n'a été enregistré." 5 }

# 5. Écriture : on retire l'ancienne ligne, puis on ajoute la nouvelle
$Utf8SansBom = New-Object System.Text.UTF8Encoding($false)
$Lignes = @()
if (Test-Path -LiteralPath $Coffre) {
    $Lignes = @([System.IO.File]::ReadAllLines($Coffre, $Utf8SansBom) | Where-Object { -not $_.StartsWith("$Nom=", [System.StringComparison]::Ordinal) })
}
$Lignes += "$Nom=$Valeur"
$Tmp = Join-Path $CoffreDir ('.api-keys.' + [guid]::NewGuid().ToString('N') + '.tmp')
try {
    [System.IO.File]::WriteAllText($Tmp, (($Lignes -join "`n") + "`n"), $Utf8SansBom)
    Restreindre $Tmp 'F'
    Move-Item -LiteralPath $Tmp -Destination $Coffre -Force
} finally {
    if (Test-Path -LiteralPath $Tmp) { Remove-Item -LiteralPath $Tmp -Force }
}
Restreindre $Coffre 'F'

$Longueur = $Valeur.Length
$Valeur = $null
$Lignes = $null
Write-Output "clé $Nom enregistrée ($Longueur caractères)"
exit 0
