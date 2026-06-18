# Script de Deployment - Hostinger VPS
# Automatiza upload e deploy do Backend na VPS

# ============================================
# CONFIGURAÇÕES
# ============================================

$VPS_HOST = "seu_ip_vps"              # Substitua pelo seu IP
$VPS_USER = "usuario"                 # Seu usuário SSH
$VPS_PORT = 22
$SSH_KEY = "C:\path\para\sua\chave\id_rsa"  # Caminho da chave SSH
$LOCAL_PUBLISH_PATH = "backend/RestauranteAPI/publish"
$REMOTE_PATH = "/home/$VPS_USER/restaurante-api"

# ============================================
# CORES PARA OUTPUT
# ============================================

function Write-Info { Write-Host "ℹ️  $args" -ForegroundColor Cyan }
function Write-Success { Write-Host "✅ $args" -ForegroundColor Green }
function Write-Error-Custom { Write-Host "❌ $args" -ForegroundColor Red }
function Write-Warning-Custom { Write-Host "⚠️  $args" -ForegroundColor Yellow }

# ============================================
# STEP 1: Verificar Pré-requisitos
# ============================================

Write-Info "Verificando pré-requisitos..."

# Verificar .NET SDK
if (-not (Get-Command dotnet -ErrorAction SilentlyContinue)) {
    Write-Error-Custom ".NET SDK não encontrado. Instale em: https://dotnet.microsoft.com/download"
    exit 1
}
Write-Success ".NET SDK encontrado"

# Verificar SSH
if (-not (Get-Command ssh -ErrorAction SilentlyContinue)) {
    Write-Error-Custom "SSH não encontrado. Instale OpenSSH para Windows."
    exit 1
}
Write-Success "SSH encontrado"

# Verificar conexão com VPS
Write-Info "Testando conexão com VPS..."
try {
    $testConnection = ssh -i $SSH_KEY "$VPS_USER@$VPS_HOST" -p $VPS_PORT "echo 'Conectado!'" 2>&1
    if ($testConnection -like "*Conectado*") {
        Write-Success "Conexão com VPS OK"
    }
}
catch {
    Write-Error-Custom "Falha ao conectar com VPS"
    Write-Error-Custom $_.Exception.Message
    exit 1
}

# ============================================
# STEP 2: Fazer Build
# ============================================

Write-Info "Fazendo build do Backend..."

try {
    Push-Location backend/RestauranteAPI

    Write-Info "Restaurando dependências..."
    dotnet restore

    Write-Info "Compilando Release..."
    dotnet publish -c Release -o ./publish

    Pop-Location
    Write-Success "Build concluído com sucesso"
}
catch {
    Write-Error-Custom "Erro durante build"
    Write-Error-Custom $_.Exception.Message
    exit 1
}

# ============================================
# STEP 3: Upload para VPS
# ============================================

Write-Info "Fazendo upload para VPS..."

try {
    # Criar diretório remoto se não existir
    ssh -i $SSH_KEY "$VPS_USER@$VPS_HOST" -p $VPS_PORT "mkdir -p $REMOTE_PATH"

    # Fazer upload usando SCP
    Write-Info "Transferindo arquivos (~50-100MB, pode levar um tempo)..."
    scp -r -i $SSH_KEY -P $VPS_PORT "$LOCAL_PUBLISH_PATH/*" "$VPS_USER@$VPS_HOST`:$REMOTE_PATH/"

    Write-Success "Upload concluído"
}
catch {
    Write-Error-Custom "Erro durante upload"
    Write-Error-Custom $_.Exception.Message
    exit 1
}

# ============================================
# STEP 4: Reiniciar Serviço na VPS
# ============================================

Write-Info "Reiniciando serviço no servidor..."

try {
    ssh -i $SSH_KEY "$VPS_USER@$VPS_HOST" -p $VPS_PORT @"
        sudo systemctl restart restaurante-api
        sleep 2
        sudo systemctl status restaurante-api
"@

    Write-Success "Serviço reiniciado"
}
catch {
    Write-Error-Custom "Erro ao reiniciar serviço"
    Write-Error-Custom $_.Exception.Message
}

# ============================================
# STEP 5: Testar API
# ============================================

Write-Info "Testando API..."

try {
    $response = Invoke-WebRequest -Uri "http://$VPS_HOST:5000/swagger" -TimeoutSec 10 -ErrorAction SilentlyContinue

    if ($response.StatusCode -eq 200) {
        Write-Success "API está respondendo normalmente"
        Write-Info "Acesse: http://$VPS_HOST:5000/swagger"
    }
}
catch {
    Write-Warning-Custom "Não conseguiu acessar Swagger (pode estar carregando, tente em 10 segundos)"
}

# ============================================
# RESUMO
# ============================================

Write-Info "═══════════════════════════════════════════════════"
Write-Success "DEPLOYMENT COMPLETO!"
Write-Info "═══════════════════════════════════════════════════"
Write-Info "
Backend disponível em: http://$VPS_HOST:5000
Swagger UI: http://$VPS_HOST:5000/swagger

Próximos passos:
1. Testar login: POST /api/auth/login
2. Testar mesas: GET /api/mesas
3. Conectar Desktop/Mobile ao novo endpoint
"

Write-Info "═══════════════════════════════════════════════════"
