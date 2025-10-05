CREATE TABLE AGENCIA (
  nome_agencia VARCHAR(80) PRIMARY KEY,
  cidade       VARCHAR(80) NOT NULL
);

CREATE TABLE CLIENTE (
  cod_cliente  INT PRIMARY KEY,
  nome         VARCHAR(120) NOT NULL,
  endereco     VARCHAR(200)
);

CREATE TABLE CONTA (
  num_conta    INT PRIMARY KEY,
  saldo        DECIMAL(12,2) NOT NULL DEFAULT 0,
  nome_agencia VARCHAR(80) NOT NULL,
  CONSTRAINT fk_conta_agencia
    FOREIGN KEY (nome_agencia) REFERENCES AGENCIA(nome_agencia)
);

CREATE TABLE CONTA_POUPANCA (
  num_conta   INT PRIMARY KEY,
  taxa_juros  DECIMAL(5,2) NOT NULL,
  CONSTRAINT fk_poup_conta
    FOREIGN KEY (num_conta) REFERENCES CONTA(num_conta)
      ON DELETE CASCADE
);

CREATE TABLE CONTA_CORRENTE (
  num_conta   INT PRIMARY KEY,
  CONSTRAINT fk_corr_conta
    FOREIGN KEY (num_conta) REFERENCES CONTA(num_conta)
      ON DELETE CASCADE
);

CREATE TABLE TITULARIDADE (
  cod_cliente INT NOT NULL,
  num_conta   INT NOT NULL,
  dt_ultimo_acesso DATE,
  PRIMARY KEY (cod_cliente, num_conta),
  CONSTRAINT fk_tit_cliente FOREIGN KEY (cod_cliente) REFERENCES CLIENTE(cod_cliente),
  CONSTRAINT fk_tit_conta   FOREIGN KEY (num_conta)   REFERENCES CONTA(num_conta)
);

CREATE TABLE SAQUE (
  id_saque   BIGINT PRIMARY KEY,
  num_conta  INT NOT NULL,
  data_hora  TIMESTAMP NOT NULL,
  valor      DECIMAL(12,2) NOT NULL CHECK (valor > 0),
  CONSTRAINT fk_saque_corrente
    FOREIGN KEY (num_conta) REFERENCES CONTA_CORRENTE(num_conta)
);
