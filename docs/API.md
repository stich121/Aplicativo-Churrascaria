# Documentação da API REST

Base URL: `http://localhost:5000/api`

## 🔐 Autenticação

Todos os endpoints (exceto login) requerem um token JWT no header:

```
Authorization: Bearer {token}
```

---

## Auth Endpoints

### Login
```
POST /auth/login
Content-Type: application/json

{
  "email": "admin@pampulha.com.br",
  "senha": "admin123"
}

Response (200):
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

### Logout
```
POST /auth/logout
Authorization: Bearer {token}

Response (200):
{
  "mensagem": "Logout realizado com sucesso"
}
```

---

## Mesas Endpoints

### Listar Mesas
```
GET /mesas
Authorization: Bearer {token}

Query Parameters:
- area: string (opcional) - Filtrar por área
- status: string (opcional) - disponivel, ocupada, manutencao

Response (200):
{
  "total": 80,
  "mesas": [
    {
      "id": 1,
      "numero": 1,
      "cadeiras": 4,
      "area": "Área 1",
      "status": "disponivel"
    },
    ...
  ]
}
```

### Criar Mesa (Nível 1+)
```
POST /mesas
Authorization: Bearer {token}
Content-Type: application/json

{
  "numero": 81,
  "cadeiras": 4,
  "area": "Área 1"
}

Response (201):
{
  "id": 81,
  "numero": 81,
  "cadeiras": 4,
  "area": "Área 1",
  "status": "disponivel"
}
```

### Atualizar Mesa (Nível 1+)
```
PUT /mesas/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
  "status": "manutencao"
}

Response (200):
{
  "id": 1,
  "numero": 1,
  "cadeiras": 4,
  "area": "Área 1",
  "status": "manutencao"
}
```

### Deletar Mesa (Nível 1+)
```
DELETE /mesas/{id}
Authorization: Bearer {token}

Response (204): No Content
```

---

## Reservas Endpoints

### Listar Reservas
```
GET /reservas
Authorization: Bearer {token}

Query Parameters:
- data: YYYY-MM-DD (opcional)
- status: string (opcional) - confirmada, cancelada, finalizada
- page: int (opcional, default: 1)
- pageSize: int (opcional, default: 10)

Response (200):
{
  "total": 15,
  "page": 1,
  "pageSize": 10,
  "reservas": [
    {
      "id": 1,
      "datareserva": "2026-06-20",
      "hora_reserva": "19:30",
      "quantidade_pessoas": 8,
      "nome_cliente": "João Silva",
      "telefone": "31987654321",
      "status": "confirmada",
      "mesas": [1, 2],
      "total_mesas": 2,
      "usuario_nome": "Colaborador 1",
      "data_criacao": "2026-06-17T10:30:00"
    },
    ...
  ]
}
```

### Criar Reserva (Nível 1+)
```
POST /reservas
Authorization: Bearer {token}
Content-Type: application/json

{
  "data_reserva": "2026-06-20",
  "hora_reserva": "19:30",
  "quantidade_pessoas": 8,
  "nome_cliente": "João Silva",
  "telefone": "31987654321"
}

Response (201):
{
  "id": 1,
  "data_reserva": "2026-06-20",
  "hora_reserva": "19:30",
  "quantidade_pessoas": 8,
  "nome_cliente": "João Silva",
  "telefone": "31987654321",
  "status": "confirmada",
  "mesas": [1, 2],
  "total_mesas": 2,
  "data_criacao": "2026-06-17T10:30:00"
}

Response (400):
{
  "erro": "Mesas insuficientes disponíveis",
  "mesas_disponiveis": 5,
  "mesas_necessarias": 2
}
```

### Atualizar Reserva (Nível 1+)
```
PUT /reservas/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
  "status": "cancelada"
}

Response (200):
{
  "id": 1,
  "data_reserva": "2026-06-20",
  "hora_reserva": "19:30",
  "quantidade_pessoas": 8,
  "status": "cancelada",
  "mesas": [1, 2]
}
```

### Deletar Reserva (Nível 1+)
```
DELETE /reservas/{id}
Authorization: Bearer {token}

Response (204): No Content
```

### Mesas Disponíveis por Data
```
GET /reservas/disponibilidade/{data}
Authorization: Bearer {token}

Parameters:
- data: YYYY-MM-DD

Response (200):
{
  "data": "2026-06-20",
  "total_mesas": 80,
  "mesas_disponiveis": 65,
  "mesas_ocupadas": 10,
  "mesas_manutencao": 5,
  "mesas": [
    {
      "id": 1,
      "numero": 1,
      "cadeiras": 4,
      "area": "Área 1",
      "status": "disponivel"
    },
    ...
  ]
}
```

---

## Usuários Endpoints

### Listar Usuários (Nível 2+)
```
GET /usuarios
Authorization: Bearer {token}

Query Parameters:
- nivel: int (opcional) - 1, 2 ou 3
- ativo: boolean (opcional)

