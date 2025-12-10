# Script para atualizar automaticamente o IP do servidor no end_points.dart

# Obter o IP local (ignorando loopback e IPs de link-local)
$localIP = (Get-NetIPAddress -AddressFamily IPv4 | 
    Where-Object {
        $_.InterfaceAlias -notlike '*Loopback*' -and 
        $_.IPAddress -notlike '169.254.*' -and
        $_.IPAddress -notlike '127.*'
    } | 
    Select-Object -First 1).IPAddress

if (-not $localIP) {
    Write-Host "Erro: Não foi possível detectar o IP local" -ForegroundColor Red
    exit 1
}

Write-Host "IP detectado: $localIP" -ForegroundColor Green

# Caminho para o arquivo end_points.dart
$endpointsFile = "flutter_biblioteca_api\lib\conexao\end_points.dart"

if (-not (Test-Path $endpointsFile)) {
    Write-Host "Erro: Arquivo não encontrado: $endpointsFile" -ForegroundColor Red
    exit 1
}

# Ler o conteúdo do arquivo
$content = Get-Content $endpointsFile -Raw

# Substituir as URLs do servidor
$newLogGet = 'String logGet = "http://' + $localIP + ':8080/list.php";'
$newLogPost = 'String logPost = "http://' + $localIP + ':8080/log.php";'

$content = $content -replace 'String logGet = "http://[0-9.]+:8080/list\.php";', $newLogGet
$content = $content -replace 'String logPost = "http://[0-9.]+:8080/log\.php";', $newLogPost

# Salvar o arquivo
Set-Content -Path $endpointsFile -Value $content -NoNewline

Write-Host ""
Write-Host "Arquivo atualizado com sucesso!" -ForegroundColor Green
Write-Host ('  logGet  = http://{0}:8080/list.php' -f $localIP) -ForegroundColor Cyan
Write-Host ('  logPost = http://{0}:8080/log.php' -f $localIP) -ForegroundColor Cyan
