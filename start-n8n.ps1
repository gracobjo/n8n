# start-n8n.ps1 — arranque recomendado (sistemas + community nodes)
# Uso: powershell -File C:\Users\chuwi\Documents\n8n\start-n8n.ps1
# Las variables también pueden quedar fijas a nivel Usuario (ver documentacion-workflows-sistemas.md)

$env:NODES_EXCLUDE = '[]'
$env:N8N_RESTRICT_FILE_ACCESS_TO = @(
  "$env:USERPROFILE\n8n-backups",
  "$env:USERPROFILE\n8n-backup-origen",
  "$env:USERPROFILE\n8n-entradas",
  "$env:USERPROFILE\n8n-procesados",
  "$env:USERPROFILE\.n8n-files"
) -join ';'
$env:N8N_COMMUNITY_PACKAGES_ENABLED = 'true'
$env:GENERIC_TIMEZONE = 'Europe/Madrid'

Write-Host "NODES_EXCLUDE=$env:NODES_EXCLUDE"
Write-Host "N8N_RESTRICT_FILE_ACCESS_TO=$env:N8N_RESTRICT_FILE_ACCESS_TO"
Write-Host "GENERIC_TIMEZONE=$env:GENERIC_TIMEZONE"

# Instalación local de n8n (C:\n8n-app); si no existe, fallback a npx n8n
$n8nBin = 'C:\n8n-app\node_modules\.bin\n8n.cmd'
if (Test-Path $n8nBin) {
  Write-Host "Starting n8n desde $n8nBin..."
  & $n8nBin
} else {
  Write-Host "$n8nBin no encontrado; arrancando con npx n8n..."
  npx n8n
}
