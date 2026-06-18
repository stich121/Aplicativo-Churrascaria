# Sistema de Reservas - Churrascaria Pampulha

Aplicativo de gerenciamento de reservas para a Churrascaria Pampulha com suporte a múltiplas plataformas e níveis de acesso.

## 📱 Plataformas

- **Desktop**: C# .NET (Windows Forms/WPF)
- **Mobile**: Flutter (APK para Android/iOS)
- **Backend**: ASP.NET Core REST API
- **Banco de Dados**: MySQL

## 🔐 Níveis de Acesso

### Nível 1 - Colaborador
- Gerenciar mesas (adicionar/remover)
- Gerenciar reservas (adicionar/remover)
- Escolher data e hora da reserva
- Indicar quantidade de pessoas
- Ver disponibilidade de mesas por dia
- Cálculo automático de mesas necessárias

### Nível 2 - Gerente
- Todas as funcionalidades do Nível 1
- Relatórios de ocupação diária
- Ver histórico de ações dos colaboradores
- Configurar políticas de reserva
- Exportar dados

### Nível 3 - Dono
- Todas as funcionalidades dos Níveis 1 e 2
- Adicionar/remover gerentes e colaboradores
- Configurações do restaurante
- Relatórios financeiros e de desempenho

## 📋 Estrutura do Projeto

```
Aplicativo carretão/
├── backend/                 # API Rest em ASP.NET Core
│   ├── RestauranteAPI/     # Projeto principal
│   └── Database/           # Scripts SQL
├── desktop/                # Aplicação Desktop em C#
│   └── RestauranteDesktop/
├── mobile/                 # Aplicação Mobile em Flutter
│   └── restaurante_app/
└── docs/                   # Documentação
```

## 🚀 Setup Inicial

### 1. Banco de Dados

1. Abra o MySQL Workbench ou cliente MySQL
2. Execute o arquivo `backend/Database/schema.sql`
3. Verifique se o banco de dados `restaurante_pampulha` foi criado com sucesso

**Credenciais Padrão:**
- Email: `admin@pampulha.com.br`
- Senha: `admin123` (MUDE APÓS O PRIMEIRO LOGIN!)
- Nível: 3 (Dono)

### 2. Backend (ASP.NET Core)

```bash
cd backend/RestauranteAPI
dotnet new webapi -n RestauranteAPI
dotnet add package MySql.EntityFrameworkCore
dotnet add package BCrypt.Net-Next
dotnet add package System.IdentityModel.Tokens.Jwt
```

### 3. Desktop (C#)

```bash
cd desktop/RestauranteDesktop
dotnet new winforms -n RestauranteDesktop
dotnet add package HttpClientFactory
```

### 4. Mobile (Flutter)

```bash
cd mobile/restaurante_app
flutter create restaurante_app
flutter pub add http dio provider
```

## 📊 Banco de Dados

### Tabelas Principais
- **usuarios**: Usuários do sistema com níveis de acesso
- **mesas**: 80 mesas com 4 cadeiras cada
- **reservas**: Registros de reservas
- **reservas_mesas**: Relacionamento entre reservas e mesas
- **historico_acoes**: Auditoria de todas as ações
- **configuracoes**: Configurações do restaurante

### Visualizações
- **vw_reservas_com_mesas**: Reservas com detalhes de mesas
- **vw_mesas_disponibilidade**: Status de disponibilidade das mesas

## 🔌 Autenticação

- **Método**: JWT (JSON Web Tokens)
- **Hash de Senhas**: Bcrypt
- **Token Expiration**: 24 horas

## 📝 Documentação

- [API.md](docs/API.md) - Endpoints da API
- [DATABASE.md](docs/DATABASE.md) - Estrutura do banco de dados

## 🛠️ Desenvolvimento

### Requisitos
- .NET 6.0+
- Node.js 16+
- Flutter SDK
- MySQL 8.0+
- Visual Studio 2022 ou VS Code

### Ambiente de Desenvolvimento

1. Clone/baixe o repositório
2. Configure as credenciais do banco de dados
3. Execute o schema SQL
4. Configure a connection string em `appsettings.json`
5. Inicie o backend: `dotnet run`
6. Inicie o desktop/mobile conforme necessário

## 🧪 Testes

- Testar login com diferentes níveis
- Testar CRUD de mesas
- Testar CRUD de reservas
- Testar cálculo automático de mesas necessárias
- Testar disponibilidade de mesas
- Verificar sincronização entre plataformas

## 📱 Informações do Restaurante

**Churrascaria Pampulha**
- Total de Mesas: 80
- Cadeiras por Mesa: 4
- Áreas: 8 áreas (10 mesas cada)

## 🔒 Segurança

- Validação de permissões por nível em cada endpoint
- Auditoria completa de ações
- Hash de senhas com Bcrypt
- Proteção contra SQL Injection via Entity Framework
- CORS configurado
- Validação de entrada em todos os endpoints

## 📞 Suporte

Para dúvidas ou sugestões, entre em contato com o desenvolvedor.

---

**Versão**: 1.0.0 (MVP)  
**Data**: 2026-06-17  
**Status**: Em Desenvolvimento
