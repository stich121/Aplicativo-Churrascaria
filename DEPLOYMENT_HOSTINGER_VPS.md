# 🚀 Deployment - Hostinger VPS + MySQL Remoto

Guia completo para configurar seu Backend na VPS da Hostinger com banco de dados remoto.

---

## 📋 O que você tem

- ✅ VPS Hostinger com API
- ✅ Banco de dados MySQL (schema.sql criado)
- ✅ Backend ASP.NET Core pronto
- ✅ Código estruturado

---

## 🔧 PASSO 1: Acessar API da Hostinger

### 1.1 Gerar API Token

1. Acesse: https://hpanel.hostinger.com
2. Vá para **Settings → API Tokens**
3. Clique em **Create API Token**
4. Copie o token (será usado nos scripts)

### 1.2 Documentação da API

```
Base URL: https://api.hostinger.com/v1/
Auth: Bearer {seu_token_api}

Endpoints úteis:
  GET /cloud/products          - Ver seus serviços
  GET /vps/products            - Ver suas VPS
  POST /vps/products/{id}/...  - Gerenciar VPS
```

---

## 🖥️ PASSO 2: Configurar MySQL na VPS

### 2.1 Conectar via SSH

```bash
# PowerShell ou Terminal
ssh root@seu_ip_vps

# ou com usuário específico
ssh usuario@seu_ip_vps
```

### 2.2 Instalar MySQL Server

```bash
# Se é Linux (Debian/Ubuntu)
sudo apt update
sudo apt install mysql-server mysql-client

# Iniciar MySQL
sudo systemctl start mysql
sudo systemctl enable mysql

# Verificar status
sudo systemctl status mysql
```

### 2.3 Configurar MySQL para Acesso Remoto

```bash
# Editar arquivo de configuração
sudo nano /etc/mysql/mysql.conf.d/mysqld.cnf

# Procure por:
# bind-address = 127.0.0.1

# Mude para:
bind-address = 0.0.0.0

# Salvar (Ctrl+O, Enter, Ctrl+X)

# Reiniciar MySQL
sudo systemctl restart mysql
```

### 2.4 Criar Usuário MySQL para Aplicação

```bash
# Conectar ao MySQL como root
sudo mysql -u root

# Executar no prompt MySQL:
CREATE USER 'restaurante_app'@'%' IDENTIFIED BY 'SenhaForte123!@#';

GRANT ALL PRIVILEGES ON restaurante_pampulha.* TO 'restaurante_app'@'%';

FLUSH PRIVILEGES;

EXIT;
```

### 2.5 Executar Schema no BD Remoto

```bash
# Via SSH, fazer upload do schema.sql
scp backend/Database/schema.sql usuario@seu_ip_vps:/home/usuario/

# Conectar e executar
ssh usuario@seu_ip_vps

# No servidor:
mysql -u restaurante_app -p restaurante_pampulha < ~/schema.sql

# Digite a senha: SenhaForte123!@#
```

### 2.6 Testar Conexão Remota

```bash
# Do seu computador local (PowerShell)
# Verificar se a porta 3306 está aberta
Test-NetConnection seu_ip_vps -Port 3306

# Conectar ao MySQL remoto
mysql -h seu_ip_vps -u restaurante_app -p

# Digite senha: SenhaForte123!@#

# No prompt MySQL:
SHOW DATABASES;
USE restaurante_pampulha;
SELECT COUNT(*) FROM mesas;  # Deve mostrar 80
```

---

## 🔐 PASSO 3: Configurar Firewall

### 3.1 Abrir Porta 3306

```bash
# SSH na VPS
ssh root@seu_ip_vps

# Verificar firewall
sudo ufw status

# Se UFW está ativo:
sudo ufw allow 3306/tcp
sudo ufw allow 3306/udp

# Se IPTables:
sudo iptables -A INPUT -p tcp --dport 3306 -j ACCEPT
sudo iptables-save > /etc/iptables/rules.v4
```

### 3.2 Configurar Security Groups na Hostinger (se aplicável)

1. Painel Hostinger → VPS → Firewall
2. Abra porta 3306
3. Restrinja ao seu IP ou range de IPs

---

## 💻 PASSO 4: Conectar Backend ao BD Remoto

### 4.1 Atualizar appsettings.json

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=seu_ip_vps;Database=restaurante_pampulha;Uid=restaurante_app;Pwd=SenhaForte123!@#;ConvertZeroDateTime=true;AllowZeroDateTime=true;"
  },
  "Jwt": {
    "Secret": "sua_chave_super_secreta_com_32_caracteres_ou_mais",
    "Issuer": "RestauranteAPI",
    "Audience": "RestauranteClients",
    "ExpiryMinutes": 1440
  }
}
```

### 4.2 Testar Conexão Localmente

```powershell
cd backend/RestauranteAPI

