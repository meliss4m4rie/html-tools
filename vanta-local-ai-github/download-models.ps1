# Local Browser AI - model downloader (Windows)
# Double-click download-models.bat, or run: powershell -ExecutionPolicy Bypass -File download-models.ps1
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

if (-not (Get-Command ollama -ErrorAction SilentlyContinue)) {
  Write-Host "Ollama isn't installed yet. Get it free at https://ollama.com/download, then run this again." -ForegroundColor Yellow
  Start-Process "https://ollama.com/download"
  Read-Host "Press Enter to close"
  exit 1
}

$models = Get-Content "models.txt" | Where-Object { $_ -and -not $_.StartsWith("#") } | ForEach-Object {
  $p = $_.Split("|")
  [pscustomobject]@{ Category = $p[0]; Name = $p[1]; Tier = $p[2]; Size = $p[3]; Tag = $p[4] }
}
$categories = $models.Category | Select-Object -Unique
$installed = (& ollama list 2>$null | Select-Object -Skip 1 | ForEach-Object { ($_ -split "\s+")[0] })

function Pull($tags) {
  foreach ($t in ($tags | Select-Object -Unique)) {
    Write-Host "`nDownloading $t ..." -ForegroundColor Magenta
    & ollama pull $t
  }
}

while ($true) {
  Write-Host "`n=== Free Local AI Models ===" -ForegroundColor Cyan
  Write-Host "Light = 8 GB RAM   Medium = 16 GB RAM   Heavy = 32 GB+ RAM`n"
  for ($i = 0; $i -lt $categories.Count; $i++) { Write-Host ("  {0}. {1}" -f ($i + 1), $categories[$i]) }
  Write-Host "  D. Just the defaults the app uses (about 10 GB)"
  Write-Host "  Q. Quit"
  $c = Read-Host "`nPick a category"
  if ($c -match '^[qQ]$') { break }
  if ($c -match '^[dD]$') { Pull @("huihui_ai/dolphin3-abliterated:8b", "qwen3:8b"); continue }
  if (-not ($c -as [int]) -or [int]$c -lt 1 -or [int]$c -gt $categories.Count) { continue }

  $list = @($models | Where-Object Category -eq $categories[[int]$c - 1])
  Write-Host ""
  for ($i = 0; $i -lt $list.Count; $i++) {
    $m = $list[$i]
    $mark = if ($installed -contains $m.Tag -or $installed -contains "$($m.Tag):latest") { " (installed)" } else { "" }
    Write-Host ("  {0}. {1}  [{2}, {3}]{4}" -f ($i + 1), $m.Name, $m.Tier, $m.Size, $mark)
  }
  Write-Host "  A. All of these"
  $pick = Read-Host "`nNumbers to download (like 1,3), A for all, or Enter to go back"
  if (-not $pick) { continue }
  if ($pick -match '^[aA]$') { Pull $list.Tag; continue }
  $tags = $pick.Split(",") | ForEach-Object { $n = $_.Trim() -as [int]; if ($n -ge 1 -and $n -le $list.Count) { $list[$n - 1].Tag } }
  Pull $tags
  Write-Host "`nDone. Type the model name into the app's Ollama tag box to use it." -ForegroundColor Green
}
