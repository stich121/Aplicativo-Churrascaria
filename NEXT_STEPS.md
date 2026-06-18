# 🚀 Próximos Passos - Comece Aqui!

## ✅ O que já foi feito (Fase 1)

- ✅ Estrutura de diretórios completa
- ✅ Banco de dados configurado (schema.sql)
- ✅ Documentação completa (README, API, DATABASE)
- ✅ Plano detalhado de implementação
- ✅ Segurança definida (JWT + Bcrypt)

---

## 🎯 O que fazer agora (Fase 2 - Backend)

### Passo 1: Prepare seu Computador (15 minutos)

Antes de tudo, instale o necessário:

```powershell
# Verifique se tem .NET 6+
dotnet --version

# Se não tiver, baixe em:
# https://dotnet.microsoft.com/download

# Verifique MySQL
mysql --version

# Se não tiver, baixe em:
# https://dev.mysql.com/downloads/mysql/
```

### Passo 2: Configure o Banco de Dados (10 minutos)

```powershell
# Abra PowerShell como Administrador
# Navegue até a pasta do projeto
cd "H:\Meu Drive\00001 site\Aplicativo carretão"

# Login no MySQL
mysql -u root -p

# No prompt MySQL, execute:
SOURCE backend/Database/schema.sql;

# Verifique se funcionou:
USE restaurante_pampulha;
SHOW TABLES;
SELECT COUNT(*) FROM mesas;
```

### Passo 3: Crie o Projeto ASP.NET Core (10 minutos)

```powershell
cd backend

# Criar novo projeto Web API
dotnet new webapi -n RestauranteAPI -o RestauranteAPI

# Abra a pasta no VS Code ou Visual Studio
code RestauranteAPI
# ou
start RestauranteAPI
```

### Passo 4: Configure as Dependências (5 minutos)

```powershell
cd RestauranteAPI

# Instale os pacotes necessários
dotnet add package Pomelo.EntityFrameworkCore.MySql
dotnet add package System.IdentityModel.Tokens.Jwt
dotnet add package BCrypt.Net-Next
dotnet add package Microsoft.AspNetCore.Mvc.NewtonsoftJson

# Restaure as dependências
dotnet restore
```

### Passo 5: Configure a Connection String (5 minutos)

Abra o arquivo `appsettings.json` e substitua completamente por:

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
    "DefaultConnection": "Server=localhost;Database=restaurante_pampulha;Uid=root;Pwd=SUA_SENHA_MYSQL_AQUI;ConvertZeroDateTime=true;"
  },
  "Jwt": {
    "Secret": "sua_chave_secreta_muito_longa_aqui_com_pelo_menos_32_caracteres_aleatorios",
    "Issuer": "RestauranteAPI",
    "Audience": "RestauranteClients",
    "ExpiryMinutes": 1440
  }
}
```

**⚠️ Importante**: Substitua `SUA_SENHA_MYSQL_AQUI` pela sua senha do MySQL

### Passo 6: Teste se está Funcionando (3 minutos)

```powershell
# Ainda na pasta RestauranteAPI
dotnet run

# Você verá algo como:
# info: Microsoft.Hosting.Lifetime[14]
#       Now listening on: http://localhost:5000
```

Abra no navegador: **http://localhost:5000/swagger**

Se ver a interface Swagger, 🎉 está funcionando!

Press `Ctrl+C` para parar o servidor.

---

## 📝 Próxima Tarefa (Implementação Real)

Agora você tem duas opções:

### Opção A: Implementar do Zero (Recomendado para aprender)
Siga o guia em `docs/API.md` e crie:
1. Models (Usuario.cs, Mesa.cs, Reserva.cs)
2. DbContext (ApplicationDbContext.cs)
3. Controllers (AuthController.cs, MesasController.cs, etc)
4. Services (logica de negócio)

### Opção B: Eu gero o código base
Peça para eu gerar o skeleton completo do backend com:
- Modelos configurados
- DbContext pronto
- Controllers base
- Services base
- Middleware JWT

---

## 📚 Documentação de Referência

Enquanto implementa, consulte:

| Documento | Para |
|-----------|------|
| `docs/API.md` | Spec dos endpoints (o que implementar) |
| `docs/DATABASE.md` | Estrutura do BD (queries, views) |
| `README.md` | Overview geral |
| `PROJECT_INFO.md` | Informações do projeto |

---

## 💡 Dicas Importantes

1. **Mantenha o Backend rodando** enquanto testa
2. **Use Postman/Insomnia** para testar endpoints
3. **Comece simples**: Implemente Auth primeiro, depois Mesas, depois Reservas
4. **Siga o padrão**: Controllers → Services → Models
5. **Teste enquanto implementa** não deixe para o final

---

## ❓ Problemas Comuns?

### "Access denied for user 'root'"
- Verificar senha do MySQL em appsettings.json

### "Port 5000 already in use"
```powershell
netstat -ano | findstr :5000
taskkill /PID {numero_do_pid} /F
```

### "Database doesn't exist"
- Execute o schema.sql novamente

### Swagger não aparece
- Verifique se o projeto está rodando em debug
- Abra exatamente em: http://localhost:5000/swagger

---

## 🎯 Cronograma Estimado

- **Hoje (Fase 1)**: ✅ Completo
- **Próximos passos**: 2-3 semanas
  - Semana 1: Backend API básica
  - Semana 2: Desktop App
  - Semana 3: Mobile App

---

## ✨ Você está Pronto!

Seu projeto está 100% estruturado e documentado.

**Comece pelo Passo 1** (prepare o computador) e vá seguindo até o **Passo 6**.

Depois, escolha entre Opção A (implementar) ou Opção B (peça ajuda).

---

**Dúvidas?** Consulte SETUP.md para mais detalhes em cada passo.

**Boa sorte! 🚀**