# Executar
dotnet run

# Se tudo OK:
# Now listening on: http://localhost:5000
# Swagger UI disponível

# Abrir navegador:
# http://localhost:5000/swagger
```

---

## 🚀 PASSO 5: Deploy do Backend na VPS

### 5.1 Publicar Build

```powershell
cd backend/RestauranteAPI

# Criar release build
dotnet publish -c Release -o ./publish
```

### 5.2 Fazer Upload para VPS

```bash
# PowerShell
scp -r ./publish usuario@seu_ip_vps:/home/usuario/restaurante-api/

# Ou usando SCP GUI (WinSCP, FileZilla)
```

### 5.3 Instalar .NET na VPS

```bash
# SSH na VPS
ssh usuario@seu_ip_vps

# Instalar .NET Runtime
wget https://dot.net/v1/dotnet-install.sh -O dotnet-install.sh
chmod +x dotnet-install.sh
./dotnet-install.sh

# Adicionar ao PATH
export PATH="$PATH:$HOME/.dotnetrc/bin"
```

### 5.4 Rodar Backend na VPS

```bash
# Na VPS
cd ~/restaurante-api

# Executar com porta diferente (ex: 5000)
dotnet RestauranteAPI.dll --urls "http://0.0.0.0:5000"

# Ou usando screen para manter rodando
screen -S restaurante_api
dotnet RestauranteAPI.dll --urls "http://0.0.0.0:5000"
# Ctrl+A depois D para sair

# Verificar se está rodando
curl http://localhost:5000/swagger
```

### 5.5 Configurar como Serviço (Systemd)

```bash
# Criar arquivo de serviço
sudo nano /etc/systemd/system/restaurante-api.service
```

Colar conteúdo:
```
[Unit]
Description=Restaurante API
After=network.target

[Service]
Type=notify
User=usuario
WorkingDirectory=/home/usuario/restaurante-api
ExecStart=/home/usuario/.dotnet/bin/dotnet /home/usuario/restaurante-api/RestauranteAPI.dll --urls "http://0.0.0.0:5000"
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

Salvar (Ctrl+O, Enter, Ctrl+X) e executar:

```bash
sudo systemctl daemon-reload
sudo systemctl enable restaurante-api
sudo systemctl start restaurante-api
sudo systemctl status restaurante-api
```

---

## 📊 PASSO 6: Configurar Nginx como Reverse Proxy

### 6.1 Instalar Nginx

```bash
sudo apt install nginx
sudo systemctl start nginx
sudo systemctl enable nginx
```

### 6.2 Criar Config Nginx

```bash
sudo nano /etc/nginx/sites-available/restaurante-api
```

Colar:
```nginx
server {
    listen 80;
    server_name seu_dominio.com;  # ou seu_ip_vps

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection keep-alive;
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

Salvar e habilitar:

```bash
sudo ln -s /etc/nginx/sites-available/restaurante-api /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

### 6.3 Configurar SSL (HTTPS) - Opcional mas Recomendado

```bash
# Instalar Let's Encrypt
sudo apt install certbot python3-certbot-nginx

# Gerar certificado
sudo certbot --nginx -d seu_dominio.com

# Auto-renovar
sudo systemctl enable certbot.timer
```

---

## 🔗 PASSO 7: Conectar Desktop/Mobile ao Backend Remoto

### Desktop (C#)

Editar `appsettings.json`:
```json
{
  "ApiSettings": {
    "BaseUrl": "http://seu_ip_vps:5000/api",
    "TimeoutSeconds": 30
  }
}
```

Ou se tiver domínio:
```json
{
  "ApiSettings": {
    "BaseUrl": "https://seu_dominio.com/api",
    "TimeoutSeconds": 30
  }
}
```

### Mobile (Flutter)

Editar `lib/config/api_config.dart`:
```dart
class ApiConfig {
  static const String baseUrl = 'http://seu_ip_vps:5000/api';
  // ou
  static const String baseUrl = 'https://seu_dominio.com/api';
}
```

---

## 🧪 PASSO 8: Testar Tudo

### 8.1 Testar API no Navegador

```
http://seu_ip_vps:5000/swagger
ou
https://seu_dominio.com/swagger
```

### 8.2 Testar Login via Postman

```
POST http://seu_ip_vps:5000/api/auth/login

Body (JSON):
{
  "email": "admin@pampulha.com.br",
  "senha": "admin123"
}
```

Você deve receber um token JWT.

### 8.3 Testar Listar Mesas

```
GET http://seu_ip_vps:5000/api/mesas

Header:
Authorization: Bearer {seu_token_jwt}
```

