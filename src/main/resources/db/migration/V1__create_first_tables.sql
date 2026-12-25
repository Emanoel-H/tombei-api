CREATE TYPE tipo_empresa as ENUM(
'pública',
'privada'
);

create table empresas (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    razao_social VARCHAR(100) NOT NULL,
    nome_fantasia VARCHAR(100) NOT NULL,
    identificacao VARCHAR(14) UNIQUE NOT NULL,
    tipo tipo_empresa NOT NULL,
    email VARCHAR(200) UNIQUE NOT NULL,
    telefone VARCHAR(11) NOT NULL,
    senha_hash TEXT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now()
);

create table filiais (
    id UUID DEFAULT gen_random_uuid(),
    empresa_id UUID NOT NULL,
    nome VARCHAR(100) NOT NULL,
    codigo VARCHAR(100) NOT NULL,
    identificacao VARCHAR(14) UNIQUE NOT NULL,
    inscricao_estadual VARCHAR(100) NOT NULL,
    logradouro VARCHAR(100) NOT NULL,
    bairro VARCHAR(100) NOT NULL,
    cep VARCHAR(10) NOT NULL,
    numero VARCHAR(10) DEFAULT 'S/N' NOT NULL,
    complemento VARCHAR(20) DEFAULT 'Loja' NOT NULL,
    referencia TEXT,
    cidade VARCHAR(100) NOT NULL,
    codigo_ibge INT NOT NULL,
    estado CHAR(2),
    matriz BOOLEAN NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    
    PRIMARY KEY (id, empresa_id),    

    CONSTRAINT fk_filiais_empresas FOREIGN KEY (empresa_id)
    REFERENCES empresas(id)
    ON DELETE RESTRICT
);

create table locais (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    empresa_id UUID NOT NULL,
    filial_id UUID NOT NULL,
    local_pai_id UUID,
    nome VARCHAR(100) NOT NULL,
    codigo VARCHAR(100) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMPTZ NOT NULL DEFAULT now(),
    atualizado_em TIMESTAMPTZ NOT NULL DEFAULT now(),

    CONSTRAINT uq_locais_empresa_filial_id
    UNIQUE (empresa_id, filial_id, id),

    CONSTRAINT fk_locais_filiais
    FOREIGN KEY (empresa_id, filial_id)
    REFERENCES filiais (empresa_id, id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

    CONSTRAINT fk_locais_local_pai
    FOREIGN KEY (empresa_id, filial_id, local_pai_id)
    REFERENCES locais (empresa_id, filial_id, id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

CREATE INDEX idx_locais_empresa_filial ON locais (empresa_id, filial_id);

CREATE INDEX idx_locais_local_pai ON locais (empresa_id, filial_id, local_pai_id);