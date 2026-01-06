# get-sha1.ps1
# Jalankan di root proyek (C:\sayur_app)
Write-Host "Mencari keytool..."
$found = $false

# try keytool in PATH
try {
  $out = & keytool -list -v -keystore "$env:USERPROFILE\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android 2>$null
  if ($LASTEXITCODE -eq 0) { $found = $true; Write-Host $out }
} catch {}

# try common JDK locations
if (-not $found) {
  $jdkDirs = @(
    "$env:ProgramFiles\Eclipse Adoptium",
    "$env:ProgramFiles\Amazon Corretto",
    "$env:ProgramFiles\Java",
    "$env:ProgramFiles(x86)\Java"
  )
  foreach ($d in $jdkDirs) {
    if (Test-Path $d) {
      Get-ChildItem -Path $d -Recurse -Directory -ErrorAction SilentlyContinue | ForEach-Object {
        $kt = Join-Path $_.FullName 'bin\keytool.exe'
        if (Test-Path $kt) {
          Write-Host "Menemukan keytool di: $kt"
          $out = & $kt -list -v -keystore "$env:USERPROFILE\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android 2>$null
          if ($LASTEXITCODE -eq 0) { $found = $true; Write-Host $out; break }
        }
      }
      if ($found) { break }
    }
  }
}

# try gradlew signingReport (requires JAVA_HOME)
if (-not $found -and (Test-Path ".\android\gradlew")) {
  Write-Host "Menjalankan gradlew signingReport..."
  Push-Location .\android
  try {
    .\gradlew signingReport -q 2>$null | ForEach-Object { Write-Host $_ }
  } catch {
    Write-Host "gradlew gagal (mungkin Java belum diset)."
  }
  Pop-Location
}

if (-not $found) {
  Write-Host ""
  Write-Host "Gagal otomatis: 'keytool' atau Java tidak tersedia di PATH."
  Write-Host "Pilihan:"
  Write-Host "1) Install JDK (Temurin/Adoptium) lalu jalankan ulang skrip." 
  Write-Host "2) Jalankan command manual berikut dan kirim hasil 'SHA1:' ke saya:"
  Write-Host "   keytool -list -v -keystore \"%USERPROFILE%\\.android\\debug.keystore\" -alias androiddebugkey -storepass android -keypass android"
}
