# ✅ Checklist de Desenvolvimento

Use este checklist para acompanhar seu progresso no projeto.

---

## 📋 FASE 1: SETUP BASE ✅ COMPLETO

- [x] Estrutura de diretórios criada
- [x] Schema SQL criado
- [x] Documentação de API (25+ endpoints)
- [x] Documentação de BD (ER, queries, views)
- [x] README.md criado
- [x] SETUP.md criado
- [x] PROJECT_INFO.md criado
- [x] NEXT_STEPS.md criado
- [x] .gitignore criado
- [x] Plano de desenvolvimento definido

---

## 🚀 FASE 2: BACKEND ASP.NET CORE

### 2.1 Configuração Inicial
- [ ] MySQL 8.0+ instalado e rodando
- [ ] .NET 6.0+ instalado
- [ ] schema.sql executado no BD
- [ ] Database restaurante_pampulha criada com sucesso
- [ ] Projeto ASP.NET Core criado
- [ ] Dependências NuGet instaladas
- [ ] appsettings.json configurado com connection string
- [ ] JWT secret configurado
- [ ] Projeto roda com `dotnet run`
- [ ] Swagger UI acessível em http://localhost:5000/swagger

### 2.2 Models (Entidades)
- [ ] Usuario.cs criado
- [ ] Mesa.cs criado
- [ ] Reserva.cs criado
- [ ] LoginRequest.cs criado
- [ ] LoginResponse.cs criado

### 2.3 DbContext (Entity Framework)
- [ ] ApplicationDbContext.cs criado
- [ ] DbSet<Usuario> configurado
- [ ] DbSet<Mesa> configurado
- [ ] DbSet<Reserva> configurado
- [ ] DbSet<HistoricoAcao> configurado
- [ ] Migrações criadas
- [ ] Migrations aplicadas ao BD

### 2.4 Authentication/Authorization
- [ ] JwtMiddleware implementado
- [ ] AuthService criado
- [ ] Password hashing com Bcrypt funcionando
- [ ] JWT token generation funcionando
- [ ] Token validation working
- [ ] [Authorize] attributes aplicados aos controllers

### 2.5 Controllers
- [ ] AuthController criado (login, logout)
- [ ] MesasController criado (CRUD completo)
- [ ] ReservasController criado (CRUD + disponibilidade)
- [ ] UsuariosController criado (CRUD - apenas Nível 3)
- [ ] RelatoriosController criado (ocupação, histórico)
- [ ] ConfiguracoesController criado (get/update - apenas Nível 3)

### 2.6 Services (Lógica de Negócio)
- [ ] AuthService implementado
- [ ] UsuarioService implementado
- [ ] MesaService implementado
- [ ] ReservaService implementado (com cálculo de mesas)
- [ ] DisponibilidadeService implementado
- [ ] RelatorioService implementado

### 2.7 Testes
- [ ] Testar Login com admin
- [ ] Testar Listar Mesas
- [ ] Testar Criar Reserva
- [ ] Testar Cálculo de Mesas Necessárias
- [ ] Testar Disponibilidade por Data
- [ ] Testar Permissões por Nível
- [ ] Testar Histórico de Ações

---

## 💻 FASE 3: DESKTOP APP (C# .NET)

### 3.1 Configuração Inicial
- [ ] Projeto Windows Forms criado
- [ ] ApiClient.cs criado
- [ ] appsettings.json configurado
- [ ] Projeto compila sem erros

### 3.2 Forms Principais
- [ ] LoginForm criado
- [ ] MainForm criado (menu por nível)
- [ ] MesasForm criado (listar, criar, editar, deletar)
- [ ] ReservasForm criado (listar, criar, editar, deletar)
- [ ] UsuariosForm criado (apenas Nível 3)
- [ ] RelatoriosForm criado (ocupação, histórico)
- [ ] DisponibilidadeForm criado (consultar por data)

### 3.3 Integração com API
- [ ] ApiClient comunica com Backend
- [ ] Autenticação JWT integrada
- [ ] Tokens armazenados corretamente
- [ ] Renovação de token implementada

### 3.4 Testes
- [ ] Login funciona
- [ ] Listar mesas funciona
- [ ] Criar reserva funciona
- [ ] Menu por nível funciona corretamente
- [ ] Relatórios carregam corretamente

---

## 📱 FASE 4: MOBILE APP (FLUTTER)

### 4.1 Configuração Inicial
- [ ] Projeto Flutter criado
- [ ] pubspec.yaml configurado
- [ ] Dependências instaladas (http, provider, shared_preferences)
- [ ] Flutter Doctor passou

