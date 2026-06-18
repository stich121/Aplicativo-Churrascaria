# 🎨 Wireframes Visuais - Sistema de Reservas

Visualização de como as telas do sistema vão ficar.

---

## 🔐 TELA 1: LOGIN

```
┌────────────────────────────────────────────────────┐
│                                                    │
│         CHURRASCARIA PAMPULHA - LOGIN              │
│                                                    │
│        [Logo/Imagem do Restaurante]                │
│                                                    │
│        ┌────────────────────────────────┐          │
│        │  Email ou Usuário              │          │
│        │  [______________________]      │          │
│        │                                │          │
│        │  Senha                         │          │
│        │  [______________________]      │          │
│        │                                │          │
│        │  ☐ Manter-me conectado        │          │
│        │                                │          │
│        │  [    ENTRAR    ]  [Cancelar]  │          │
│        │                                │          │
│        │  Recuperar Senha? Clique Aqui  │          │
│        └────────────────────────────────┘          │
│                                                    │
│              Versão 1.0 - 2026                    │
│                                                    │
└────────────────────────────────────────────────────┘

DADOS ESPERADOS:
  Email: admin@pampulha.com.br
  Senha: ••••••••
  
PRÓXIMO: Menu Principal (varia por nível)
```

---

## 🏠 TELA 2: MENU PRINCIPAL

### NÍVEL 1 - COLABORADOR
```
┌─────────────────────────────────────────────────────┐
│  BEM-VINDO, MARIA!                          🔐 Sair │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Menu Principal - Colaborador (Nível 1)           │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 🪑 GERENCIAR MESAS                          │  │
│  │                                              │  │
│  │  [Adicionar Mesa]  [Remover Mesa]           │  │
│  │  [Listar Mesas]    [Editar Mesa]            │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 📝 GERENCIAR RESERVAS                       │  │
│  │                                              │  │
│  │  [Nova Reserva]    [Ver Reservas]           │  │
│  │  [Editar Reserva]  [Cancelar Reserva]       │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 📊 CONSULTAS                                │  │
│  │                                              │  │
│  │  [Disponibilidade]  [Histórico]             │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
└─────────────────────────────────────────────────────┘
```

### NÍVEL 2 - GERENTE
```
┌─────────────────────────────────────────────────────┐
│  BEM-VINDO, GERENTE!                        🔐 Sair │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Menu Principal - Gerente (Nível 2)               │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 🪑 GERENCIAR MESAS                          │  │
│  │ (Tudo do Colaborador)                       │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 📝 GERENCIAR RESERVAS                       │  │
│  │ (Tudo do Colaborador)                       │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 📊 RELATÓRIOS E ANÁLISES ⭐ NOVO             │  │
│  │                                              │  │
│  │  [Ocupação Diária] [Taxa Cancelamento]      │  │
│  │  [Histórico Ações] [Filtrar por Data]       │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ ⚙️ CONFIGURAÇÕES ⭐ NOVO                      │  │
│  │                                              │  │
│  │  [Políticas de Reserva] [Ver Logs]          │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
└─────────────────────────────────────────────────────┘
```

### NÍVEL 3 - DONO
```
┌─────────────────────────────────────────────────────┐
│  BEM-VINDO, ADMINISTRADOR!                  🔐 Sair │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Menu Principal - Dono (Nível 3)                  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 🪑 GERENCIAR MESAS                          │  │
│  │ (Tudo do Colaborador)                       │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 📝 GERENCIAR RESERVAS                       │  │
│  │ (Tudo do Colaborador)                       │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 📊 RELATÓRIOS E ANÁLISES                    │  │
│  │ (Tudo do Gerente)                           │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ ⚙️ CONFIGURAÇÕES                             │  │
│  │ (Tudo do Gerente)                           │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 👥 GERENCIAR USUÁRIOS ⭐ NOVO               │  │
│  │                                              │  │
│  │  [Adicionar Usuário] [Listar Usuários]      │  │
│  │  [Editar Usuário]    [Remover Usuário]      │  │
│  │  [Mudar Nível]       [Desativar Conta]      │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ 🏢 CONFIGURAÇÕES DO RESTAURANTE ⭐ NOVO     │  │
│  │                                              │  │
│  │  [Horários] [Feriados] [Backup] [Relatórios]│  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 🪑 TELA 3: LISTAR MESAS

```
┌─────────────────────────────────────────────────────┐
│  MESAS                                      🔐 Sair │
├─────────────────────────────────────────────────────┤
│                                                     │
│  [+ Adicionar Mesa]  Filtrar: [Área ▼]             │
│  Status: [Todos ▼]                                │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ Mesa │ Nº  │ Cadeiras │ Área    │ Status    │  │
│  ├──────┼─────┼──────────┼─────────┼───────────┤  │
│  │  1   │  1  │    4     │ Área 1  │ ✅ Livre  │  │
│  │  2   │  2  │    4     │ Área 1  │ ✅ Livre  │  │
│  │  3   │  3  │    4     │ Área 1  │ 🔴 Ocupada│  │
│  │  4   │  4  │    4     │ Área 1  │ ⚠️ Manutenção│
│  │  5   │  5  │    4     │ Área 1  │ ✅ Livre  │  │
│  │ ... até 80 mesas ...                        │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  Total: 80 mesas │ Disponíveis: 65 │ Ocupadas: 10 │
│                                                     │
│  [Anterior] Página 1/8 [Próximo]                  │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 📝 TELA 4: CRIAR/EDITAR RESERVA

