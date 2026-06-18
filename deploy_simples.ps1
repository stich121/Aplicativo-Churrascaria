# DEPLOY SIMPLES - CHURRASCARIA PAMPULHA

$VPS_HOST = "187.77.225.120"
$VPS_USER = "matheus"
$SSH_KEY = "C:\Users\mathe\.ssh\id_ed25519"

Write-Host "`n🚀 INICIANDO DEPLOYMENT..." -ForegroundColor Green

# Step 1: Build
Write-Host "`n📦 Build..." -ForegroundColor Cyan
Push-Location backend\RestauranteAPI
dotnet restore
dotnet publish -c Release -o ./publish
Pop-Location
Write-Host "✅ Build OK" -ForegroundColor Green

# Step 2: Upload
Write-Host "`n📤 Upload..." -ForegroundColor Cyan
$PUBLISH = "backend\RestauranteAPI\publish"
scp -r -i $SSH_KEY -P 22 "$PUBLISH\*" "$VPS_USER@$VPS_HOST:/home/matheus/restaurante-api/"
Write-Host "✅ Upload OK" -ForegroundColor Green

# Step 3: Configurar
Write-Host "`n⚙️  Configurando..." -ForegroundColor Cyan

$CMD = @"
# Criar appsettings.json
cat > /home/matheus/restaurante-api/appsettings.json << 'CONFEOF'
{
  "Logging": {
    "LogLevel": {
      "Default": "Information",
      "Microsoft.AspNetCore": "Warning"
    }
  },
  "AllowedHosts": "*",
  "ConnectionStrings": {
    "DefaultConnection": "Server=127.0.0.1;Database=restaurante_pampulha;Uid=restaurante_app;Pwd=Stich@121;ConvertZeroDateTime=true;AllowZeroDateTime=true;"
  },
  "Jwt": {
    "Secret": "pampulha_churrascaria_jwt_secret_2026_super_secret_key_12345678901234567890",
    "Issuer": "RestauranteAPI",
    "Audience": "RestauranteClients",
    "ExpiryMinutes": 1440
  }
}
CONFEOF

# Criar serviço
sudo tee /etc/systemd/system/restaurante-api.service > /dev/null << 'SVCEOF'
[Unit]
Description=Restaurante API
After=network.target

[Service]
Type=notify
User=matheus
WorkingDirectory=/home/matheus/restaurante-api
ExecStart=/home/matheus/.dotnet/bin/dotnet /home/matheus/restaurante-api/RestauranteAPI.dll --urls http://0.0.0.0:5000
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
SVCEOF

# Iniciar serviço
sudo systemctl daemon-reload
sudo systemctl enable restaurante-api
sudo systemctl start restaurante-api
sleep 2
sudo systemctl status restaurante-api

echo "✅ Configuração OK"
"@

ssh -i $SSH_KEY "$VPS_USER@$VPS_HOST" $CMD

Write-Host "✅ Configuração OK" -ForegroundColor Green

# Step 4: Nginx
Write-Host "`n🌐 Nginx..." -ForegroundColor Cyan

$NGINX_CMD = @"
sudo tee /etc/nginx/sites-available/restaurante-api > /dev/null << 'NGXEOF'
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
    }
}
NGXEOF

sudo ln -sf /etc/nginx/sites-available/restaurante-api /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx

echo "✅ Nginx OK"
"@

ssh -i $SSH_KEY "$VPS_USER@$VPS_HOST" $NGINX_CMD

Write-Host "✅ Nginx OK" -ForegroundColor Green

# Step 5: SSL
Write-Host "`n🔒 SSL/HTTPS..." -ForegroundColor Cyan

$SSL_CMD = @"
sudo apt update && sudo apt install -y certbot python3-certbot-nginx
sudo certbot --nginx --non-interactive --agree-tos -m admin@churrascariapampulha.com.br -d api.churrascariapampulha.com.br

echo "✅ SSL OK"
"@

ssh -i $SSH_KEY "$VPS_USER@$VPS_HOST" $SSL_CMD

Write-Host "✅ SSL OK" -ForegroundColor Green

# Resumo
Write-Host "`n╔════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║  ✅ DEPLOYMENT COMPLETO!                              ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════╝" -ForegroundColor Green

Write-Host "`n🌐 Backend: https://api.churrascariapampulha.com.br" -ForegroundColor Cyan
Write-Host "📊 Swagger: https://api.churrascariapampulha.com.br/swagger" -ForegroundColor Cyan
Write-Host "📧 Login: admin@pampulha.com.br / admin123" -ForegroundColor Cyan

Write-Host "`n"
