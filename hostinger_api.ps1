# Script para Interagir com API da Hostinger
# Gerencia VPS e obtém informações

# ============================================
# CONFIGURAÇÃO
# ============================================

$API_TOKEN = "seu_token_api_aqui"  # Substitua pelo seu token
$API_BASE_URL = "https://api.hostinger.com/v1"

# ============================================
# HEADERS
# ============================================

$headers = @{
    "Authorization" = "Bearer $API_TOKEN"
    "Content-Type"  = "application/json"
}

# ============================================
# FUNÇÕES
# ============================================

function Get-VPSProducts {
    <#
    .SYNOPSIS
    Lista todas as suas VPS na Hostinger
    #>
    Write-Host "📋 Listando suas VPS..." -ForegroundColor Cyan

    try {
        $response = Invoke-RestMethod `
            -Uri "$API_BASE_URL/vps/products" `
            -Method Get `
            -Headers $headers

        Write-Host "✅ VPS encontradas:" -ForegroundColor Green

        foreach ($vps in $response.data) {
            Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
            Write-Host "ID: $($vps.id)" -ForegroundColor Yellow
            Write-Host "Nome: $($vps.hostname)" -ForegroundColor Yellow
            Write-Host "IP: $($vps.server_ip)" -ForegroundColor Cyan
            Write-Host "Status: $($vps.status)" -ForegroundColor Green
            Write-Host "RAM: $($vps.ram) GB"
            Write-Host "CPU: $($vps.cpu_cores) cores"
            Write-Host "Disco: $($vps.disk) GB"
            Write-Host "OS: $($vps.operating_system)"
        }

        return $response.data
    }
    catch {
        Write-Host "❌ Erro ao listar VPS" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
}

function Get-VPSStatus {
    <#
    .SYNOPSIS
    Obtém status detalhado de uma VPS específica
    #>
    param(
        [string]$VPS_ID
    )

    Write-Host "📊 Obtendo status da VPS $VPS_ID..." -ForegroundColor Cyan

    try {
        $response = Invoke-RestMethod `
            -Uri "$API_BASE_URL/vps/products/$VPS_ID" `
            -Method Get `
            -Headers $headers

        $vps = $response.data

        Write-Host "✅ Informações da VPS:" -ForegroundColor Green
        Write-Host ""
        Write-Host "Status: $($vps.status)" -ForegroundColor Yellow
        Write-Host "Hostname: $($vps.hostname)"
        Write-Host "IP Primário: $($vps.server_ip)"
        Write-Host "Sistema Operacional: $($vps.operating_system)"
        Write-Host ""
        Write-Host "Recursos Alocados:" -ForegroundColor Cyan
        Write-Host "  RAM: $($vps.ram) GB"
        Write-Host "  CPU: $($vps.cpu_cores) cores"
        Write-Host "  Disco: $($vps.disk) GB"
        Write-Host ""
        Write-Host "Data de Ativação: $($vps.activation_date)"
        Write-Host "Data de Renovação: $($vps.renewal_date)"

        return $vps
    }
    catch {
        Write-Host "❌ Erro ao obter status" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
}

function Restart-VPS {
    <#
    .SYNOPSIS
    Reinicia uma VPS
    #>
    param(
        [string]$VPS_ID
    )

    Write-Host "⚠️  Reiniciando VPS $VPS_ID..." -ForegroundColor Yellow

    try {
        $response = Invoke-RestMethod `
            -Uri "$API_BASE_URL/vps/products/$VPS_ID/restart" `
            -Method Post `
            -Headers $headers

        Write-Host "✅ Comando de restart enviado" -ForegroundColor Green
        Write-Host "A VPS será reiniciada em alguns segundos..."
    }
    catch {
        Write-Host "❌ Erro ao reiniciar VPS" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
}

function Get-VPSUsage {
    <#
    .SYNOPSIS
    Obtém uso de recursos da VPS
    #>
    param(
        [string]$VPS_ID
    )

    Write-Host "📈 Obtendo uso de recursos..." -ForegroundColor Cyan

    try {
        $response = Invoke-RestMethod `
            -Uri "$API_BASE_URL/vps/products/$VPS_ID/usage" `
            -Method Get `
            -Headers $headers

        if ($response.data) {
            Write-Host "✅ Uso de Recursos:" -ForegroundColor Green
            Write-Host ""
            Write-Host "CPU:" -ForegroundColor Yellow
            Write-Host "  Uso: $($response.data.cpu_usage)%"

            Write-Host "Memória:" -ForegroundColor Yellow
            Write-Host "  Uso: $($response.data.memory_usage)%"
            Write-Host "  Usado: $($response.data.memory_used) MB"

            Write-Host "Disco:" -ForegroundColor Yellow
            Write-Host "  Uso: $($response.data.disk_usage)%"
            Write-Host "  Usado: $($response.data.disk_used) GB"

            Write-Host "Banda:" -ForegroundColor Yellow
            Write-Host "  Usado este mês: $($response.data.bandwidth_used) GB"
        }
        else {
            Write-Host "⚠️  Dados de uso não disponíveis" -ForegroundColor Yellow
        }
    }
    catch {
        Write-Host "❌ Erro ao obter uso" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
}

function Upgrade-VPS {
    <#
    .SYNOPSIS
    Faz upgrade de recursos da VPS
    #>
    param(
        [string]$VPS_ID,
        [int]$RAM_GB,
        [int]$CPU_CORES,
        [int]$DISK_GB
    )

    Write-Host "⚠️  Fazendo upgrade da VPS..." -ForegroundColor Yellow

    $body = @{
        ram_mb = $RAM_GB * 1024
        cpu_cores = $CPU_CORES
        disk_gb = $DISK_GB
    } | ConvertTo-Json

    try {
        $response = Invoke-RestMethod `
            -Uri "$API_BASE_URL/vps/products/$VPS_ID/upgrade" `
            -Method Post `
            -Headers $headers `
            -Body $body

        Write-Host "✅ Upgrade solicitado" -ForegroundColor Green
        Write-Host "Novos recursos:" -ForegroundColor Cyan
        Write-Host "  RAM: $RAM_GB GB"
        Write-Host "  CPU: $CPU_CORES cores"
        Write-Host "  Disco: $DISK_GB GB"
    }
    catch {
        Write-Host "❌ Erro ao fazer upgrade" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
}

function Get-BackupStatus {
    <#
    .SYNOPSIS
    Obtém status de backups
    #>
    param(
        [string]$VPS_ID
    )

    Write-Host "💾 Obtendo status de backups..." -ForegroundColor Cyan

    try {
        $response = Invoke-RestMethod `
            -Uri "$API_BASE_URL/vps/products/$VPS_ID/backups" `
            -Method Get `
            -Headers $headers

        if ($response.data -and $response.data.Count -gt 0) {
            Write-Host "✅ Backups disponíveis:" -ForegroundColor Green

            foreach ($backup in $response.data) {
                Write-Host ""
                Write-Host "ID: $($backup.id)" -ForegroundColor Yellow
                Write-Host "Data: $($backup.creation_date)"
                Write-Host "Tamanho: $($backup.size) GB"
                Write-Host "Status: $($backup.status)" -ForegroundColor Green
            }
        }
        else {
            Write-Host "⚠️  Nenhum backup encontrado" -ForegroundColor Yellow
        }
    }
    catch {
        Write-Host "❌ Erro ao obter backups" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
}

function Create-Backup {
    <#
    .SYNOPSIS
    Cria um novo backup
    #>
    param(
        [string]$VPS_ID,
        [string]$DESCRIPTION = "Backup automático"
    )

    Write-Host "💾 Criando backup..." -ForegroundColor Cyan

    $body = @{
        description = $DESCRIPTION
    } | ConvertTo-Json

    try {
        $response = Invoke-RestMethod `
            -Uri "$API_BASE_URL/vps/products/$VPS_ID/backups" `
            -Method Post `
            -Headers $headers `
            -Body $body

        Write-Host "✅ Backup iniciado" -ForegroundColor Green
        Write-Host "ID do Backup: $($response.data.id)"
    }
    catch {
        Write-Host "❌ Erro ao criar backup" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
}

# ============================================
# MENU INTERATIVO
# ============================================

function Show-Menu {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║          HOSTINGER VPS MANAGEMENT                 ║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Listar VPS" -ForegroundColor Yellow
    Write-Host "2. Status de VPS Específica" -ForegroundColor Yellow
    Write-Host "3. Uso de Recursos" -ForegroundColor Yellow
    Write-Host "4. Restart VPS" -ForegroundColor Yellow
    Write-Host "5. Upgrade de Recursos" -ForegroundColor Yellow
    Write-Host "6. Ver Backups" -ForegroundColor Yellow
    Write-Host "7. Criar Novo Backup" -ForegroundColor Yellow
    Write-Host "0. Sair" -ForegroundColor Red
    Write-Host ""
}

# ============================================
# MAIN LOOP
# ============================================

while ($true) {
    Show-Menu
    $choice = Read-Host "Escolha uma opção"

    switch ($choice) {
        "1" {
            Get-VPSProducts
        }
        "2" {
            $vps_id = Read-Host "Digite o ID da VPS"
            Get-VPSStatus -VPS_ID $vps_id
        }
        "3" {
            $vps_id = Read-Host "Digite o ID da VPS"
            Get-VPSUsage -VPS_ID $vps_id
        }
        "4" {
            $vps_id = Read-Host "Digite o ID da VPS"
            Restart-VPS -VPS_ID $vps_id
        }
        "5" {
            $vps_id = Read-Host "Digite o ID da VPS"
            $ram = Read-Host "Nova quantidade de RAM (GB)"
            $cpu = Read-Host "Novo número de CPUs"
            $disk = Read-Host "Novo tamanho de disco (GB)"
            Upgrade-VPS -VPS_ID $vps_id -RAM_GB $ram -CPU_CORES $cpu -DISK_GB $disk
        }
        "6" {
            $vps_id = Read-Host "Digite o ID da VPS"
            Get-BackupStatus -VPS_ID $vps_id
        }
        "7" {
            $vps_id = Read-Host "Digite o ID da VPS"
            $desc = Read-Host "Descrição do backup (opcional)"
            if ([string]::IsNullOrEmpty($desc)) {
                Create-Backup -VPS_ID $vps_id
            } else {
                Create-Backup -VPS_ID $vps_id -DESCRIPTION $desc
            }
        }
        "0" {
            Write-Host "Saindo..." -ForegroundColor Yellow
            break
        }
        default {
            Write-Host "Opção inválida" -ForegroundColor Red
        }
    }

    Write-Host ""
    Read-Host "Pressione Enter para continuar"
}
