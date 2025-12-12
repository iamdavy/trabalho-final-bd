-- Criar banco de dados
-- CREATE DATABASE clinica_veterinaria;
-- USE clinica_veterinaria;

CREATE TABLE CLIENTE (
    CPF CHAR(11) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Rua VARCHAR(100) NOT NULL,
    Numero INT NOT NULL,
    Bairro VARCHAR(50) NOT NULL,
    Cidade VARCHAR(50) NOT NULL
);

CREATE TABLE TEL_CLIENTE (
    CPF_cliente CHAR(11) NOT NULL,
    Numero_telefone VARCHAR(15) NOT NULL,
    PRIMARY KEY (CPF_cliente, Numero_telefone),
    FOREIGN KEY (CPF_cliente) REFERENCES CLIENTE(CPF) ON DELETE CASCADE
);

CREATE TABLE VETERINARIO (
    CRMV VARCHAR(10) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Data_admissao DATE NOT NULL
);

CREATE TABLE ANIMAL (
    Codigo INT PRIMARY KEY,
    Nome VARCHAR(50) NOT NULL,
    Data_nascimento DATE,
    Tamanho VARCHAR(20),
    Raca VARCHAR(30),
    CPF_dono CHAR(11) NOT NULL,
    FOREIGN KEY (CPF_dono) REFERENCES CLIENTE(CPF) ON DELETE RESTRICT
);

CREATE TABLE VACINA (
    Codigo_animal INT NOT NULL,
    Codigo_vacina INT NOT NULL,
    Nome_imunizante VARCHAR(50) NOT NULL,
    Data_aplicacao DATE NOT NULL,
    PRIMARY KEY (Codigo_animal, Codigo_vacina),
    FOREIGN KEY (Codigo_animal) REFERENCES ANIMAL(Codigo) ON DELETE CASCADE
);

CREATE TABLE CONSULTA (
    Codigo_animal INT NOT NULL,
    Data_hora TIMESTAMP NOT NULL,
    CRMV_veterinario VARCHAR(10) NOT NULL,
    Diagnostico VARCHAR(255),
    Tratamento VARCHAR(255),
    Prescricao_remedio VARCHAR(100),
    Prescricao_dosagem VARCHAR(50),
    PRIMARY KEY (Codigo_animal, Data_hora),
    FOREIGN KEY (Codigo_animal) REFERENCES ANIMAL(Codigo) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (CRMV_veterinario) REFERENCES VETERINARIO(CRMV) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE INDEX idx_animal_cpf_dono ON ANIMAL(CPF_dono);
CREATE INDEX idx_consulta_crmv ON CONSULTA(CRMV_veterinario);
CREATE INDEX idx_consulta_data ON CONSULTA(Data_hora);
CREATE INDEX idx_vacina_data ON VACINA(Data_aplicacao);