```
┌─────────────────────────────────────────────────────┐
│  NOVA RESERVA                               🔐 Sair │
├─────────────────────────────────────────────────────┤
│                                                     │
│  DADOS DO CLIENTE                                  │
│  ┌──────────────────────────────────────────────┐  │
│  │ Nome do Cliente: [_____________________]     │  │
│  │ Telefone:        [_____________________]     │  │
│  │ Email:           [_____________________]     │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  DADOS DA RESERVA                                  │
│  ┌──────────────────────────────────────────────┐  │
│  │ Data:            [20/06/2026 ▼]             │  │
│  │ Hora:            [19:30 ▼]                  │  │
│  │ Qtd de Pessoas:  [_______] (Máx: 80)        │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  SELEÇÃO DE MESAS (Automático)                    │
│  ┌──────────────────────────────────────────────┐  │
│  │ Calculando... 5 pessoas = 2 mesas necessárias
│  │                                              │  │
│  │ Mesas Disponíveis (Área 1):                  │  │
│  │ ☐ Mesa 1 (4 cad.)  ☑ Mesa 5 (4 cad.)        │  │
│  │ ☐ Mesa 2 (4 cad.)  ☑ Mesa 6 (4 cad.)        │  │
│  │ ☑ Mesa 3 (4 cad.)  ☐ Mesa 7 (4 cad.)        │  │
│  │                                              │  │
│  │ Mesas Selecionadas: 3, 5 (Total: 2 mesas)   │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  OBSERVAÇÕES                                       │
│  ┌──────────────────────────────────────────────┐  │
│  │ [_________________________________]         │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│        [CONFIRMAR RESERVA]  [CANCELAR]            │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 📊 TELA 5: VISUALIZAR RESERVAS

```
┌─────────────────────────────────────────────────────┐
│  RESERVAS                                   🔐 Sair │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Filtrar: [Data ▼] [Status ▼]                     │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ ID │ Cliente │ Data │ Hora │ Pes. │ Mesas   │  │
│  ├────┼─────────┼──────┼──────┼─────┼─────────┤  │
│  │ 1  │João Silva│20/06│19:30│ 8  │ 1,2     │  │
│  │ 2  │Maria Ol.│20/06│20:00│ 4  │ 5       │  │
│  │ 3  │Pedro C. │21/06│12:00│12  │11,12,13 │  │
│  │ 4  │Ana Lima │21/06│19:00│ 6  │ 20,21   │  │
│  │... (mais reservas)                         │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  Ações Disponíveis:                               │
│  [Editar Reserva] [Cancelar] [Ver Detalhes]      │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 📅 TELA 6: VERIFICAR DISPONIBILIDADE

