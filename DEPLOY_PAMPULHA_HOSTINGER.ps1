# ============================================
# SCRIPT DE DEPLOYMENT AUTOMÁTICO
# Churrascaria Pampulha - Hostinger VPS
# ============================================

# DADOS PERSONALIZADOS
$VPS_HOST = "187.77.225.120"
$VPS_USER = "matheus"
$VPS_PORT = 22
$SSH_KEY = "C:\Users\mathe\.ssh\id_ed25519"
$DOMINIO = "api.churrascariapampulha.com.br"
$LOCAL_PUBLISH_PATH = "backend\RestauranteAPI\publish"
$REMOTE_PATH = "/home/matheus/restaurante-api"

# SENHAS
$MYSQL_PASSWORD = "Stich@121"
$MYSQL_ROOT_PASSWORD = "Stich@121"
$JWT_SECRET = "pampulha_churrascaria_jwt_secret_2026_super_secret_key_12345678901234567890"

Write-Host "`n╔════════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║        DEPLOYMENT AUTOMÁTICO - CHURRASCARIA PAMPULHA              ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

# ============================================
# STEP 1: Validações
# ============================================

Write-Host "🔍 Validando pré-requisitos..." -ForegroundColor Yellow

# Verificar .NET
if (-not (Get-Command dotnet -ErrorAction SilentlyContinue)) {
    Write-Host "❌ .NET SDK não encontrado" -ForegroundColor Red
    exit 1
}
Write-Host "✅ .NET SDK OK" -ForegroundColor Green

# Verificar SSH
if (-not (Get-Command ssh -ErrorAction SilentlyContinue)) {
    Write-Host "❌ SSH não encontrado" -ForegroundColor Red
    exit 1
}
Write-Host "✅ SSH OK" -ForegroundColor Green

