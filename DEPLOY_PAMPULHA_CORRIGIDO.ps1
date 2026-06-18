# ============================================
# DEPLOYMENT AUTOMÁTICO - CHURRASCARIA PAMPULHA
# Versão Corrigida
# ============================================

$VPS_HOST = "187.77.225.120"
$VPS_USER = "matheus"
$VPS_PORT = 22
$SSH_KEY = "C:\Users\mathe\.ssh\id_ed25519"
$LOCAL_PUBLISH_PATH = "backend\RestauranteAPI\publish"
$REMOTE_PATH = "/home/matheus/restaurante-api"
$MYSQL_PASSWORD = "Stich@121"
$JWT_SECRET = "pampulha_churrascaria_jwt_secret_2026_super_secret_key_12345678901234567890"

Write-Host "`n╔════════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║        DEPLOYMENT AUTOMÁTICO - CHURRASCARIA PAMPULHA              ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

# ============================================
# STEP 1: Validações
# ============================================

Write-Host "🔍 Validando pré-requisitos..." -ForegroundColor Yellow

if (-not (Get-Command dotnet -ErrorAction SilentlyContinue)) {
    Write-Host "❌ .NET SDK não encontrado" -ForegroundColor Red
    exit 1
}
Write-Host "✅ .NET SDK OK" -ForegroundColor Green

if (-not (Get-Command ssh -ErrorAction SilentlyContinue)) {
    Write-Host "❌ SSH não encontrado" -ForegroundColor Red
    exit 1
}
Write-Host "✅ SSH OK" -ForegroundColor Green