```
┌─────────────────────────────────────────────────────┐
│  DISPONIBILIDADE DE MESAS                   🔐 Sair │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Data: [20/06/2026 ▼]  [CONSULTAR]               │
│                                                     │
│  RESUMO DO DIA                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ Total de Mesas:        80                    │  │
│  │ Mesas Disponíveis:     65 ✅                 │  │
│  │ Mesas Ocupadas:        10 🔴                 │  │
│  │ Mesas em Manutenção:    5 ⚠️                 │  │
│  │ Taxa de Ocupação:    12.5% (Baixa)          │  │
│  │ Pessoas Esperadas:    40 👥                  │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  MAPA DE MESAS POR ÁREA                           │
│  ┌──────────────────────────────────────────────┐  │
│  │ Área 1: [✅✅✅🔴✅✅✅✅✅✅]  (9/10 livres)  │  │
│  │ Área 2: [✅✅✅✅✅✅✅✅✅✅]  (10/10 livres) │  │
│  │ Área 3: [✅⚠️✅✅✅✅✅✅✅✅]  (8/10 livres)  │  │
│  │ ... (até 8 áreas)                           │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  Legenda: ✅ Disponível  🔴 Ocupada  ⚠️ Manutenção │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 📊 TELA 7: RELATÓRIOS (Nível 2+)

### Ocupação Diária
```
┌─────────────────────────────────────────────────────┐
│  RELATÓRIO - OCUPAÇÃO DIÁRIA                🔐 Sair │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Data: [20/06/2026 ▼]  [GERAR RELATÓRIO]         │
│                                                     │
│  ESTATÍSTICAS                                      │
│  ┌──────────────────────────────────────────────┐  │
│  │ Total de Mesas:          80                  │  │
│  │ Mesas Ocupadas:          25  (31.25%)        │  │
│  │ Mesas Disponíveis:       50  (62.5%)         │  │
│  │ Mesas em Manutenção:      5  (6.25%)         │  │
│  │ Taxa de Ocupação:              31.25% 📈    │  │
│  │ Pessoas Esperadas:            100 👥        │  │
│  │ Reservas Confirmadas:          12             │  │
│  │ Reservas Canceladas:            2             │  │
│  │ Taxa de Cancelamento:        14.3%            │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  GRÁFICO DE OCUPAÇÃO (por hora)                   │
│  ┌──────────────────────────────────────────────┐  │
│  │ 100% │                 ╱╲                     │  │
│  │  80% │        ╱╲      ╱  ╲                   │  │
│  │  60% │       ╱  ╲    ╱    ╲   ╱╲             │  │
│  │  40% │      ╱    ╲  ╱      ╲ ╱  ╲            │  │
│  │  20% │  ___╱      ╲╱        ╲╱    ╲___       │  │
│  │   0% │  11h 12h 13h 14h 15h 16h 17h 18h     │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  [Exportar PDF] [Imprimir] [Voltar]              │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 👥 TELA 8: GERENCIAR USUÁRIOS (Nível 3)

```
┌─────────────────────────────────────────────────────┐
│  USUÁRIOS                                   🔐 Sair │
├─────────────────────────────────────────────────────┤
│                                                     │
│  [+ Adicionar Usuário]  Nível: [Todos ▼]          │
│                                                     │
│  ┌──────────────────────────────────────────────┐  │
│  │ ID│ Nome │ Email │ Nível │ Status │ Ações  │  │
│  ├──┼──────┼───────┼───────┼────────┼────────┤  │
│  │ 1 │Admin │admin@ │ Dono  │ Ativo  │✏️ 🗑️  │  │
│  │ 2 │Gerente│gerente│Gerente│ Ativo │✏️ 🗑️  │  │
│  │ 3 │Maria │maria@ │Colaborador│Ativo│✏️ 🗑️  │  │
│  │ 4 │João  │joao@  │Colaborador│Inativo│✏️ 🗑️ │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  Total: 4 usuários │ Ativos: 3 │ Inativos: 1     │
│                                                     │
│  [Editar Usuário Selecionado] [Desativar]        │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 🏪 Dados das Mesas (Visão Simplificada)

```
ÁREAS DO RESTAURANTE:

┌─────────────────────────────────────────────────┐
│ ÁREA 1 (Mesas 1-10)                             │
│ ┌──┬──┬──┬──┬──┐  Tipo: Mesas de 4 cadeiras  │
│ │1 │2 │3 │4 │5 │  Status: 3 Livres, 2 Ocupadas│
│ ├──┼──┼──┼──┼──┤  Taxa: 40% de ocupação     │
│ │6 │7 │8 │9 │10│                            │
│ └──┴──┴──┴──┴──┘                             │
└─────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────┐
│ ÁREA 2 (Mesas 11-20)                            │
│ ┌──┬──┬──┬──┬──┐  Tipo: Mesas de 4 cadeiras  │
│ │11│12│13│14│15│  Status: 10 Livres          │
│ ├──┼──┼──┼──┼──┤  Taxa: 0% de ocupação      │
│ │16│17│18│19│20│                            │
│ └──┴──┴──┴──┴──┘                             │
└─────────────────────────────────────────────────┘

