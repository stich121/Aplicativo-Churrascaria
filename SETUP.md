# 🚀 Guia de Setup Completo

## Pré-requisitos

Instale os seguintes softwares antes de começar:

### 1. MySQL Server
- Download: https://dev.mysql.com/downloads/mysql/
- Versão Recomendada: MySQL 8.0+
- Durante instalação, configure:
  - Host: localhost
  - Port: 3306
  - Root Password: (escolha uma senha)

### 2. .NET SDK
- Download: https://dotnet.microsoft.com/download
- Versão Recomendada: .NET 6.0 ou superior
- Verifique instalação: `dotnet --version`

### 3. Flutter SDK
- Download: https://flutter.dev/docs/get-started/install
- Verifique instalação: `flutter --version`

### 4. IDE (Escolha uma ou mais)
- **Visual Studio 2022 Community**: https://visualstudio.microsoft.com/
- **Visual Studio Code**: https://code.visualstudio.com/
- **Android Studio** (para Flutter): https://developer.android.com/studio

### 5. MySQL Workbench (Opcional, mas recomendado)
- Download: https://dev.mysql.com/downloads/workbench/
- Para gerenciar o banco de dados visualmente

---

## ✅ Passo 1: Configurar Banco de Dados MySQL

### 1.1 Abra o MySQL Workbench ou Terminal

**Opção A: MySQL Workbench (GUI)**
1. Abra MySQL Workbench
2. Clique em sua conexão local (ou crie uma)
3. Clique no ícone de arquivo aberto
4. Selecione: `backend/Database/schema.sql`
5. Clique em "Execute" (⚡)

**Opção B: Terminal/PowerShell**

```powershell
# Navigate to your project
cd "H:\Meu Drive\00001 site\Aplicativo carretão"

# Login no MySQL (será pedida a senha)
mysql -u root -p

# No prompt do MySQL, execute:
SOURCE backend/Database/schema.sql;

# Verifique se foi criado
SHOW DATABASES;
USE restaurante_pampulha;
SHOW TABLES;
```

### 1.2 Verifique se Funcionou

```sql
-- No MySQL, execute:
SELECT * FROM usuarios;
SELECT COUNT(*) FROM mesas;
SELECT * FROM configuracoes;
```

Você deve ver:
- 1 usuário (admin@pampulha.com.br)
- 80 mesas
- 7 configurações

---

## ✅ Passo 2: Configurar Backend (ASP.NET Core)

### 2.1 Criar o Projeto

```powershell
# Navigate to backend folder
cd "backend"

# Criar novo projeto Web API
dotnet new webapi -n RestauranteAPI -o RestauranteAPI --framework net6.0
cd RestauranteAPI

# Ou use a command abaixo para .NET 7/8
# dotnet new webapi -n RestauranteAPI -o RestauranteAPI
```

### 2.2 Instalar NuGet Packages

```powershell
cd RestauranteAPI

# Entity Framework Core para MySQL
dotnet add package Pomelo.EntityFrameworkCore.MySql --version 7.0.0

# JWT para autenticação
dotnet add package System.IdentityModel.Tokens.Jwt --version 7.0.0

# Bcrypt para hash de senhas
dotnet add package BCrypt.Net-Next --version 4.0.3

# Extensões
dotnet add package Microsoft.AspNetCore.Mvc.NewtonsoftJson

# CORS
dotnet add package Microsoft.AspNetCore.Cors
```

### 2.3 Configurar Connection String

Abra o arquivo `appsettings.json` e substitua por:

```json
{
  "Logging": {
    "LogLevel": {
      "Default": "Information",
      "Microsoft.AspNetCore": "Warning"
    }
  },
  "AllowedHosts": "*",
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Database=restaurante_pampulha;Uid=root;Pwd=COLOQUE_SUA_SENHA_AQUI;ConvertZeroDateTime=true;AllowZeroDateTime=true;"
  },
  "Jwt": {
    "Secret": "sua_chave_secreta_muito_longa_aqui_com_pelo_menos_32_caracteres",
    "Issuer": "RestauranteAPI",
    "Audience": "RestauranteClients",
    "ExpiryMinutes": 1440
  }
}
```

### 2.4 Testar Backend

```powershell
# Dentro da pasta RestauranteAPI
dotnet run

# Você deve ver algo como:
# Now listening on: https://localhost:7001
# Now listening on: http://localhost:5000

# Abra no navegador: http://localhost:5000/swagger
# (Swagger UI deve aparecer)
```

Para parar o servidor, pressione `Ctrl+C`

---

## ✅ Passo 3: Configurar Desktop (C#/.NET)

### 3.1 Criar o Projeto

```powershell
cd "desktop"

# Criar novo projeto Windows Forms
dotnet new winforms -n RestauranteDesktop -o RestauranteDesktop

cd RestauranteDesktop
```

### 3.2 Instalar NuGet Packages

```powershell
# HTTP Client para comunicar com a API
dotnet add package HttpClientFactory

# Newtonsoft JSON para serialização
dotnet add package Newtonsoft.Json

# JWT
dotnet add package System.IdentityModel.Tokens.Jwt
```

### 3.3 Configurar Connection da API

Crie um arquivo `appsettings.json`:

```json
{
  "ApiSettings": {
    "BaseUrl": "http://localhost:5000/api",
    "TimeoutSeconds": 30
  },
  "Logging": {
    "LogLevel": "Information"
  }
}
```