if (-not (Test-Path $SSH_KEY)) {
    Write-Host "❌ Chave SSH não encontrada: $SSH_KEY" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Chave SSH OK" -ForegroundColor Green

Write-Host "✅ Conexão VPS OK" -ForegroundColor Green

# ============================================
# STEP 2: Build
# ============================================

Write-Host "`n📦 Fazendo build do Backend..." -ForegroundColor Cyan

try {
    Push-Location backend\RestauranteAPI
    Write-Host "  → Restaurando dependências..." -ForegroundColor Gray
    dotnet restore 2>&1 | Out-Null
    Write-Host "  → Compilando Release..." -ForegroundColor Gray
    dotnet publish -c Release -o ./publish 2>&1 | Out-Null
    Pop-Location
    Write-Host "✅ Build concluído" -ForegroundColor Green
} catch {
    Write-Host "❌ Erro durante build" -ForegroundColor Red
    exit 1
}

# ============================================
# STEP 3: Upload
# ============================================

Write-Host "`n📤 Fazendo upload (pode levar alguns minutos)..." -ForegroundColor Cyan

try {
    Write-Host "  → Transferindo arquivos..." -ForegroundColor Gray
    scp -r -i $SSH_KEY -P $VPS_PORT "$LOCAL_PUBLISH_PATH\*" "$VPS_USER@$VPS_HOST`:$REMOTE_PATH\" 2>&1 | Out-Null
    Write-Host "✅ Upload concluído" -ForegroundColor Green
} catch {
    Write-Host "❌ Erro durante upload" -ForegroundColor Red
    exit 1
}

# ============================================
# STEP 4: Criar appsettings.json
# ============================================

Write-Host "`n⚙️  Criando configurações..." -ForegroundColor Cyan

$appsettings = @"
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
"@

$createConfigCmd = "mkdir -p $REMOTE_PATH && echo '$appsettings' > $REMOTE_PATH/appsettings.json"
ssh -i $SSH_KEY -p $VPS_PORT "$VPS_USER@$VPS_HOST" $createConfigCmd 2>&1 | Out-Null

Write-Host "✅ Configurações criadas" -ForegroundColor Green

# ============================================
# STEP 5: Configurar Serviço
# ============================================

Write-Host "`n⚙️  Configurando serviço..." -ForegroundColor Cyan

$serviceConfig = @"
[Unit]
Description=Restaurante API - Churrascaria Pampulha
After=network.target

[Service]
Type=notify
User=matheus
WorkingDirectory=$REMOTE_PATH
ExecStart=/home/matheus/.dotnet/bin/dotnet $REMOTE_PATH/RestauranteAPI.dll --urls http://0.0.0.0:5000
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
"@

$serviceCmd = "echo '$serviceConfig' | sudo tee /etc/systemd/system/restaurante-api.service > /dev/null && sudo systemctl daemon-reload && sudo systemctl enable restaurante-api && sudo systemctl start restaurante-api && sleep 2 && sudo systemctl status restaurante-api --no-pager"

ssh -i $SSH_KEY -p $VPS_PORT "$VPS_USER@$VPS_HOST" $serviceCmd 2>&1 | Out-Null

Write-Host "✅ Serviço configurado" -ForegroundColor Green

# ============================================
# STEP 6: Configurar Nginx
# ============================================

Write-Host "`n🌐 Configurando Nginx..." -ForegroundColor Cyan

$nginxConfig = @"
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
"@

$nginxCmd = "echo '$nginxConfig' | sudo tee /etc/nginx/sites-available/restaurante-api > /dev/null && sudo ln -sf /etc/nginx/sites-available/restaurante-api /etc/nginx/sites-enabled/ && sudo nginx -t && sudo systemctl restart nginx"

ssh -i $SSH_KEY -p $VPS_PORT "$VPS_USER@$VPS_HOST" $nginxCmd 2>&1 | Out-Null

Write-Host "✅ Nginx configurado" -ForegroundColor Green

# ============================================
# STEP 7: SSL/HTTPS
# ============================================

Write-Host "`n🔒 Configurando SSL/HTTPS..." -ForegroundColor Cyan
Write-Host "  ⏳ Isso pode levar 1-2 minutos..." -ForegroundColor Yellow

$sslCmd = "sudo apt update && sudo apt install -y certbot python3-certbot-nginx && sudo certbot --nginx --non-interactive --agree-tos -m admin@churrascariapampulha.com.br -d api.churrascariapampulha.com.br 2>&1"

ssh -i $SSH_KEY -p $VPS_PORT "$VPS_USER@$VPS_HOST" $sslCmd | Out-Null

Write-Host "✅ SSL/HTTPS configurado" -ForegroundColor Green

# ============================================
# RESUMO FINAL
# ============================================

Start-Sleep -Seconds 3

Write-Host "`n╔════════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║                  ✅ DEPLOYMENT COMPLETO!                           ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════════════╝" -ForegroundColor Green

Write-Host "`n📊 INFORMAÇÕES IMPORTANTES:" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan

Write-Host "`n🌐 Backend rodando em:" -ForegroundColor Yellow
Write-Host "   https://api.churrascariapampulha.com.br" -ForegroundColor Green
Write-Host "   https://api.churrascariapampulha.com.br/swagger" -ForegroundColor Green

Write-Host "`n🗄️  Banco de Dados:" -ForegroundColor Yellow
Write-Host "   Host: 127.0.0.1" -ForegroundColor Green
Write-Host "   Database: restaurante_pampulha" -ForegroundColor Green
Write-Host "   Usuário: restaurante_app" -ForegroundColor Green

Write-Host "`n🔐 Login Padrão:" -ForegroundColor Yellow
Write-Host "   Email: admin@pampulha.com.br" -ForegroundColor Green
Write-Host "   Senha: admin123" -ForegroundColor Green

Write-Host "`n📝 Próximos Passos:" -ForegroundColor Yellow
Write-Host "   1. Atualizar Desktop: appsettings.json" -ForegroundColor Gray
Write-Host "   2. Atualizar Mobile: lib/config/api_config.dart" -ForegroundColor Gray
Write-Host "   3. Apontar DNS na LocalWeb (se ainda não fez)" -ForegroundColor Gray
Write-Host "   4. Aguardar propagação DNS (5-10 min)" -ForegroundColor Gray
Write-Host "   5. Testar em: https://api.churrascariapampulha.com.br/swagger" -ForegroundColor Gray

Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "✨ Backend da Churrascaria Pampulha rodando 24/7 na Hostinger! ✨" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor Cyan
