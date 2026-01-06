<#
install-and-get-sha1.ps1
Purpose: Try to install a Temurin JDK (via winget or choco) if missing,
locate keytool, extract debug keystore SHA-1, copy it to clipboard and print it.
Run as Administrator from project root: `powershell -ExecutionPolicy Bypass -File .\install-and-get-sha1.ps1`
#>

function Write-Ok($msg){ Write-Host "[OK] $msg" -ForegroundColor Green }
function Write-Err($msg){ Write-Host "[ERR] $msg" -ForegroundColor Red }
function Write-Info($msg){ Write-Host "[..] $msg" -ForegroundColor Cyan }

# Check for java/keytool
function Test-Keytool {
  try {
    $kt = (Get-Command keytool -ErrorAction Stop).Source
    return $kt
  } catch {
    return $null
  }
}

$keytool = Test-Keytool
if ($keytool) { Write-Ok "keytool ditemukan di PATH: $keytool" }

# If keytool not found, attempt to install JDK
if (-not $keytool) {
  Write-Info "keytool tidak ditemukan. Mencoba instal JDK (winget -> choco). Ini membutuhkan koneksi internet dan hak Administrator."

  $installed = $false

  # Try winget
  try {
    $winget = Get-Command winget -ErrorAction SilentlyContinue
    if ($winget) {
      Write-Info "Menemukan winget, mencoba install Eclipse Temurin 17..."
      # Accept agreements may be required; attempt non-interactive install
      winget install --id EclipseAdoptium.Temurin.17 -e --silent --accept-package-agreements --accept-source-agreements
      if ($LASTEXITCODE -eq 0) { $installed = $true; Write-Ok "Instalasi via winget selesai." }
    }
  } catch {
    Write-Info "Instalasi via winget gagal atau winget tidak tersedia."
  }

  # Try chocolatey
  if (-not $installed) {
    try {
      $choco = Get-Command choco -ErrorAction SilentlyContinue
      if ($choco) {
        Write-Info "Menemukan Chocolatey, mencoba install temurin17..."
        choco install temurin17 -y
        if ($LASTEXITCODE -eq 0) { $installed = $true; Write-Ok "Instalasi via Chocolatey selesai." }
      }
    } catch {
      Write-Info "Instalasi via Chocolatey gagal atau choco tidak tersedia."
    }
  }

  if (-not $installed) {
    Write-Err "Tidak dapat menginstal JDK otomatis. Silakan instal JDK (Temurin) secara manual dan jalankan ulang skrip."
  } else {
    # try to find keytool under Program Files
    Write-Info "Mencari keytool setelah instalasi..."
    $candidates = Get-ChildItem 'C:\Program Files','C:\Program Files (x86)' -Recurse -ErrorAction SilentlyContinue | Where-Object { $_.Name -ieq 'keytool.exe' } | Select-Object -First 1
    if ($candidates) { $keytool = $candidates.FullName; Write-Ok "Menemukan keytool: $keytool" }
  }
}

# If still not found, search common JDK folders
if (-not $keytool) {
  Write-Info "Mencari keytool di folder JDK umum..."
  $paths = @(
    "$env:ProgramFiles\Eclipse Adoptium",
    "$env:ProgramFiles\Amazon Corretto",
    "$env:ProgramFiles\Java",
    "$env:ProgramFiles(x86)\Java"
  )
  foreach ($p in $paths) {
    if (Test-Path $p) {
      $kt = Get-ChildItem -Path $p -Recurse -Filter keytool.exe -ErrorAction SilentlyContinue | Select-Object -First 1
      if ($kt) { $keytool = $kt.FullName; break }
    }
  }
}

if (-not $keytool) {
  Write-Err "keytool tidak ditemukan di sistem. Install JDK terlebih dahulu atau jalankan perintah manual:" 
  Write-Host "    keytool -list -v -keystore \"%USERPROFILE%\\.android\\debug.keystore\" -alias androiddebugkey -storepass android -keypass android"
  exit 1
}

# Ensure debug keystore exists
$keystore = "$env:USERPROFILE\.android\debug.keystore"
if (-not (Test-Path $keystore)) {
  Write-Err "debug keystore tidak ditemukan di: $keystore"
  Write-Info "Jika belum ada, jalankan build Android sekali atau buat debug keystore."
  exit 1
}

# Run keytool and capture SHA1
Write-Info "Menjalankan keytool untuk membaca fingerprint..."
$ktOutput = & "$keytool" -list -v -keystore "$keystore" -alias androiddebugkey -storepass android -keypass android 2>&1
if ($LASTEXITCODE -ne 0 -or -not $ktOutput) {
  Write-Err "keytool gagal menjalankan. Output:"
  Write-Host $ktOutput
  exit 1
}

# Extract SHA1
$sha1Line = $ktOutput | Where-Object { $_ -match 'SHA1:' } | Select-Object -First 1
if (-not $sha1Line) {
  Write-Err "Baris SHA1 tidak ditemukan dalam output keytool. Output lengkap:"
  Write-Host $ktOutput
  exit 1
}
$sha1 = $sha1Line -replace '.*SHA1:\s*','' -replace '\s+$',''
Write-Ok "Ditemukan SHA1: $sha1"

# Copy to clipboard (PowerShell 5+)
try {
  $sha1 | Set-Clipboard
  Write-Ok "SHA1 disalin ke clipboard."
} catch {
  Write-Info "Gagal menyalin ke clipboard; SHA1 tetap dicetak di atas."
}

# Try gradle signingReport for double-check (optional)
if (Test-Path ".\android\gradlew") {
  Write-Info "Menjalankan gradle signingReport (jika Java terpasang) untuk verifikasi..."
  Push-Location .\android
  try {
    .\gradlew signingReport -q | Select-String -Pattern 'SHA1' -Context 0,0 | ForEach-Object { Write-Host $_.Line }
  } catch {
    Write-Info "gradlew signingReport gagal atau Java belum di-set."
  }
  Pop-Location
}

Write-Ok "Selesai. Salin nilai SHA1 dan tambahkan ke Google Cloud Console (API key restrictions)."
