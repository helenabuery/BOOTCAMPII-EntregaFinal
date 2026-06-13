-- ============================================
-- Clube dos Amadores de Gatos - Banco de Dados
-- ============================================

CREATE DATABASE IF NOT EXISTS cat_club CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cat_club;

CREATE TABLE IF NOT EXISTS membros (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- Dados do Dono
    nome_dono VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    cidade VARCHAR(100),
    estado VARCHAR(2),
    experiencia_anos INT DEFAULT 0,
    como_conheceu ENUM('amigos','redes_sociais','internet','evento','outro') NOT NULL,

    -- Dados do Gato
    nome_gato VARCHAR(100) NOT NULL,
    raca VARCHAR(100),
    idade_gato INT,
    sexo_gato ENUM('macho','femea') NOT NULL,
    cor_pelo VARCHAR(80),
    castrado BOOLEAN DEFAULT FALSE,
    vacinado BOOLEAN DEFAULT FALSE,
    personalidade SET('brincalhao','carinhoso','independente','timido','agitado','calmo','curioso') NOT NULL,
    historia_adocao TEXT,

    -- Metadata
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ativo BOOLEAN DEFAULT TRUE
);
