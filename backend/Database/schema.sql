-- ============================================
-- Database: restaurante_pampulha
-- ============================================

CREATE DATABASE IF NOT EXISTS restaurante_pampulha;
USE restaurante_pampulha;

-- ============================================
-- Table: usuarios
-- Armazena usuários com diferentes níveis de acesso
-- Nível 1: Colaborador
-- Nível 2: Gerente
-- Nível 3: Dono
-- ============================================
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    senha_hash VARCHAR(255) NOT NULL,
    nivel INT NOT NULL COMMENT '1=Colaborador, 2=Gerente, 3=Dono',
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_nivel (nivel)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: mesas
-- Armazena informações das 80 mesas
-- ============================================
CREATE TABLE IF NOT EXISTS mesas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero INT UNIQUE NOT NULL COMMENT 'Número da mesa (1-80)',
    cadeiras INT DEFAULT 4 COMMENT 'Número de cadeiras',
    area VARCHAR(50) COMMENT 'Área do restaurante',
    status VARCHAR(20) DEFAULT 'disponivel' COMMENT 'disponivel, ocupada, manutencao',
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_numero (numero),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: reservas
-- Armazena as reservas de mesas
-- ============================================
CREATE TABLE IF NOT EXISTS reservas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    data_reserva DATE NOT NULL COMMENT 'Data da reserva',
    hora_reserva TIME NOT NULL COMMENT 'Hora da reserva',
    quantidade_pessoas INT NOT NULL COMMENT 'Quantidade de pessoas',
    nome_cliente VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    status VARCHAR(20) DEFAULT 'confirmada' COMMENT 'confirmada, cancelada, finalizada',
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE RESTRICT,
    INDEX idx_data_reserva (data_reserva),
    INDEX idx_usuario_id (usuario_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: reservas_mesas
-- Relacionamento muitos-para-muitos entre reservas e mesas
-- ============================================
CREATE TABLE IF NOT EXISTS reservas_mesas (
    reserva_id INT NOT NULL,
    mesa_id INT NOT NULL,
    PRIMARY KEY (reserva_id, mesa_id),
    FOREIGN KEY (reserva_id) REFERENCES reservas(id) ON DELETE CASCADE,
    FOREIGN KEY (mesa_id) REFERENCES mesas(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: historico_acoes
-- Auditoria de todas as ações no sistema
-- ============================================
CREATE TABLE IF NOT EXISTS historico_acoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    tabela VARCHAR(50) COMMENT 'Nome da tabela afetada',
    acao VARCHAR(20) COMMENT 'INSERT, UPDATE, DELETE',
    descricao TEXT COMMENT 'Descrição da ação realizada',
    dados_anteriores JSON COMMENT 'Dados antes da ação (para UPDATE/DELETE)',
    dados_novos JSON COMMENT 'Dados após a ação (para INSERT/UPDATE)',
    data_acao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE RESTRICT,
    INDEX idx_usuario_id (usuario_id),
    INDEX idx_data_acao (data_acao),
    INDEX idx_tabela (tabela)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Table: configuracoes
-- Configurações do restaurante
-- ============================================
CREATE TABLE IF NOT EXISTS configuracoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    chave VARCHAR(100) UNIQUE NOT NULL,
    valor VARCHAR(255),
    data_atualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_chave (chave)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Inserir dados iniciais
-- ============================================

-- Configurações padrão
INSERT INTO configuracoes (chave, valor) VALUES
('total_mesas', '80'),
('cadeiras_por_mesa', '4'),
('nome_restaurante', 'Churrascaria Pampulha'),
('horario_abertura', '11:00'),
('horario_fechamento', '23:00'),
('tempo_minimo_reserva_minutos', '30'),
('antecedencia_minima_horas', '2')
ON DUPLICATE KEY UPDATE valor = VALUES(valor);

-- Usuário padrão (Dono) - senha: admin123
INSERT INTO usuarios (nome, email, senha_hash, nivel) VALUES
('Administrador', 'admin@pampulha.com.br', '$2y$10$zXxQQd3t5C7Ej.H3h.H3K.e7Jz3.zZz3.zZz3.zZz3.zZz3.zZz3', 3)
ON DUPLICATE KEY UPDATE id = id;

-- Criar as 80 mesas
INSERT INTO mesas (numero, cadeiras, area) VALUES
(1, 4, 'Área 1'), (2, 4, 'Área 1'), (3, 4, 'Área 1'), (4, 4, 'Área 1'), (5, 4, 'Área 1'),
(6, 4, 'Área 1'), (7, 4, 'Área 1'), (8, 4, 'Área 1'), (9, 4, 'Área 1'), (10, 4, 'Área 1'),
(11, 4, 'Área 2'), (12, 4, 'Área 2'), (13, 4, 'Área 2'), (14, 4, 'Área 2'), (15, 4, 'Área 2'),
(16, 4, 'Área 2'), (17, 4, 'Área 2'), (18, 4, 'Área 2'), (19, 4, 'Área 2'), (20, 4, 'Área 2'),
(21, 4, 'Área 3'), (22, 4, 'Área 3'), (23, 4, 'Área 3'), (24, 4, 'Área 3'), (25, 4, 'Área 3'),
(26, 4, 'Área 3'), (27, 4, 'Área 3'), (28, 4, 'Área 3'), (29, 4, 'Área 3'), (30, 4, 'Área 3'),
(31, 4, 'Área 4'), (32, 4, 'Área 4'), (33, 4, 'Área 4'), (34, 4, 'Área 4'), (35, 4, 'Área 4'),
(36, 4, 'Área 4'), (37, 4, 'Área 4'), (38, 4, 'Área 4'), (39, 4, 'Área 4'), (40, 4, 'Área 4'),
(41, 4, 'Área 5'), (42, 4, 'Área 5'), (43, 4, 'Área 5'), (44, 4, 'Área 5'), (45, 4, 'Área 5'),
(46, 4, 'Área 5'), (47, 4, 'Área 5'), (48, 4, 'Área 5'), (49, 4, 'Área 5'), (50, 4, 'Área 5'),
(51, 4, 'Área 6'), (52, 4, 'Área 6'), (53, 4, 'Área 6'), (54, 4, 'Área 6'), (55, 4, 'Área 6'),
(56, 4, 'Área 6'), (57, 4, 'Área 6'), (58, 4, 'Área 6'), (59, 4, 'Área 6'), (60, 4, 'Área 6'),
(61, 4, 'Área 7'), (62, 4, 'Área 7'), (63, 4, 'Área 7'), (64, 4, 'Área 7'), (65, 4, 'Área 7'),
(66, 4, 'Área 7'), (67, 4, 'Área 7'), (68, 4, 'Área 7'), (69, 4, 'Área 7'), (70, 4, 'Área 7'),
(71, 4, 'Área 8'), (72, 4, 'Área 8'), (73, 4, 'Área 8'), (74, 4, 'Área 8'), (75, 4, 'Área 8'),
(76, 4, 'Área 8'), (77, 4, 'Área 8'), (78, 4, 'Área 8'), (79, 4, 'Área 8'), (80, 4, 'Área 8')
ON DUPLICATE KEY UPDATE numero = numero;

-- ============================================
-- Views úteis
-- ============================================

-- Vista para ver reservas com detalhes de mesas
CREATE OR REPLACE VIEW vw_reservas_com_mesas AS
SELECT
    r.id,
    r.data_reserva,
    r.hora_reserva,
    r.quantidade_pessoas,
    r.nome_cliente,
    r.telefone,
    r.status,
    u.nome as usuario_nome,
    u.nivel as usuario_nivel,
    GROUP_CONCAT(m.numero ORDER BY m.numero) as numeros_mesas,
    COUNT(m.id) as total_mesas,
    r.data_criacao
FROM reservas r
LEFT JOIN usuarios u ON r.usuario_id = u.id
LEFT JOIN reservas_mesas rm ON r.id = rm.reserva_id
LEFT JOIN mesas m ON rm.mesa_id = m.id
GROUP BY r.id, r.data_reserva, r.hora_reserva, r.quantidade_pessoas,
         r.nome_cliente, r.telefone, r.status, u.nome, u.nivel, r.data_criacao;

-- Vista para ver mesas disponíveis por data
CREATE OR REPLACE VIEW vw_mesas_disponibilidade AS
SELECT
    m.id,
    m.numero,
    m.cadeiras,
    m.area,
    m.status,
    CASE
        WHEN EXISTS (
            SELECT 1 FROM reservas_mesas rm
            JOIN reservas r ON rm.reserva_id = r.id
            WHERE rm.mesa_id = m.id
            AND r.data_reserva = CURDATE()
            AND r.status IN ('confirmada', 'finalizada')
        ) THEN 'ocupada'
        ELSE m.status
    END as status_hoje
FROM mesas m;