... (ÁREA 3 até ÁREA 8 seguem o mesmo padrão)
```

---

## 🔐 Sistema de Login - Fluxo

```
ENTRADA
   │
   ▼
┌─────────────────────────────┐
│ Tela de Login               │
│ Email: [__________]         │
│ Senha: [__________]         │
└─────────────────────────────┘
   │
   ├─ VALIDAÇÃO ─────────────────┐
   │                             │
   ▼                             │
┌─────────────────────────────┐  │
│ Email/Senha Corretos? ──────┼──┼──► NÃO ──┐
└─────────────────────────────┘  │        │
   │ SIM                         │        │
   ▼                             │        ▼
┌─────────────────────────────┐  │   ┌──────────────┐
│ Gerar Token JWT             │  │   │ Erro: Tente  │
│ Armazenar Token Local       │  │   │ Novamente    │
└─────────────────────────────┘  │   └──────────────┘
   │                             │        │
   ▼                             └────────┴── loop
┌─────────────────────────────┐
│ Carregar Nível do Usuário   │
└─────────────────────────────┘
   │
   ▼
┌─────────────────────────────┐
│ Exibir Menu Apropriado      │
│ Nível 1, 2 ou 3             │
└─────────────────────────────┘
   │
   ▼
  ✅ SUCESSO
```

---

## 💾 Estrutura de Dados - Resumo

```
┌──────────────────────┐
│   USUÁRIOS (3)       │
├──────────────────────┤
│ ID | Nome | Email   │
│  1 | Admin| admin@  │
│  2 | Gerente|ger@  │
│  3 | Colaborador|col@│
└──────────────────────┘
        │
        │ FK
        ▼
┌──────────────────────────────┐
│   RESERVAS (3)               │
├──────────────────────────────┤
│ ID | User_ID | Data | Pessoas│
│  1 |    1    |20/06 |   8    │
│  2 |    2    |20/06 |   4    │
│  3 |    3    |21/06 |  12    │
└──────────────────────────────┘
        │
        │ M:M
        ▼
┌──────────────────────────────┐
│  RESERVAS_MESAS (M:M)        │
├──────────────────────────────┤
│ ReservaID | MesaID           │
│     1     |  1,2             │
│     2     |  5               │
│     3     | 11,12,13         │
└──────────────────────────────┘
        │
        │ FK
        ▼
┌──────────────────────────────┐
│   MESAS (80)                 │
├──────────────────────────────┤
│ ID | Número | Cadeiras| Área │
│  1 |   1    |   4    | Área1│
│  2 |   2    |   4    | Área1│
│ ... até 80 mesas ...          │
└──────────────────────────────┘
```

---

## 📋 Resumo Visual dos Níveis

```
COLABORADOR (Nível 1)
└─ Mesas: Ver, Adicionar, Editar, Deletar
└─ Reservas: Ver, Criar, Editar, Cancelar
└─ Consultas: Disponibilidade, Histórico

GERENTE (Nível 2)
└─ [Tudo do Colaborador]
└─ Relatórios: Ocupação, Taxa de Cancelamento
└─ Histórico: Ações de Colaboradores
└─ Configurações: Políticas de Reserva

DONO (Nível 3)
└─ [Tudo do Gerente]
└─ Usuários: Adicionar, Editar, Remover
└─ Configurações Avançadas: Horários, Feriados, Backups
└─ Relatórios Financeiros: Receita, Performance
```

---

## 📱 Diferenças Entre Plataformas

### DESKTOP (C# .NET)
- Interface completa com menus
- Acesso a relatórios detalhados
- Gráficos e análises
- Exportar PDF/Excel
- Melhor para gerenciamento

### MOBILE (Flutter)
- Interface simplificada
- Acesso rápido às principais funções
- Consultar disponibilidade
- Criar/cancelar reservas
- Melhor para colaboradores em movimento
- Notificações de reservas

---

**Próximos Passos**: Use este wireframe como referência ao implementar as telas!
