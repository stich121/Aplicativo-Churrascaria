# Documentação do Banco de Dados

**Nome do Banco**: `restaurante_pampulha`  
**Engine**: InnoDB  
**Charset**: utf8mb4  
**Collation**: utf8mb4_unicode_ci

---

## 📊 Diagrama Entidade-Relacionamento (ER)

```
┌──────────────────┐
│    usuarios      │
├──────────────────┤
│ id (PK)          │
│ nome             │
│ email (UNIQUE)   │
│ senha_hash       │
│ nivel (1,2,3)    │
│ ativo            │
│ data_criacao     │
└────────┬─────────┘
         │ 1
         │ ├─────────────┐
         │ │             │
    [N]  │ │         [N] │ [1]
    ┌────▼─┴─────┐  ┌───▼──────────┐
    │  reservas  │  │ historico_   │
    ├────────────┤  │ acoes        │
    │ id (PK)    │  ├──────────────┤
    │ usuario_id │──┤ usuario_id   │
    │ data_res.. │  │ tabela       │
    │ hora_res.. │  │ acao         │
    │ qtd_pessoas│  │ dados_ant..  │
    │ nome_cli.. │  │ dados_novos  │
    │ telefone   │  │ data_acao    │
    │ status     │  └──────────────┘
    │ data_cri.. │
    └────┬───────┘
         │ N
         │
    ┌────▼──────────────┐
    │ reservas_mesas    │
    ├───────────────────┤
    │ reserva_id (FK)   │
    │ mesa_id (FK)      │
    └────┬──────────┬───┘
         │          │
    [N]  │      [1] │
         │          │
    ┌────▼──────────▼─┐
    │     mesas       │
    ├─────────────────┤
    │ id (PK)         │
    │ numero (UNIQUE) │
    │ cadeiras        │
    │ area            │
    │ status          │
    │ data_criacao    │
    └─────────────────┘

┌──────────────────┐
│ configuracoes    │
├──────────────────┤
│ id (PK)          │
│ chave (UNIQUE)   │
│ valor            │
│ data_atualizacao │
└──────────────────┘
```

---

## 📋 Tabelas

### 1. **usuarios**
Armazena todos os usuários do sistema com seus níveis de acesso.

| Coluna | Tipo | Constraints | Descrição |
|--------|------|-------------|-----------|
| id | INT | PK, AI | ID único do usuário |
| nome | VARCHAR(100) | NOT NULL | Nome completo |
| email | VARCHAR(100) | NOT NULL, UNIQUE | Email único para login |
| senha_hash | VARCHAR(255) | NOT NULL | Senha com hash bcrypt |
| nivel | INT | NOT NULL | 1=Colaborador, 2=Gerente, 3=Dono |
| ativo | BOOLEAN | DEFAULT TRUE | Status de ativação |
| data_criacao | DATETIME | DEFAULT CURRENT_TIMESTAMP | Data de criação |

**Índices**:
- `idx_email` (email)
- `idx_nivel` (nivel)

**Exemplo**:
```sql
INSERT INTO usuarios (nome, email, senha_hash, nivel)
VALUES ('João Silva', 'joao@pampulha.com.br', '$2y$10$...', 1);
```

---

### 2. **mesas**
Armazena informações das 80 mesas do restaurante.

| Coluna | Tipo | Constraints | Descrição |
|--------|------|-------------|-----------|
| id | INT | PK, AI | ID único da mesa |
| numero | INT | NOT NULL, UNIQUE | Número da mesa (1-80) |
| cadeiras | INT | DEFAULT 4 | Número de cadeiras |
| area | VARCHAR(50) | | Área do restaurante (Área 1-8) |
| status | VARCHAR(20) | DEFAULT 'disponivel' | disponivel, ocupada, manutencao |
| data_criacao | DATETIME | DEFAULT CURRENT_TIMESTAMP | Data de criação |

**Índices**:
- `idx_numero` (numero)
- `idx_status` (status)

**Status Possíveis**:
- `disponivel` - Mesa disponível para reserva
- `ocupada` - Mesa com reserva confirmada
- `manutencao` - Mesa em manutenção

**Exemplo**:
```sql
INSERT INTO mesas (numero, cadeiras, area)
VALUES (1, 4, 'Área 1');
```

---

### 3. **reservas**
Armazena as reservas de mesas feitas pelos clientes.