---

## ✅ Passo 4: Configurar Mobile (Flutter)

### 4.1 Criar o Projeto

```powershell
cd "mobile"

# Criar novo projeto Flutter
flutter create restaurante_app

cd restaurante_app
```

### 4.2 Instalar Dependências

Abra `pubspec.yaml` e adicione as dependências:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0
  provider: ^6.0.0
  shared_preferences: ^2.0.0
  intl: ^0.18.0
  dio: ^5.2.0
  uuid: ^3.0.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_linter: ^3.0.0
```

Execute:

```powershell
flutter pub get
```

### 4.3 Configurar Connection da API

Crie `lib/config/api_config.dart`:

```dart
class ApiConfig {
  static const String baseUrl = 'http://localhost:5000/api';
  static const int timeoutSeconds = 30;
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
}
```

---

## ✅ Passo 5: Testar a Integração

### 5.1 Iniciar Backend

```powershell
cd "backend/RestauranteAPI"
dotnet run
```

Deixe rodando. Você verá:
```
info: Microsoft.Hosting.Lifetime[14]
      Now listening on: http://localhost:5000
```

### 5.2 Testar API com Postman/Insomnia

1. **Download Postman**: https://www.postman.com/downloads/
2. **Novo Request**:
   - Método: POST
   - URL: `http://localhost:5000/api/auth/login`
   - Body (raw JSON):
   ```json
   {
     "email": "admin@pampulha.com.br",
     "senha": "admin123"
   }
   ```
3. **Envie** e você receberá um token JWT

### 5.3 Testar com o Token

1. **Novo Request**:
   - Método: GET
   - URL: `http://localhost:5000/api/mesas`
   - Header: `Authorization: Bearer {seu_token_aqui}`
2. **Envie** e você verá as 80 mesas

---

## ✅ Passo 6: Primeiro Usuário de Teste (Opcional)

### Criar um Gerente

```powershell
# Com o Postman/Insomnia, faça um POST para:
POST http://localhost:5000/api/usuarios

# Headers:
Authorization: Bearer {seu_token_admin}

# Body:
{
  "nome": "Gerente Teste",
  "email": "gerente@pampulha.com.br",
  "senha": "gerente123",
  "nivel": 2
}
```

### Criar um Colaborador

```powershell
POST http://localhost:5000/api/usuarios

# Headers:
Authorization: Bearer {seu_token_admin}

# Body:
{
  "nome": "Colaborador Teste",
  "email": "collab@pampulha.com.br",
  "senha": "collab123",
  "nivel": 1
}
```

Agora você pode fazer login com esses usuários e testar os diferentes níveis de acesso.

---

## 📝 Variáveis de Ambiente (Opcional mas Recomendado)

Para não colocar senhas no código:

### Windows (PowerShell)

```powershell
# Defina as variáveis
$env:DB_PASSWORD = "sua_senha_mysql"
$env:JWT_SECRET = "sua_chave_secreta_aqui"
$env:API_BASE_URL = "http://localhost:5000"

# Para fazer permanente, use:
[Environment]::SetEnvironmentVariable("DB_PASSWORD", "sua_senha_mysql", "User")
```

### Usar em appsettings.json

```json
"ConnectionStrings": {
  "DefaultConnection": "Server=localhost;Database=restaurante_pampulha;Uid=root;Pwd=%DB_PASSWORD%;..."
}
```

---

## 🐛 Troubleshooting

### Erro: "Access Denied for user 'root'@'localhost'"
- Verifique sua senha do MySQL
- Atualize em `appsettings.json`

### Erro: "Port 5000 already in use"
```powershell
# Windows
netstat -ano | findstr :5000
taskkill /PID {PID} /F

# macOS/Linux
lsof -i :5000
kill -9 {PID}
```

### Erro: "Database 'restaurante_pampulha' doesn't exist"
- Execute o `schema.sql` novamente
- Verifique em MySQL: `SHOW DATABASES;`

### Flutter não conecta com API
- Verificar se Backend está rodando
- Verificar URL em `api_config.dart`
- Verificar firewall do computador
- Em emulador Android, use `10.0.2.2` em vez de `localhost`

---

## 📚 Próximas Etapas

1. ✅ Backend: Implementar Controllers e Services
2. ✅ Desktop: Criar tela de Login
3. ✅ Mobile: Criar tela de Login
4. ✅ Testes: Validar autenticação
5. ✅ Sincronização: Testar entre plataformas

---

## 📞 Comandos Úteis

```powershell
# Verificar versão .NET
dotnet --version

# Verificar versão Flutter
flutter --version

# Restaurar pacotes
dotnet restore
flutter pub get

# Limpar cache
dotnet clean
flutter clean

# Atualizar pacotes
dotnet add package {nome}
flutter pub upgrade

# Rodar testes
dotnet test
flutter test
```

---

## ✨ Dicas Importantes

1. **Sempre mantenha o Backend rodando** enquanto testa Desktop/Mobile
2. **Mude a senha padrão** após o primeiro login
3. **Guarde seu JWT Secret** em um lugar seguro
4. **Use HTTPS em produção** (não apenas HTTP)
5. **Faça backup regularmente** do seu banco de dados

---

**Sucesso! 🎉 Seu projeto está pronto para desenvolvimento!**