Deve retornar 80 mesas.

---

## 📱 PASSO 9: Conectar Desktop ao Backend Remoto

1. Abra `RestauranteDesktop` no Visual Studio
2. Atualize `appsettings.json` com IP/domínio da VPS
3. Compile e execute
4. Faça login com `admin@pampulha.com.br` / `admin123`
5. Teste se consegue listar mesas

---

## 📱 PASSO 10: Conectar Mobile ao Backend Remoto

1. Abra `restaurante_app` no Android Studio/Xcode
2. Atualize `api_config.dart`
3. Execute no emulador ou dispositivo real
4. Faça login e teste funcionalidades

---

## 🔄 PASSO 11: Sincronizar Código com Git

### 11.1 Criar Repositório GitHub

1. Acesse https://github.com/new
2. Crie repositório `restaurante-pampulha`
3. Clone para sua máquina

### 11.2 Fazer Push do Código

```bash
cd "H:\Meu Drive\00001 site\Aplicativo carretão"

# Inicializar Git
git init
git add .
git commit -m "Initial commit - Fase 1 completa"

# Adicionar remote
git remote add origin https://github.com/seu_usuario/restaurante-pampulha.git

# Push
git branch -M main
git push -u origin main
```

### 11.3 Configurar Deploy Automático (CI/CD)

#### Opção A: GitHub Actions

Criar `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Hostinger VPS

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v2
    
    - name: Deploy to VPS
      uses: appleboy/ssh-action@master
      with:
        host: ${{ secrets.VPS_HOST }}
        username: ${{ secrets.VPS_USER }}
        key: ${{ secrets.VPS_SSH_KEY }}
        script: |
          cd ~/restaurante-api
          git pull origin main
          cd backend/RestauranteAPI
          dotnet publish -c Release -o ./publish
          sudo systemctl restart restaurante-api
```

Adicionar secrets no GitHub:
- `VPS_HOST`: seu_ip_vps
- `VPS_USER`: usuario
- `VPS_SSH_KEY`: sua chave SSH privada

---

## 📊 MONITORAMENTO

### Ver Logs

```bash
# Logs do serviço
sudo journalctl -u restaurante-api -f

# Logs do Nginx
sudo tail -f /var/log/nginx/error.log
sudo tail -f /var/log/nginx/access.log

# Logs do MySQL
sudo tail -f /var/log/mysql/error.log
```

### Monitorar Recursos

```bash
# CPU, Memória, Disco
top
df -h
free -h

# Verificar portas abertas
sudo netstat -tulpn | grep LISTEN
```

---

## 🔐 Checklist de Segurança

- [ ] Mudar senha root do MySQL
- [ ] Desabilitar root login via SSH
- [ ] Configurar firewall (UFW/IPTables)
- [ ] Ativar SSL/HTTPS
- [ ] Usar variáveis de ambiente para senhas
- [ ] Fazer backups automáticos do BD
- [ ] Configurar 2FA na conta Hostinger
- [ ] Limitar acesso SSH (apenas seu IP)
- [ ] Atualizar sistema regularmente

---

## 🆘 Troubleshooting

### Não consegue conectar ao MySQL

```bash
# Verificar se MySQL está rodando
sudo systemctl status mysql

# Verificar se porta 3306 está aberta
sudo netstat -tulpn | grep 3306

# Testar conexão local
mysql -u restaurante_app -p -h 127.0.0.1
```

### Backend não conecta ao BD

```bash
# Verificar connection string em appsettings.json
# Verificar firewall (porta 3306 aberta)
# Verificar usuário MySQL tem privilégios corretos
# Verificar IP/host está correto
```

### Nginx retorna erro 502

```bash
# Backend não está rodando
sudo systemctl status restaurante-api

# Verificar logs
sudo journalctl -u restaurante-api -f

# Reiniciar
sudo systemctl restart restaurante-api
```

---

## 📝 Resumo de Portas

| Serviço | Porta | Acesso |
|---------|-------|--------|
| Nginx (HTTP) | 80 | 0.0.0.0 |
| Nginx (HTTPS) | 443 | 0.0.0.0 |
| Backend | 5000 | 127.0.0.1 (via Nginx) |
| MySQL | 3306 | 0.0.0.0 (restrito por firewall) |

---

## 🎯 Próximas Etapas

1. ✅ Configurar MySQL na VPS
2. ✅ Deploy do Backend
3. ✅ Conectar Desktop/Mobile
4. ✅ Configurar Git/CI-CD
5. ✅ Configurar backups automáticos
6. ✅ Monitoramento e alertas

---

**Pronto para começar?** Comece pelo Passo 1! 🚀
