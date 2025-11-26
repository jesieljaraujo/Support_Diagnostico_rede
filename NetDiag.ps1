[CmdletBinding()]
param(
    # Parâmetro Opcional para definir o host/IP a ser testado.
    # Se não for fornecido, usará um valor padrão (ex: 'google.com').
    [Parameter(Mandatory=$false)]
    [string]$TargetHost = "8.8.8.8",

    # Parâmetro para alternar o comportamento, limitando os testes.
    # Quando presente (switch), ele é TRUE.
    [Parameter(Mandatory=$false)]
    [switch]$QuickMode,

    # Parâmetro Opcional para testar uma porta TCP específica.
    [Parameter(Mandatory=$false)]
    [int]$TestPort,

    # Parâmetro para decidir se exporta os resultados.
    [Parameter(Mandatory=$false)]
    [switch]$ExportToCSV
)

# ----------------------------------------------------
# 1. COLETA DE DADOS LOCAIS (IP, DNS, Gateway)
# ----------------------------------------------------
Write-Host "## 1. Configuração de Rede Local" -ForegroundColor Cyan
ipconfig /all | Select-String -Pattern "IPv4 Address|DNS Servers|Default Gateway"

# ----------------------------------------------------
# 2. TESTE DE CONECTIVIDADE PRINCIPAL (PING e TRACERT)
# ----------------------------------------------------
Write-Host "`n## 2. Teste de Conectividade para $($TargetHost)" -ForegroundColor Cyan
$PingResult = Test-Connection -ComputerName $TargetHost -Count 4 -ErrorAction SilentlyContinue

if ($PingResult) {
    Write-Host "Ping bem-sucedido para $($TargetHost)." -ForegroundColor Green
    if (-not $QuickMode) {
        # Opcional: Só executa se o modo rápido (-QuickMode) NÃO for usado
        Write-Host "Executando TraceRoute..."
        tracert $TargetHost
    }
} else {
    Write-Host "Falha no Ping para $($TargetHost)." -ForegroundColor Red
}

# ----------------------------------------------------
# 3. TESTE DE PORTA ESPECÍFICA (OPCIONAL)
# ----------------------------------------------------
if ($TestPort) {
    Write-Host "`n## 3. Teste de Porta TCP $($TestPort)" -ForegroundColor Cyan
    # Usa o Test-NetConnection para verificar a porta.
    $PortResult = Test-NetConnection -ComputerName $TargetHost -Port $TestPort -InformationLevel Quiet

    if ($PortResult -eq $True) {
        Write-Host "A porta $($TestPort) está aberta e acessível em $($TargetHost)." -ForegroundColor Green
    } else {
        Write-Host "A porta $($TestPort) está fechada ou inacessível em $($TargetHost)." -ForegroundColor Red
    }
}

# ----------------------------------------------------
# 4. EXPORTAR PARA CSV (OPCIONAL)
# ----------------------------------------------------
if ($ExportToCSV) {
    Write-Host "`n## 4. Exportação de Log" -ForegroundColor Yellow
    # Cria um objeto personalizado com os resultados
    $LogData = [PSCustomObject]@{
        Timestamp    = Get-Date
        TargetHost   = $TargetHost
        PingSuccess  = if ($PingResult) {"True"} else {"False"}
        PortTested   = if ($TestPort) {"$TestPort"} else {"N/A"}
    }

    $Path = ".\NetDiag_Result_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
    $LogData | Export-Csv -Path $Path -NoTypeInformation -Encoding UTF8
    Write-Host "Dados de diagnóstico exportados para: $Path" -ForegroundColor Green
}