# Copie la galerie du Bureau vers ce dossier, puis l'envoie sur GitHub (GitHub Pages).
# Lancer : powershell -ExecutionPolicy Bypass -File "C:\Users\abdou\galerie-outfits-site\publier.ps1"
$ErrorActionPreference = 'Stop'
$src = Join-Path $env:USERPROFILE 'OneDrive\Bureau\Galerie outfits'
$dst = $PSScriptRoot
robocopy $src $dst /MIR /XF desktop.ini *.py /XD .git /XF publier.ps1 index.html .nojekyll README.md /NFL /NDL /NJH /NJS /NP | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy a échoué ($LASTEXITCODE)" }
Copy-Item (Join-Path $src 'Ouvre-moi - galerie.html') (Join-Path $dst 'index.html') -Force
Set-Location $dst
git add -A
git diff --cached --quiet
if ($LASTEXITCODE -eq 0) { Write-Output 'Rien de nouveau a publier.'; exit 0 }
git commit -q -m ("Mise a jour de la galerie " + (Get-Date -Format 'yyyy-MM-dd HH:mm'))
git push -q origin main
if ($LASTEXITCODE -ne 0) { Write-Output 'ECHEC : envoi sur GitHub impossible.'; exit 1 }
Write-Output 'Publie.'