| Coluna | Tipo | Constraints | Descrição |
|--------|------|-------------|-----------|
| id | INT | PK, AI | ID único da reserva |
| usuario_id | INT | NOT NULL, FK | ID do usuário que criou |
| data_reserva | DATE | NOT NULL | Data da reserva |
| hora_reserva | TIME | NOT NULL | Hora da reserva |
| quantidade_pessoas | INT | NOT NULL | Número de pessoas |
| nome_cliente | VARCHAR(100) | NOT NULL | Nome do cliente |
| telefone | VARCHAR(20) | | Telefone para contato |
| status | VARCHAR(20) | DEFAULT 'confirmada' | confirmada, cancelada, finalizada |
| data_criacao | DATETIME | DEFAULT CURRENT_TIMESTAMP | Quando foi criada |

**Índices**:
- `idx_data_reserva` (data_reserva)
- `idx_usuario_id` (usuario_id)
- `idx_status` (status)

**Status Possíveis**:
- `confirmada` - Reserva confirmada
- `cancelada` - Reserva cancelada
- `finalizada` - Reserva já realizada

**Foreign Keys**:
- `usuario_id` → `usuarios.id` (ON DELETE RESTRICT)

**Exemplo**:
```sql
INSERT INTO reservas (usuario_id, data_reserva, hora_reserva, quantidade_pessoas, nome_cliente, telefone)
VALUES (1, '2026-06-20', '19:30', 8, 'João Silva', '31987654321');
```

---

### 4. **reservas_mesas**
Relacionamento many-to-many entre reservas e mesas. Define quais mesas estão alocadas para cada reserva.

| Coluna | Tipo | Constraints | Descrição |
|--------|------|-------------|-----------|
| reserva_id | INT | PK, FK | ID da reserva |
| mesa_id | INT | PK, FK | ID da mesa |

**Foreign Keys**:
- `reserva_id` → `reservas.id` (ON DELETE CASCADE)
- `mesa_id` → `mesas.id` (ON DELETE RESTRICT)

**Exemplo**:
```sql
INSERT INTO reservas_mesas (reserva_id, mesa_id)
VALUES (1, 1), (1, 2);  -- Reserva 1 usa mesas 1 e 2
```

---

### 5. **historico_acoes**
Auditoria completa de todas as ações realizadas no sistema (INSERT, UPDATE, DELETE).

| Coluna | Tipo | Constraints | Descrição |
|--------|------|-------------|-----------|
| id | INT | PK, AI | ID único do histórico |
| usuario_id | INT | NOT NULL, FK | ID do usuário que fez a ação |
| tabela | VARCHAR(50) | | Nome da tabela afetada |
| acao | VARCHAR(20) | | INSERT, UPDATE, DELETE |
| descricao | TEXT | | Descrição legível da ação |
| dados_anteriores | JSON | | Estado anterior (UPDATE/DELETE) |
| dados_novos | JSON | | Estado novo (INSERT/UPDATE) |
| data_acao | DATETIME | DEFAULT CURRENT_TIMESTAMP | Quando ocorreu |

**Índices**:
- `idx_usuario_id` (usuario_id)
- `idx_data_acao` (data_acao)
- `idx_tabela` (tabela)

**Foreign Keys**:
- `usuario_id` → `usuarios.id` (ON DELETE RESTRICT)

**Exemplo**:
```sql
INSERT INTO historico_acoes (usuario_id, tabela, acao, descricao, dados_novos)
VALUES (
  1,
  'reservas',
  'INSERT',
  'Nova reserva para João Silva',
  JSON_OBJECT('id', 1, 'nome_cliente', 'João Silva', 'data_reserva', '2026-06-20')
);
```

---

### 6. **configuracoes**
Armazena configurações do restaurante.

| Coluna | Tipo | Constraints | Descrição |
|--------|------|-------------|-----------|
| id | INT | PK, AI | ID único |
| chave | VARCHAR(100) | NOT NULL, UNIQUE | Chave da configuração |
| valor | VARCHAR(255) | | Valor da configuração |
| data_atualizacao | DATETIME | DEFAULT CURRENT_TIMESTAMP | Última atualização |

**Índices**:
- `idx_chave` (chave)

**Configurações Padrão**:
- `total_mesas`: 80
- `cadeiras_por_mesa`: 4
- `nome_restaurante`: Churrascaria Pampulha
- `horario_abertura`: 11:00
- `horario_fechamento`: 23:00
- `tempo_minimo_reserva_minutos`: 30
- `antecedencia_minima_horas`: 2

**Exemplo**:
```sql
INSERT INTO configuracoes (chave, valor)
VALUES ('total_mesas', '80'), ('cadeiras_por_mesa', '4');
```

---

## 👁️ Visualizações (Views)

### 1. **vw_reservas_com_mesas**
Exibe reservas com todos os detalhes, incluindo quais mesas estão alocadas.

```sql
SELECT * FROM vw_reservas_com_mesas;
```