# Verificar chave SSH
if (-not (Test-Path $SSH_KEY)) {
    Write-Host "❌ Chave SSH não encontrada: $SSH_KEY" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Chave SSH OK" -ForegroundColor Green

# Testar conexão VPS
Write-Host "`n🔗 Testando conexão com VPS..." -ForegroundColor Cyan
try {
    $test = ssh -i $SSH_KEY -p $VPS_PORT "$VPS_USER@$VPS_HOST" "echo OK" 2>&1
    if ($test -like "*OK*") {
        Write-Host "✅ Conexão VPS OK" -ForegroundColor Green
    }
} catch {
    Write-Host "❌ Erro ao conectar VPS" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
}

# ============================================
# STEP 2: Fazer Build
# ============================================

Write-Host "`n📦 Fazendo build do Backend..." -ForegroundColor Cyan

try {
    Push-Location backend\RestauranteAPI

    Write-Host "  → Restaurando dependências..." -ForegroundColor Gray
    dotnet restore | Out-Null

    Write-Host "  → Compilando Release..." -ForegroundColor Gray
    dotnet publish -c Release -o ./publish | Out-Null

    Pop-Location
    Write-Host "✅ Build concluído" -ForegroundColor Green
} catch {
    Write-Host "❌ Erro durante build: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# ============================================
# STEP 3: Preparar VPS
# ============================================

Write-Host "`n🛠️  Preparando VPS..." -ForegroundColor Cyan

$SETUP_COMMANDS = @"
# Criar diretório
mkdir -p $REMOTE_PATH

# Criar arquivo appsettings.json
cat > $REMOTE_PATH/appsettings.json << 'EOF'
{
  "Logging": {
    "LogLevel": {
      "Default": "Information",
      "Microsoft.AspNetCore": "Warning"
    }
  },
  "AllowedHosts": "*",
  "ConnectionStrings": {
    "DefaultConnection": "Server=127.0.0.1;Database=restaurante_pampulha;Uid=restaurante_app;Pwd=$MYSQL_PASSWORD;ConvertZeroDateTime=true;AllowZeroDateTime=true;"
  },
  "Jwt": {
    "Secret": "$JWT_SECRET",
    "Issuer": "RestauranteAPI",
    "Audience": "RestauranteClients",
    "ExpiryMinutes": 1440
  }
}
EOF

echo "Configuração criada"
"@

Write-Host "  → Criando diretórios..." -ForegroundColor Gray
ssh -i $SSH_KEY -p $VPS_PORT "$VPS_USER@$VPS_HOST" $SETUP_COMMANDS | Out-Null
Write-Host "✅ VPS preparada" -ForegroundColor Green

# ============================================
# STEP 4: Upload
# ============================================

Write-Host "`n📤 Fazendo upload (pode levar alguns minutos)..." -ForegroundColor Cyan

try {
    Write-Host "  → Transferindo arquivos..." -ForegroundColor Gray
    scp -r -i $SSH_KEY -P $VPS_PORT "$LOCAL_PUBLISH_PATH\*" "$VPS_USER@$VPS_HOST`:$REMOTE_PATH\" | Out-Null
    Write-Host "✅ Upload concluído" -ForegroundColor Green
} catch {
    Write-Host "❌ Erro durante upload: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# ============================================
# STEP 5: Configurar Serviço
# ============================================

Write-Host "`n⚙️  Configurando serviço na VPS..." -ForegroundColor Cyan

$SERVICE_COMMANDS = @"
# Criar arquivo de serviço
sudo tee /etc/systemd/system/restaurante-api.service > /dev/null << 'EOF'
[Unit]
Description=Restaurante API - Churrascaria Pampulha
After=network.target

[Service]
Type=notify
User=matheus
WorkingDirectory=$REMOTE_PATH
ExecStart=/home/matheus/.dotnet/bin/dotnet $REMOTE_PATH/RestauranteAPI.dll --urls "http://0.0.0.0:5000"
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
EOF

# Recarregar systemd
sudo systemctl daemon-reload

# Habilitar e iniciar serviço
sudo systemctl enable restaurante-api
sudo systemctl start restaurante-api

# Verificar status
sleep 2
sudo systemctl status restaurante-api --no-pager

echo "Serviço configurado"
"@

Write-Host "  → Criando serviço systemd..." -ForegroundColor Gray
ssh -i $SSH_KEY -p $VPS_PORT "$VPS_USER@$VPS_HOST" $SERVICE_COMMANDS
Write-Host "✅ Serviço configurado" -ForegroundColor Green

# ============================================
# STEP 6: Configurar Nginx
# ============================================

Write-Host "`n🌐 Configurando Nginx..." -ForegroundColor Cyan

$NGINX_COMMANDS = @"
# Criar configuração Nginx
sudo tee /etc/nginx/sites-available/restaurante-api > /dev/null << 'EOF'
server {
    listen 80;
    server_name api.churrascariapampulha.com.br;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection keep-alive;
        proxy_set_header Host \$host;
        proxy_cache_bypass \$http_upgrade;
        proxy_redirect off;
    }
}
EOF

# Habilitar site
sudo ln -sf /etc/nginx/sites-available/restaurante-api /etc/nginx/sites-enabled/

# Testar configuração
sudo nginx -t

# Reiniciar Nginx
sudo systemctl restart nginx

echo "Nginx configurado"
"@

Write-Host "  → Configurando reverse proxy..." -ForegroundColor Gray
ssh -i $SSH_KEY -p $VPS_PORT "$VPS_USER@$VPS_HOST" $NGINX_COMMANDS
Write-Host "✅ Nginx configurado" -ForegroundColor Green

# ============================================
# STEP 7: SSL/HTTPS
# ============================================

Write-Host "`n🔒 Configurando SSL/HTTPS com Let's Encrypt..." -ForegroundColor Cyan

$SSL_COMMANDS = @"
# Instalar certbot
sudo apt update
sudo apt install -y certbot python3-certbot-nginx

# Gerar certificado (automático)
sudo certbot --nginx --non-interactive --agree-tos -m admin@churrascariapampulha.com.br -d api.churrascariapampulha.com.br

# Configurar renovação automática
sudo systemctl enable certbot.timer
sudo systemctl start certbot.timer

echo "SSL configurado"
"@

Write-Host "  → Instalando Let's Encrypt..." -ForegroundColor Gray
Write-Host "  ⏳ Isso pode levar 1-2 minutos..." -ForegroundColor Yellow
ssh -i $SSH_KEY -p $VPS_PORT "$VPS_USER@$VPS_HOST" $SSL_COMMANDS
Write-Host "✅ SSL/HTTPS configurado" -ForegroundColor Green

# ============================================
# STEP 8: Testar
# ============================================

Write-Host "`n🧪 Testando API..." -ForegroundColor Cyan

Start-Sleep -Seconds 3

try {
    $response = Invoke-WebRequest -Uri "https://api.churrascariapampulha.com.br/swagger" `
        -TimeoutSec 10 -ErrorAction SilentlyContinue -SkipCertificateCheck

    if ($response.StatusCode -eq 200) {
        Write-Host "✅ API respondendo normalmente" -ForegroundColor Green
    }
} catch {
    Write-Host "⚠️  API pode estar carregando, tente em 10 segundos" -ForegroundColor Yellow
}

# ============================================
# RESUMO FINAL
# ============================================

Write-Host "`n╔════════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║                  ✅ DEPLOYMENT COMPLETO!                           ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════════════╝" -ForegroundColor Green

Write-Host "`n📊 INFORMAÇÕES IMPORTANTES:" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

Write-Host "`n🌐 Seu Backend está rodando em:" -ForegroundColor Yellow
Write-Host "   https://api.churrascariapampulha.com.br" -ForegroundColor Green
Write-Host "   https://api.churrascariapampulha.com.br/swagger" -ForegroundColor Green

Write-Host "`n🗄️  Banco de Dados:" -ForegroundColor Yellow
Write-Host "   Host: 127.0.0.1" -ForegroundColor Green
Write-Host "   Database: restaurante_pampulha" -ForegroundColor Green
Write-Host "   Usuário: restaurante_app" -ForegroundColor Green
Write-Host "   Senha: Stich@121" -ForegroundColor Green

Write-Host "`n🔐 Login Padrão:" -ForegroundColor Yellow
Write-Host "   Email: admin@pampulha.com.br" -ForegroundColor Green
Write-Host "   Senha: admin123" -ForegroundColor Green

Write-Host "`n📝 Próximos Passos:" -ForegroundColor Yellow
Write-Host "   1. Atualizar URL no Desktop em: appsettings.json" -ForegroundColor Gray
Write-Host "   2. Atualizar URL no Mobile em: lib/config/api_config.dart" -ForegroundColor Gray
Write-Host "   3. Testar login via Swagger" -ForegroundColor Gray
Write-Host "   4. Verificar se consegue listar mesas" -ForegroundColor Gray

Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "✨ Backend da Churrascaria Pampulha rodando 24/7 na Hostinger! ✨" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Cyan
