# 📋 Informações do Projeto

## Projeto: Sistema de Reservas - Churrascaria Pampulha

**Status**: MVP em desenvolvimento  
**Versão**: 1.0.0  
**Data de Criação**: 2026-06-17  
**Desenvolvedor**: Seu Nome

---

## 🎯 Objetivo do Projeto

Criar um sistema completo de gerenciamento de reservas para a **Churrascaria Pampulha** com:
- 80 mesas de 4 cadeiras
- Suporte a múltiplas plataformas (Desktop, Mobile)
- Sistema de permissões por nível de usuário
- Banco de dados robusto com auditoria

---

## 👥 Equipe de Acesso

### Nível 3 - Dono (Administrador)
- **Email**: admin@pampulha.com.br
- **Senha**: admin123 *(MUDE APÓS PRIMEIRO LOGIN)*
- **Funções**: Gerenciar tudo, adicionar usuários, configurações

### Nível 2 - Gerente
- *Será criado durante o desenvolvimento*
- **Funções**: Ver tudo do Nível 1 + Relatórios + Auditoria

### Nível 1 - Colaborador
- *Será criado durante o desenvolvimento*
- **Funções**: Gerenciar mesas e reservas

---

## 🛠️ Stack Tecnológico

| Componente | Tecnologia | Versão |
|------------|-----------|--------|
| Backend | ASP.NET Core | 6.0+ |
| Desktop | C# .NET | 6.0+ |
| Mobile | Flutter | Latest |
| Banco de Dados | MySQL | 8.0+ |
| Autenticação | JWT | - |
| Hash Senhas | Bcrypt | - |

---

## 📁 Estrutura do Projeto

```
Aplicativo carretão/
├── backend/                    # API Rest
│   ├── RestauranteAPI/
│   └── Database/
├── desktop/                    # Aplicação Windows
│   └── RestauranteDesktop/
├── mobile/                     # Aplicação Android/iOS
│   └── restaurante_app/
├── docs/                       # Documentação
├── README.md                   # Overview do projeto
├── SETUP.md                    # Guia de setup
├── .gitignore                  # Git ignore rules
└── PROJECT_INFO.md             # Este arquivo
```

---

## 🔌 Conexões & Acessos

### Banco de Dados
- **Host**: localhost
- **Port**: 3306
- **User**: root
- **Database**: restaurante_pampulha
- **Collation**: utf8mb4_unicode_ci

### Backend API
- **URL Local**: http://localhost:5000
- **API Base**: http://localhost:5000/api
- **Swagger UI**: http://localhost:5000/swagger
- **Port**: 5000 ou 5001 (HTTPS)

### Frontend Desktop
- **Type**: Windows Forms / WPF
- **Framework**: .NET 6+
- **Port**: Local (não usa porta de rede)

### Mobile App
- **Type**: Flutter (Android/iOS)
- **Emulador Android**: 10.0.2.2:5000 (para API local)

---

## 📊 Banco de Dados - Informações Rápidas

### Tabelas Principais
1. **usuarios** - 1 admin (nível 3)
2. **mesas** - 80 mesas pré-criadas
3. **reservas** - Histórico de reservas
4. **reservas_mesas** - Relacionamento M2M
5. **historico_acoes** - Auditoria completa
6. **configuracoes** - Settings do restaurante

### Configurações Padrão
- Total de Mesas: 80
- Cadeiras por Mesa: 4
- Horário de Abertura: 11:00
- Horário de Fechamento: 23:00
- Tempo Mínimo de Reserva: 30 minutos
- Antecedência Mínima: 2 horas

---

## 🔐 Segurança

### Autenticação
- JWT (JSON Web Tokens)
- Expiração: 24 horas
- Storage: Browser Local Storage / Shared Preferences

### Senhas
- Hash: Bcrypt (bcrypt.net-next)
- Nunca armazenar em texto plano

### CORS
- Configurado para localhost durante desenvolvimento
- Atualizar antes de produção

### Auditoria
- Todas as ações registradas em `historico_acoes`
- Rastreamento: usuário, tabela, ação, timestamp

---

## 📱 Funcionalidades por Plataforma

### Desktop (C#/.NET)
✅ Login com JWT  
✅ Gerenciamento de Mesas (CRUD)  
✅ Gerenciamento de Reservas (CRUD)  
✅ Dashboard com disponibilidade  
✅ Telas por nível de acesso  
✅ Relatórios  

### Mobile (Flutter)
✅ Login com JWT  
✅ Consultar disponibilidade  
✅ Criar/cancelar reservas  
✅ Notificações  
✅ Interface responsiva  

### Backend (API)
✅ Autenticação JWT  
✅ CRUD completo  
✅ Cálculo de mesas automático  
✅ Endpoints de relatórios  
✅ Auditoria  

---

## 🚀 Próximas Fases

### Fase 2: Backend API
- [ ] Controllers (Auth, Mesas, Reservas, Usuários, Relatórios)
- [ ] Services (Lógica de negócio)
- [ ] Entity Framework com MySQL
- [ ] Middlewares de autenticação
- [ ] Validações