**Colunas**:
- id
- data_reserva
- hora_reserva
- quantidade_pessoas
- nome_cliente
- telefone
- status
- usuario_nome
- usuario_nivel
- numeros_mesas (lista de mesas separadas por vírgula)
- total_mesas (quantidade de mesas)
- data_criacao

**Exemplo de Resultado**:
```
id | data_reserva | hora_reserva | quantidade_pessoas | nome_cliente | ... | numeros_mesas | total_mesas
1  | 2026-06-20   | 19:30:00     | 8                  | João Silva   | ... | 1,2           | 2
```

---

### 2. **vw_mesas_disponibilidade**
Mostra o status de disponibilidade de todas as mesas (considerando reservas de hoje).

```sql
SELECT * FROM vw_mesas_disponibilidade;
```

**Colunas**:
- id
- numero
- cadeiras
- area
- status
- status_hoje (status considerando reservas de hoje)

**Exemplo de Resultado**:
```
id | numero | cadeiras | area      | status      | status_hoje
1  | 1      | 4        | Área 1    | disponivel  | ocupada
2  | 2      | 4        | Área 1    | disponivel  | disponivel
3  | 3      | 4        | Área 1    | disponivel  | disponivel
```

---

## 🔑 Chaves Estrangeiras (Foreign Keys)

| Tabela | Coluna | Referencia | Ação Delete |
|--------|--------|------------|------------|
| reservas | usuario_id | usuarios.id | RESTRICT |
| reservas_mesas | reserva_id | reservas.id | CASCADE |
| reservas_mesas | mesa_id | mesas.id | RESTRICT |
| historico_acoes | usuario_id | usuarios.id | RESTRICT |

---

## 📊 Queries Úteis

### Disponibilidade de Mesas em uma Data
```sql
SELECT 
  COUNT(*) as total_mesas,
  SUM(CASE WHEN status = 'disponivel' THEN 1 ELSE 0 END) as disponiveis,
  SUM(CASE WHEN status = 'ocupada' THEN 1 ELSE 0 END) as ocupadas,
  SUM(CASE WHEN status = 'manutencao' THEN 1 ELSE 0 END) as manutencao
FROM mesas m
LEFT JOIN reservas_mesas rm ON m.id = rm.mesa_id
LEFT JOIN reservas r ON rm.reserva_id = r.id 
  AND r.data_reserva = '2026-06-20' 
  AND r.status IN ('confirmada', 'finalizada')
GROUP BY DATE('2026-06-20');
```

### Reservas do Dia
```sql
SELECT * FROM vw_reservas_com_mesas
WHERE DATE(data_reserva) = CURDATE()
ORDER BY hora_reserva;
```

### Taxa de Ocupação por Data
```sql
SELECT 
  DATE(r.data_reserva) as data,
  COUNT(DISTINCT rm.mesa_id) as mesas_utilizadas,
  (COUNT(DISTINCT rm.mesa_id) / 80 * 100) as taxa_ocupacao
FROM reservas r
LEFT JOIN reservas_mesas rm ON r.id = rm.reserva_id
WHERE r.status IN ('confirmada', 'finalizada')
GROUP BY DATE(r.data_reserva)
ORDER BY data DESC;
```

### Ações Recentes (Histórico)
```sql
SELECT 
  ha.id,
  u.nome as usuario,
  ha.tabela,
  ha.acao,
  ha.descricao,
  ha.data_acao
FROM historico_acoes ha
JOIN usuarios u ON ha.usuario_id = u.id
ORDER BY ha.data_acao DESC
LIMIT 20;
```

### Usuários Inativos
```sql
SELECT id, nome, email, nivel, data_criacao
FROM usuarios
WHERE ativo = FALSE
ORDER BY data_criacao DESC;
```

---

## 🔒 Segurança

- Todas as senhas são armazenadas com hash bcrypt
- Auditoria completa de todas as ações
- Restrições de chave estrangeira previnem exclusões em cascata perigosas
- Índices otimizam buscas e melhoram performance
- Charset UTF-8 suporta caracteres especiais

---

## 📈 Performance

- Índices criados nas colunas mais consultadas
- Relacionamentos M2M eficientes
- Views otimizadas para consultas frequentes
- Particionamento futuro possível por data nas reservas

---

## 🔄 Manutenção

### Backup
```bash
mysqldump -u root -p restaurante_pampulha > backup.sql
```

### Restauração
```bash
mysql -u root -p restaurante_pampulha < backup.sql
```

### Limpeza de Histórico Antigo (opcional)
```sql
DELETE FROM historico_acoes
WHERE data_acao < DATE_SUB(NOW(), INTERVAL 3 MONTH);
```

---

## 📝 Changelog

- **v1.0 (2026-06-17)**: Schema inicial criado com MVP
