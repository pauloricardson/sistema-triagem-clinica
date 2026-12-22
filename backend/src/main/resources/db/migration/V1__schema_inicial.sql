CREATE TABLE unidades (
                          id              CHAR(36)        NOT NULL,
                          nome            VARCHAR(150)    NOT NULL,
                          cnes            VARCHAR(20)     NOT NULL,
                          endereco        VARCHAR(255)    NOT NULL,
                          ativo           BOOLEAN         NOT NULL DEFAULT TRUE,
                          created_at      DATETIME(6)     NOT NULL,
                          updated_at      DATETIME(6)     NULL,
                          PRIMARY KEY (id),
                          UNIQUE KEY uk_unidades_cnes (cnes)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE usuarios (
                          id              CHAR(36)        NOT NULL,
                          nome            VARCHAR(150)    NOT NULL,
                          cpf             TEXT            NOT NULL, -- AES-256-GCM (Base64)
                          cpf_hmac        VARCHAR(64)     NOT NULL, -- HMAC-SHA-256 (Busca)
                          senha_hash      VARCHAR(100)    NOT NULL, -- BCrypt
                          perfil          VARCHAR(20)     NOT NULL, -- ADMIN | GESTOR | DENTISTA
                          cro             VARCHAR(30)     NULL,
                          unidade_id      CHAR(36)        NULL,
                          primeiro_acesso BOOLEAN         NOT NULL DEFAULT TRUE,
                          ativo           BOOLEAN         NOT NULL DEFAULT TRUE,
                          created_at      DATETIME(6)     NOT NULL,
                          updated_at      DATETIME(6)     NULL,
                          PRIMARY KEY (id),
                          UNIQUE KEY uk_usuarios_cpf_hmac (cpf_hmac),
                          KEY idx_usuarios_unidade (unidade_id),
                          CONSTRAINT fk_usuarios_unidade FOREIGN KEY (unidade_id) REFERENCES unidades (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE especialidades (
                                id              CHAR(36)        NOT NULL,
                                nome            VARCHAR(120)    NOT NULL,
                                descricao       TEXT            NULL,
                                ativo           BOOLEAN         NOT NULL DEFAULT TRUE,
                                created_at      DATETIME(6)     NOT NULL,
                                updated_at      DATETIME(6)     NULL,
                                PRIMARY KEY (id),
                                UNIQUE KEY uk_especialidades_nome (nome)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE pacientes (
                           id                  CHAR(36)        NOT NULL,
                           nome                VARCHAR(120)    NOT NULL,
                           cpf                 TEXT            NOT NULL,   -- AES-256-GCM
                           cpf_hmac            VARCHAR(64)     NOT NULL,   -- HMAC-SHA-256
                           sexo                VARCHAR(20)     NOT NULL,
                           data_nascimento     DATE            NOT NULL,
                           municipio_nascimento VARCHAR(120)   NOT NULL,
                           telefone            TEXT            NOT NULL,       -- AES-256-GCM
                           nome_mae            TEXT            NOT NULL,   -- AES-256-GCM
                           endereco            TEXT            NULL,       -- AES-256-GCM
                           email               TEXT            NULL,       -- AES-256-GCM
                           agente_saude        TEXT            NULL,       -- AES-256-GCM
                           created_at          DATETIME(6)     NOT NULL,
                           updated_at          DATETIME(6)     NULL,
                           PRIMARY KEY (id),
                           UNIQUE KEY uk_pacientes_cpf_hmac (cpf_hmac),
                           KEY idx_pacientes_nome (nome)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE perguntas (
                           id              CHAR(36)        NOT NULL,
                           texto           TEXT            NOT NULL,
                           pontos_sim      INT             NOT NULL,
                           ordem           INT             NOT NULL,
                           ativa           BOOLEAN         NOT NULL DEFAULT TRUE,
                           created_at      DATETIME(6)     NOT NULL,
                           updated_at      DATETIME(6)     NULL,
                           PRIMARY KEY (id),
                           KEY idx_perguntas_ordem (ordem)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE regras_classificacao (
                                      id               CHAR(36)        NOT NULL,
                                      pontuacao_minima INT             NOT NULL,
                                      titulo           VARCHAR(60)     NOT NULL,
                                      nivel            VARCHAR(60)     NOT NULL,
                                      prazo_alvo       VARCHAR(60)     NOT NULL,
                                      fila             VARCHAR(30)     NOT NULL,
                                      ativa            BOOLEAN         NOT NULL DEFAULT TRUE,
                                      created_at       DATETIME(6)     NOT NULL,
                                      updated_at       DATETIME(6)     NULL,
                                      PRIMARY KEY (id),
                                      KEY idx_regras_minimo (pontuacao_minima)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE encaminhamentos (
                                 id                      CHAR(36)     NOT NULL,
                                 codigo_verificador      VARCHAR(19)  NOT NULL,
                                 paciente_id             CHAR(36)     NOT NULL,
                                 dentista_id             CHAR(36)     NOT NULL,
                                 unidade_id              CHAR(36)     NOT NULL,
                                 especialidade_id        CHAR(36)     NOT NULL,
                                 regra_classificacao_id  CHAR(36)     NOT NULL,
                                 motivo                  TEXT         NOT NULL,
                                 hipotese_diagnostica    TEXT         NULL,       -- AES-256-GCM (CID-10)
                                 observacoes             TEXT         NULL,       -- AES-256-GCM
                                 pontuacao_triagem       INT          NOT NULL,
                                 status                  VARCHAR(20)  NOT NULL,
                                 created_at              DATETIME(6)  NOT NULL,
                                 updated_at              DATETIME(6)  NULL,
                                 PRIMARY KEY (id),
                                 UNIQUE KEY uk_enc_codigo (codigo_verificador),
                                 KEY idx_enc_paciente (paciente_id),
                                 KEY idx_enc_dentista (dentista_id),
                                 KEY idx_enc_status_pontos (status, pontuacao_triagem DESC),
                                 CONSTRAINT fk_enc_paciente FOREIGN KEY (paciente_id) REFERENCES pacientes (id),
                                 CONSTRAINT fk_enc_dentista FOREIGN KEY (dentista_id) REFERENCES usuarios (id),
                                 CONSTRAINT fk_enc_unidade FOREIGN KEY (unidade_id) REFERENCES unidades (id),
                                 CONSTRAINT fk_enc_especialidade FOREIGN KEY (especialidade_id) REFERENCES especialidades (id),
                                 CONSTRAINT fk_enc_regra FOREIGN KEY (regra_classificacao_id) REFERENCES regras_classificacao (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE respostas_triagem (
                                   id                 CHAR(36)    NOT NULL,
                                   encaminhamento_id  CHAR(36)    NOT NULL,
                                   pergunta_id        CHAR(36)    NOT NULL,
                                   resposta           BOOLEAN     NOT NULL,
                                   pontos_aplicados   INT         NOT NULL,
                                   texto_snapshot     TEXT        NOT NULL,
                                   ordem              INT         NOT NULL,
                                   PRIMARY KEY (id),
                                   UNIQUE KEY uk_resp_enc_perg (encaminhamento_id, pergunta_id),
                                   CONSTRAINT fk_resp_enc FOREIGN KEY (encaminhamento_id) REFERENCES encaminhamentos (id) ON DELETE CASCADE,
                                   CONSTRAINT fk_resp_perg FOREIGN KEY (pergunta_id) REFERENCES perguntas (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE agendamentos (
                              id                 CHAR(36)      NOT NULL,
                              encaminhamento_id  CHAR(36)      NOT NULL,
                              data_hora          DATETIME(6)   NOT NULL,
                              local_atendimento  VARCHAR(200)  NOT NULL,
                              protocolo_externo  VARCHAR(80)   NULL,
                              observacoes        TEXT          NULL,
                              created_at         DATETIME(6)   NOT NULL,
                              updated_at         DATETIME(6)   NULL,
                              PRIMARY KEY (id),
                              UNIQUE KEY uk_agend_enc (encaminhamento_id),
                              CONSTRAINT fk_agend_enc FOREIGN KEY (encaminhamento_id) REFERENCES encaminhamentos (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE auditoria (
                           id          CHAR(36)     NOT NULL,
                           usuario_id  CHAR(36)     NULL,
                           acao        VARCHAR(50)  NOT NULL,
                           entidade    VARCHAR(50)  NOT NULL,
                           entidade_id CHAR(36)     NULL,
                           resultado   VARCHAR(20)  NOT NULL, -- SUCESSO | FALHA
                           ip          VARCHAR(45)  NULL,
                           created_at  DATETIME(6)  NOT NULL,
                           PRIMARY KEY (id),
                           KEY idx_aud_usuario (usuario_id),
                           KEY idx_aud_criado (created_at),
                           CONSTRAINT fk_aud_usuario FOREIGN KEY (usuario_id)
                               REFERENCES usuarios (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE configuracao_sistema (
                                      id                  CHAR(36)     NOT NULL,
                                      nome_sistema        VARCHAR(120) NOT NULL,
                                      subtitulo_sistema   VARCHAR(160) NULL,
                                      municipio           VARCHAR(120) NOT NULL,
                                      uf                  CHAR(2)      NOT NULL,
                                      cor_primaria        VARCHAR(7)   NOT NULL,
                                      cor_destaque        VARCHAR(7)   NOT NULL,
                                      logo_url            VARCHAR(255) NULL,
                                      timbre_url          VARCHAR(255) NULL,
                                      cabecalho_documento TEXT         NULL,
                                      created_at          DATETIME(6)  NOT NULL,
                                      updated_at          DATETIME(6)  NULL,
                                      PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;