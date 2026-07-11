# =============================================================
#  Mysteria Ingenium - Telechargement des assets (a lancer 1x)
#  Clic droit sur ce fichier > "Executer avec PowerShell"
# =============================================================

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

$dirs = @("assets\img", "assets\audio", "assets\fonts")
foreach ($d in $dirs) {
    $p = Join-Path $root $d
    if (-not (Test-Path $p)) { New-Item -ItemType Directory -Path $p -Force | Out-Null }
}

$site = "https://www.mysteria-ingenium.fr/wp-content/uploads"

# --- Images : url distante  =>  fichier local ---
$images = [ordered]@{
    "$site/2025/01/fond-header-footer-tentacle-1.png"      = "assets\img\header-tentacle.png"
    "$site/2025/02/fond-footer-footer-tentacle-BLACK.png"  = "assets\img\footer-tentacle.png"
    "$site/2025/01/fond-scaled.jpeg"                       = "assets\img\hero-bg.jpeg"
    "$site/2025/01/LOGO_entier.png"                        = "assets\img\logo.png"
    "$site/2025/02/logo-footerW.png"                       = "assets\img\logo-footer.png"
    "$site/2025/02/affaire-clasees-mini.png"               = "assets\img\card-structure.png"
    "$site/2025/02/affaire-clasees-mini2.png.png"          = "assets\img\card-affaires.png"
    "$site/2025/02/clients-mini.png"                       = "assets\img\card-offres.png"
    "$site/2025/02/ccontactcolor.png"                      = "assets\img\card-contact.png"
    "$site/2025/03/icone-journal.png"                      = "assets\img\icone-journal.png"
    "$site/2026/07/journal-mysteria.png"                   = "assets\img\journal.png"
    "$site/2025/03/paper.mp3"                              = "assets\audio\paper.mp3"
}

# --- Polices (Google Fonts, sous-ensemble latin) ---
$fonts = [ordered]@{
    "https://fonts.gstatic.com/s/cinzel/v26/8vIJ7ww63mVu7gt79mT7.woff2"          = "assets\fonts\cinzel.woff2"
    "https://fonts.gstatic.com/s/aboreto/v2/5DCXAKLhwDDQ4N8bpKPUAg.woff2"        = "assets\fonts\aboreto.woff2"
    "https://fonts.gstatic.com/s/almarai/v19/tsstApxBaigK_hnnQ12Fow.woff2"       = "assets\fonts\almarai-400.woff2"
    "https://fonts.gstatic.com/s/almarai/v19/tssoApxBaigK_hnnS-agtn-Wow.woff2"   = "assets\fonts\almarai-700.woff2"
}

function Get-Asset($url, $rel) {
    $dest = Join-Path $root $rel
    try {
        Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
        $kb = [math]::Round((Get-Item $dest).Length / 1KB)
        Write-Host ("  OK   {0}  ({1} Ko)" -f $rel, $kb) -ForegroundColor Green
    } catch {
        Write-Host ("  FAIL {0}  <- {1}" -f $rel, $url) -ForegroundColor Red
    }
}

Write-Host "`n--- Images & son ---" -ForegroundColor Cyan
foreach ($k in $images.Keys) { Get-Asset $k $images[$k] }

Write-Host "`n--- Polices ---" -ForegroundColor Cyan
foreach ($k in $fonts.Keys) { Get-Asset $k $fonts[$k] }

Write-Host "`nTermine. Ouvre index.html dans ton navigateur.`n" -ForegroundColor Yellow
Read-Host "Appuie sur Entree pour fermer"