### 4.2 Services
- [ ] ApiService criado
- [ ] AuthService criado
- [ ] MesaService criado
- [ ] ReservaService criado

### 4.3 Screens Principais
- [ ] LoginScreen criado
- [ ] HomeScreen criado (menu por nível)
- [ ] MesasScreen criado
- [ ] ReservasScreen criado
- [ ] UsuariosScreen criado (apenas Nível 3)
- [ ] RelatoriosScreen criado
- [ ] DisponibilidadeScreen criado

### 4.4 State Management
- [ ] Provider configurado
- [ ] AuthProvider criado
- [ ] MesaProvider criado
- [ ] ReservaProvider criado
- [ ] Sincronização de estado funcionando

### 4.5 Testes
- [ ] Login funciona
- [ ] Listar mesas funciona
- [ ] Criar reserva funciona
- [ ] Menu por nível funciona
- [ ] Aplicativo roda no emulador/dispositivo

---

## 🧪 FASE 5: TESTES E REFINEMENTS

### 5.1 Testes Backend
- [ ] Testes unitários dos Services
- [ ] Testes de integração dos Controllers
- [ ] Testes de autenticação
- [ ] Testes de permissões por nível
- [ ] Cobertura de testes >= 80%

### 5.2 Testes Desktop
- [ ] Testes de UI (forms carregam corretamente)
- [ ] Testes de integração com API
- [ ] Teste de offline (cache local)
- [ ] Teste de performance

### 5.3 Testes Mobile
- [ ] Testes de UI no emulador
- [ ] Testes em dispositivo real
- [ ] Teste de performance
- [ ] Teste de bateria/dados

### 5.4 Testes de Funcionalidade Completa
- [ ] Login (todos os níveis)
- [ ] CRUD Mesas (Nível 1+)
- [ ] CRUD Reservas (Nível 1+)
- [ ] Cálculo de Mesas Automático
- [ ] Disponibilidade por Data
- [ ] CRUD Usuários (Nível 3)
- [ ] Relatórios (Nível 2+)
- [ ] Histórico de Ações (auditoria)

### 5.5 Sincronização Entre Plataformas
- [ ] Desktop e Mobile mostram mesmos dados
- [ ] Ações em uma plataforma refletem em outra
- [ ] Autenticação sincronizada

### 5.6 Segurança
- [ ] SQL Injection testado
- [ ] XSS testado
- [ ] CSRF testado
- [ ] Rate limiting testado
- [ ] Validação de entrada robusta

### 5.7 Performance
- [ ] API responde em < 200ms
- [ ] Desktop carrega dados em < 1s
- [ ] Mobile carrega dados em < 2s
- [ ] Queries do BD otimizadas

### 5.8 Documentação Final
- [ ] README atualizado
- [ ] API.md atualizado com versão final
- [ ] DATABASE.md atualizado
- [ ] Guia de usuário escrito
- [ ] Guia de administrador escrito

---

## 🚀 PRÉ-PRODUÇÃO

- [ ] Backup automático do BD configurado
- [ ] Logs estruturados implementados
- [ ] Monitoramento de erros (ex: Sentry)
- [ ] HTTPS configurado
- [ ] CORS ajustado para produção
- [ ] Variáveis de ambiente configuradas
- [ ] Database migrations testadas
- [ ] Plano de disaster recovery definido

---

## 📊 ESTATÍSTICAS

| Item | Meta | Status |
|------|------|--------|
| Endpoints API | 25+ | ✅ Documentado |
| Tabelas BD | 6 | ✅ Criado |
| Views BD | 2 | ✅ Criado |
| Controllers | 6 | ⏳ Próximo |
| Services | 6 | ⏳ Próximo |
| Forms Desktop | 7 | ⏳ Próximo |
| Screens Mobile | 7 | ⏳ Próximo |
| Cobertura Testes | 80%+ | ⏳ Próximo |

---

## 🎯 Próximos Passos Imediatos

1. **Agora**: Ler NEXT_STEPS.md
2. **Próximo**: Executar Passos 1-6 de NEXT_STEPS.md
3. **Depois**: Comece Fase 2 (Backend)

---

## 📝 Notas

- Use este checklist para não perder o progresso
- Marque itens conforme avança
- Se travou, consulte as documentações
- Se precisar de ajuda, tenho tudo documentado

---

**Data de Início**: 2026-06-17  
**Versão**: 1.0.0 (MVP)  
**Status**: Em Desenvolvimento

✨ **Você tem tudo para começar!** ✨
