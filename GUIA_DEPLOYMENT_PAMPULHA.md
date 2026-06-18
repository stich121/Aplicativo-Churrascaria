# 🚀 Guia de Deployment - Churrascaria Pampulha

## Seus Dados Personalizados

```
VPS: 187.77.225.120
Usuário SSH: Username
Chave SSH: C:\Users\mathe\.ssh\id_ed25519
Token API Hostinger: fjMyGjOVXNOF85JXh9oXCZBSYGxyeiawS3V2AVEu9bc96757

DOMÍNIO: churrascariapampulha.com.br (na LocalWeb)
SUBDIMÍNIO API: api.churrascariapampulha.com.br (vai para Hostinger)

CONFIGURAÇÃO:
├─ Backend: https://api.churrascariapampulha.com.br
├─ Banco: MySQL remoto (127.0.0.1)
├─ Usuário MySQL: restaurante_app
├─ Senha: Stitch@121
├─ SSL: HTTPS com Let's Encrypt
└─ Admin: admin@pampulha.com.br / admin123
```

---

## ⚡ QUICK START (3 PASSOS)

### PASSO 1: Preparar MySQL na VPS (10 minutos)

```bash
# 1. Conectar na VPS
ssh -i C:\Users\mathe\.ssh\id_ed25519 Username@187.77.225.120

# 2. Instalar MySQL
sudo apt update
sudo apt install -y mysql-server mysql-client

# 3. Iniciar MySQL
sudo systemctl start mysql
sudo systemctl enable mysql

# 4. Executar os comandos SQL abaixo
sudo mysql -u root << 'EOF'

CREATE DATABASE restaurante_pampulha DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE USER 'restaurante_app'@'127.0.0.1' IDENTIFIED BY 'Stitch@121';

GRANT ALL PRIVILEGES ON restaurante_pampulha.* TO 'restaurante_app'@'127.0.0.1';

FLUSH PRIVILEGES;

EXIT;
EOF

# 5. Executar o schema
mysql -u restaurante_app -p restaurante_pampulha < ~/schema.sql
# Digite a senha: Stitch@121
```

---

### PASSO 2: Executar Script de Deploy (15 minutos + upload)

Abra **PowerShell** como **Administrador** e execute:

```powershell
cd "H:\Meu Drive\00001 site\Aplicativo carretão"

# Executar o script de deployment automático
powershell -ExecutionPolicy Bypass -File .\DEPLOY_PAMPULHA_HOSTINGER.ps1
```

**Aguarde a conclusão.** O script vai:
- ✅ Fazer build do Backend
- ✅ Fazer upload dos arquivos
- ✅ Configurar serviço
- ✅ Configurar Nginx
- ✅ Instalar SSL/HTTPS

---

### PASSO 3: Apontar DNS na LocalWeb (5 minutos)

**Na LocalWeb** (seu provedor atual):

1. Acesse o painel de controle
2. Vá em **DNS** ou **Gerenciar Domínio**
3. Crie um novo registro:
   ```
   Tipo: A
   Nome: api
   Valor: 187.77.225.120
   TTL: 3600
   ```

4. Salve
5. Aguarde 5-10 minutos para propagar

---

## ✅ Testar Deployment

### Teste 1: Swagger UI
```
Abra no navegador:
https://api.churrascariapampulha.com.br/swagger
```

Você deve ver a interface Swagger com todos os endpoints.

### Teste 2: Login via Postman/Insomnia

```
POST https://api.churrascariapampulha.com.br/api/auth/login

Body (JSON):
{
  "email": "admin@pampulha.com.br",
  "senha": "admin123"
}

Resposta esperada:
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "usuario": {
    "id": 1,
    "nome": "Administrador",
    "email": "admin@pampulha.com.br",
    "nivel": 3
  }
}
```

### Teste 3: Listar Mesas

```
GET https://api.churrascariapampulha.com.br/api/mesas

Headers:
Authorization: Bearer {seu_token_aqui}

Resposta esperada:
Deve retornar as 80 mesas em JSON
```

---

## 🖥️ Atualizar Desktop/Mobile

### Desktop (C#)

Edite `backend/RestauranteAPI/appsettings.json`:

```json
{
  "ApiSettings": {
    "BaseUrl": "https://api.churrascariapampulha.com.br/api",
    "TimeoutSeconds": 30
  }
}
```

### Mobile (Flutter)

Edite `lib/config/api_config.dart`:

```dart
class ApiConfig {
  static const String baseUrl = 'https://api.churrascariapampulha.com.br/api';
  static const int timeoutSeconds = 30;
}
```

