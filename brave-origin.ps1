#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Aplica políticas corporativas no Brave para Windows, deixando-o equivalente ao Brave Origin.
.DESCRIPTION
    Cria as chaves de registro em HKLM:\SOFTWARE\Policies\BraveSoftware\Brave para desativar
    recursos extras (Rewards, Wallet, VPN, Leo AI, News, Talk, Playlist, Tor, Speedreader,
    Wayback Machine) e telemetria, mantendo o Brave Shields ativo.
.PARAMETER Revert
    Remove todas as políticas aplicadas pelo script.
#>
param(
    [switch]$Revert
)

$ErrorActionPreference = "Stop"
$path = "HKLM:\SOFTWARE\Policies\BraveSoftware\Brave"

if ($Revert) {
    if (Test-Path $path) {
        Remove-Item -Path $path -Recurse -Force
        Write-Host "[OK] Políticas do Brave removidas. Reinicie o navegador (brave://restart)." -ForegroundColor Yellow
    } else {
        Write-Host "[INFO] Nenhuma política encontrada em $path." -ForegroundColor Gray
    }
    exit 0
}

$policies = @{
    # Recursos do Brave removidos no Origin
    "BraveRewardsDisabled"                    = 1
    "BraveWalletDisabled"                     = 1
    "BraveVPNDisabled"                        = 1
    "BraveAIChatEnabled"                      = 0
    "BraveNewsDisabled"                       = 1
    "BraveTalkDisabled"                       = 1
    "BravePlaylistEnabled"                    = 0
    "TorDisabled"                             = 1
    "BraveSpeedreaderEnabled"                 = 0
    "BraveWaybackMachineEnabled"              = 0

    # Telemetria e coleta de dados
    "BraveP3AEnabled"                         = 0
    "BraveStatsPingEnabled"                   = 0
    "BraveWebDiscoveryEnabled"                = 0
    "MetricsReportingEnabled"                 = 0
    "UrlKeyedAnonymizedDataCollectionEnabled" = 0
    "FeedbackSurveysEnabled"                  = 0

    # IA local e extras do Chromium
    "GenAILocalFoundationalModelSettings"     = 1
    "DevToolsGenAiSettings"                   = 2
    "ShoppingListEnabled"                     = 0
    "PromotionsEnabled"                       = 0
}

if (-not (Test-Path $path)) {
    New-Item -Path $path -Force | Out-Null
}

foreach ($key in $policies.GetEnumerator()) {
    New-ItemProperty -Path $path -Name $key.Key -Value $key.Value -PropertyType DWord -Force | Out-Null
}

Write-Host "[OK] $($policies.Count) políticas aplicadas com sucesso em:" -ForegroundColor Green
Write-Host "     $path" -ForegroundColor Gray
Write-Host ""
Write-Host "Próximo passo: abra o Brave, acesse brave://restart e depois confira em brave://policy." -ForegroundColor Cyan