### Fase 3: Desktop UI
- [ ] Forms principais
- [ ] ApiClient para comunicação
- [ ] Layout por nível de acesso
- [ ] Gráficos e relatórios

### Fase 4: Mobile App
- [ ] Screens principais
- [ ] ApiService para comunicação
- [ ] State management (Provider)
- [ ] Validações locais

### Fase 5: Testes e Deploy
- [ ] Testes unitários
- [ ] Testes de integração
- [ ] Performance testing
- [ ] Documentação final

---

## 📝 Arquivos Importantes

| Arquivo | Descrição |
|---------|-----------|
| `README.md` | Overview do projeto |
| `SETUP.md` | Guia passo-a-passo de setup |
| `docs/API.md` | Documentação completa da API |
| `docs/DATABASE.md` | Estrutura e queries úteis do BD |
| `backend/Database/schema.sql` | Script SQL de criação |
| `PROJECT_INFO.md` | Este arquivo |

---

## 🔧 Comandos Úteis

### Backend
```powershell
cd backend/RestauranteAPI
dotnet run                    # Rodar servidor
dotnet test                   # Rodar testes
dotnet publish                # Publicar release
```

### Desktop
```powershell
cd desktop/RestauranteDesktop
dotnet run                    # Rodar aplicação
dotnet build                  # Build
```

### Mobile
```bash
cd mobile/restaurante_app
flutter run                   # Rodar no emulador
flutter build apk             # Build APK
flutter build ios             # Build iOS
```

---

## 📞 Contatos & Recursos

### Documentação Oficial
- .NET: https://docs.microsoft.com/dotnet/
- Flutter: https://flutter.dev/docs/
- MySQL: https://dev.mysql.com/doc/
- JWT: https://jwt.io/

### Ferramentas Recomendadas
- **API Testing**: Postman (https://www.postman.com/)
- **DB Management**: MySQL Workbench
- **IDE**: Visual Studio 2022 / VS Code
- **Version Control**: Git / GitHub

---

## 📊 Métricas do Projeto

| Métrica | Valor |
|---------|-------|
| Total de Mesas | 80 |
| Cadeiras por Mesa | 4 |
| Niveis de Acesso | 3 |
| Tabelas do BD | 6 |
| Views do BD | 2 |
| Endpoints da API | 25+ |

---

## 🎓 Padrões de Código

### C# / .NET
- **Pattern**: MVC (Model-View-Controller)
- **Naming**: PascalCase para classes, camelCase para propriedades
- **Async**: Sempre usar async/await
- **Logging**: Microsoft.Extensions.Logging

### Flutter
- **Pattern**: BLoC / Provider para state management
- **Naming**: snake_case para arquivos, camelCase para variáveis
- **Async**: Usar Future/async-await
- **Null Safety**: Ativar (non-nullable by default)

### SQL
- **Naming**: snake_case para colunas/tabelas
- **Indices**: Criar em colunas frequentemente consultadas
- **Foreign Keys**: Sempre definir ON DELETE/UPDATE

---

## 🔒 Checklist de Segurança (antes de produção)

- [ ] Mudar senha admin padrão
- [ ] Configurar CORS para domínios específicos
- [ ] Usar HTTPS (SSL/TLS)
- [ ] Configurar variáveis de ambiente
- [ ] Backup automático do banco de dados
- [ ] Implementar rate limiting
- [ ] Validar todas as entradas do usuário
- [ ] Teste de penetração
- [ ] Documentar políticas de segurança

---

## 📈 Plano de Crescimento Futuro

### MVP (Versão 1.0)
- Login, CRUD básico, relatórios simples

### Versão 1.1
- Relatórios avançados, export de dados, integração com WhatsApp

### Versão 1.2
- Sistema de pagamento, agenda integrada, app web

### Versão 2.0
- IA para previsão de ocupação, sistema de fidelização

---

## 🐛 Reportar Bugs

Se encontrar problemas:
1. Anote os passos para reproduzir
2. Copie mensagens de erro
3. Verifique logs do servidor
4. Crie um issue no repositório

---

## 📅 Timeline Estimado

- **Fase 1 (Setup)**: ✅ Completo (2026-06-17)
- **Fase 2 (Backend)**: ~2 semanas
- **Fase 3 (Desktop)**: ~2 semanas
- **Fase 4 (Mobile)**: ~2 semanas
- **Fase 5 (Testes)**: ~1 semana

**Total Estimado**: ~7-8 semanas

---

## 💡 Notas Importantes

1. **Sempre testar localmente** antes de fazer deploy
2. **Manter backup** regular do banco de dados
3. **Documentar mudanças** no código (comentários, commits)
4. **Usar versionamento** semântico (major.minor.patch)
5. **Testar em múltiplos navegadores/dispositivos**

---

**Última atualização**: 2026-06-17  
**Versão**: 1.0.0-setup