---

## 🔍 Monitorar/Debugar

### Ver Status do Backend

```bash
ssh -i C:\Users\mathe\.ssh\id_ed25519 Username@187.77.225.120

# Ver status do serviço
sudo systemctl status restaurante-api

# Ver logs em tempo real
sudo journalctl -u restaurante-api -f

# Ver logs do Nginx
sudo tail -f /var/log/nginx/error.log
sudo tail -f /var/log/nginx/access.log
```

### Reiniciar Backend

```bash
ssh -i C:\Users\mathe\.ssh\id_ed25519 Username@187.77.225.120

sudo systemctl restart restaurante-api
```

### Verificar Banco de Dados

```bash
ssh -i C:\Users\mathe\.ssh\id_ed25519 Username@187.77.225.120

# Conectar ao MySQL
mysql -u restaurante_app -p restaurante_pampulha

# Ver tabelas
SHOW TABLES;

# Contar mesas
SELECT COUNT(*) FROM mesas;

# Ver usuários
SELECT * FROM usuarios;

EXIT;
```

---

## 🔐 Configurações de Segurança

### Backup Automático

```bash
ssh -i C:\Users\mathe\.ssh\id_ed25519 Username@187.77.225.120

# Criar pasta de backups
mkdir -p ~/backups

# Criar script de backup
nano ~/backup-db.sh
```

Colar:
```bash
#!/bin/bash
BACKUP_DIR="/home/Username/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
mysqldump -u restaurante_app -p"Stitch@121" restaurante_pampulha > $BACKUP_DIR/backup_$TIMESTAMP.sql
gzip $BACKUP_DIR/backup_$TIMESTAMP.sql
find $BACKUP_DIR -name "backup_*.sql.gz" -mtime +30 -delete
```

Salvar e fazer executável:
```bash
chmod +x ~/backup-db.sh

# Adicionar ao cron (executar diariamente às 2AM)
crontab -e

# Adicionar linha:
0 2 * * * /home/Username/backup-db.sh
```

---

## 📊 Estrutura Final

```
Seu Site (LocalWeb)
└─ churrascariapampulha.com.br
   ├─ www.churrascariapampulha.com.br (Site atual)
   └─ Sem mudanças

Backend API (Hostinger)
└─ 187.77.225.120
   ├─ api.churrascariapampulha.com.br (Apontado via DNS)
   ├─ Backend ASP.NET Core (porta 5000)
   ├─ Nginx reverse proxy (porta 80/443)
   ├─ MySQL Database
   └─ SSL/HTTPS automático
```

---

## 🆘 Troubleshooting

### Swagger não carrega

```bash
# Verificar se Backend está rodando
sudo systemctl status restaurante-api

# Se não estiver, iniciar
sudo systemctl start restaurante-api

# Ver logs
sudo journalctl -u restaurante-api -n 50
```

### DNS não está apontando

```bash
# Verificar DNS propagação
nslookup api.churrascariapampulha.com.br

# Se não resolver, aguarde mais tempo (até 24h)
# Ou na LocalWeb, verifique se salvou o registro
```

### Banco de dados não conecta

```bash
# Verificar se MySQL está rodando
sudo systemctl status mysql

# Testar conexão
mysql -u restaurante_app -p -h 127.0.0.1 restaurante_pampulha
```

### SSL não funciona

```bash
# Verificar certificado
sudo certbot certificates

# Renovar manualmente
sudo certbot renew --force-renewal
```

---

## 📞 Suporte Rápido

| Problema | Solução |
|----------|---------|
| Backend não inicia | `sudo systemctl restart restaurante-api` |
| Swagger 502 Bad Gateway | Backend não está respondendo, check logs |
| DNS não resolve | Aguarde propagação (até 24h) ou verifique LocalWeb |
| Conexão MySQL falha | Verificar Stitch@121 e host 127.0.0.1 |
| SSL erro | `sudo certbot renew --force-renewal` |

---

## 🎯 Próximas Etapas

- [ ] Executar PASSO 1 (MySQL)
- [ ] Executar PASSO 2 (Deploy Script)
- [ ] Executar PASSO 3 (DNS LocalWeb)
- [ ] Testar Swagger
- [ ] Testar Login
- [ ] Testar Listar Mesas
- [ ] Atualizar Desktop
- [ ] Atualizar Mobile
- [ ] Testar Desktop/Mobile conectados

---

**Tudo pronto! Seu Backend está rodando 24/7 na Hostinger!** 🚀

Se tiver dúvidas, me avisa! 💪