Response (200):
{
  "total": 5,
  "usuarios": [
    {
      "id": 1,
      "nome": "Administrador",
      "email": "admin@pampulha.com.br",
      "nivel": 3,
      "ativo": true,
      "data_criacao": "2026-06-17T08:00:00"
    },
    ...
  ]
}
```

### Criar Usuário (Nível 3)
```
POST /usuarios
Authorization: Bearer {token}
Content-Type: application/json

{
  "nome": "Gerente 1",
  "email": "gerente1@pampulha.com.br",
  "senha": "senha123",
  "nivel": 2
}

Response (201):
{
  "id": 2,
  "nome": "Gerente 1",
  "email": "gerente1@pampulha.com.br",
  "nivel": 2,
  "ativo": true,
  "data_criacao": "2026-06-17T10:30:00"
}
```

### Atualizar Usuário (Nível 3, ou self)
```
PUT /usuarios/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
  "nome": "Gerente 1 Atualizado",
  "ativo": false
}

Response (200):
{
  "id": 2,
  "nome": "Gerente 1 Atualizado",
  "email": "gerente1@pampulha.com.br",
  "nivel": 2,
  "ativo": false
}
```

### Deletar Usuário (Nível 3)
```
DELETE /usuarios/{id}
Authorization: Bearer {token}

Response (204): No Content
```

### Alterar Senha (Qualquer um)
```
POST /usuarios/{id}/alterar-senha
Authorization: Bearer {token}
Content-Type: application/json

{
  "senha_atual": "senha123",
  "senha_nova": "novaSenha123"
}

Response (200):
{
  "mensagem": "Senha alterada com sucesso"
}
```

---

## Relatórios Endpoints

### Ocupação Diária (Nível 2+)
```
GET /relatorios/ocupacao
Authorization: Bearer {token}

Query Parameters:
- data: YYYY-MM-DD (opcional, default: hoje)

Response (200):
{
  "data": "2026-06-17",
  "total_mesas": 80,
  "mesas_ocupadas": 15,
  "taxa_ocupacao": 18.75,
  "reservas_confirmadas": 5,
  "reservas_canceladas": 2,
  "pessoas_esperadas": 58
}
```

### Histórico de Ações (Nível 2+)
```
GET /relatorios/historico
Authorization: Bearer {token}

Query Parameters:
- usuario_id: int (opcional)
- tabela: string (opcional)
- acao: string (opcional) - INSERT, UPDATE, DELETE
- data_inicio: YYYY-MM-DD (opcional)
- data_fim: YYYY-MM-DD (opcional)
- page: int (opcional, default: 1)
- pageSize: int (opcional, default: 20)

Response (200):
{
  "total": 150,
  "page": 1,
  "pageSize": 20,
  "historico": [
    {
      "id": 1,
      "usuario_id": 1,
      "usuario_nome": "Administrador",
      "tabela": "reservas",
      "acao": "INSERT",
      "descricao": "Nova reserva criada",
      "dados_novos": {
        "id": 1,
        "nome_cliente": "João Silva"
      },
      "data_acao": "2026-06-17T10:30:00"
    },
    ...
  ]
}
```

---

## Configurações Endpoints

### Listar Configurações (Nível 3)
```
GET /configuracoes
Authorization: Bearer {token}

Response (200):
{
  "configuracoes": [
    {
      "id": 1,
      "chave": "total_mesas",
      "valor": "80"
    },
    {
      "id": 2,
      "chave": "cadeiras_por_mesa",
      "valor": "4"
    },
    ...
  ]
}
```

### Atualizar Configuração (Nível 3)
```
PUT /configuracoes/{chave}
Authorization: Bearer {token}
Content-Type: application/json

{
  "valor": "90"
}

Response (200):
{
  "chave": "total_mesas",
  "valor": "90",
  "data_atualizacao": "2026-06-17T10:35:00"
}
```

---

## Códigos de Erro

| Código | Descrição |
|--------|-----------|
| 200 | OK - Sucesso |
| 201 | Created - Recurso criado |
| 204 | No Content - Sucesso sem conteúdo |
| 400 | Bad Request - Dados inválidos |
| 401 | Unauthorized - Token ausente ou inválido |
| 403 | Forbidden - Permissão insuficiente |
| 404 | Not Found - Recurso não encontrado |
| 409 | Conflict - Conflito (ex: email duplicado) |
| 500 | Internal Server Error - Erro do servidor |

---

## Padrão de Resposta de Erro

```json
{
  "erro": "Descrição do erro",
  "codigo": "CODIGO_ERRO",
  "detalhes": "Informações adicionais (opcional)"
}
```

---

## Cálculo Automático de Mesas

O sistema calcula automaticamente o número de mesas necessárias:

```
mesas_necessarias = Math.Ceiling(quantidade_pessoas / cadeiras_por_mesa)
```

Exemplo:
- 8 pessoas, 4 cadeiras por mesa = 2 mesas necessárias
- 7 pessoas, 4 cadeiras por mesa = 2 mesas necessárias
- 4 pessoas, 4 cadeiras por mesa = 1 mesa necessária
