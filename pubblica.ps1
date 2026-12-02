# UniNote - commit e push su GitHub (lanciato da pubblica.bat)
Set-Location -LiteralPath $PSScriptRoot
function Fine($msg, $codice) { Write-Host ""; Write-Host $msg; Read-Host "Premi Invio per chiudere"; exit $codice }

Write-Host "============================================"
Write-Host "  UniNote - commit e push su GitHub"
Write-Host "============================================"

# 1) versione letta da app\index.html
if (-not (Test-Path 'app\index.html')) { Fine "ERRORE: non trovo app\index.html" 1 }
$m = Select-String -Path 'app\index.html' -Pattern "APP_VERSION = '([^']+)'" | Select-Object -First 1
if (-not $m) { Fine "ERRORE: non trovo la versione in app\index.html. Operazione annullata." 1 }
$ver = $m.Matches[0].Groups[1].Value
Write-Host "Versione trovata: $ver"

# 2) git disponibile?
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Fine "ERRORE: git non e' installato o non e' nel PATH." 1 }

# 3) controllo segreti nei file che vanno online
$pat = '(api[_-]?key|secret|passw(or)?d|token|private[_-]?key)\s*[:=]\s*["''][^"'']{8,}|sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY'
$files = Get-ChildItem -Recurse -File app, wrangler.toml | Where-Object { $_.Extension -ne '.wasm' -and $_.FullName -notmatch '\\lib\\' }
$hits = $files | Select-String -Pattern $pat
if ($hits) {
  $hits | ForEach-Object { Write-Host ("POSSIBILE SEGRETO: " + $_.Path + ":" + $_.LineNumber) }
  Fine "STOP: ho trovato qualcosa che sembra un segreto. Non pubblico." 1
}
Write-Host "Controllo segreti: OK"

# 4) cosa sta per partire
Write-Host ""
git status --short
Write-Host ""
$r = Read-Host "Pubblico la versione $ver su GitHub? (s/n)"
if ($r -ne 's' -and $r -ne 'S') { Fine "Annullato. Non e' stato pubblicato nulla." 0 }

git add -A
git commit -m "UniNote $ver"
if ($LASTEXITCODE -ne 0) { Fine "Nessuna modifica da registrare, oppure errore nel commit." 1 }
git push
if ($LASTEXITCODE -ne 0) { Fine "ERRORE nel push. Controlla l'accesso a GitHub." 1 }

Fine "FATTO: versione $ver pubblicata. Tra 1-2 minuti controlla online che compaia la stessa versione." 0
