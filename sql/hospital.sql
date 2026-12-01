DROP DATABASE IF EXISTS hospital;
CREATE DATABASE hospital;
USE hospital;

CREATE TABLE Setor (
    idSetor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL
);

CREATE TABLE Funcionarios (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    data_nascimento DATE NOT NULL,
    endereco VARCHAR(45) NOT NULL,
    data_de_admissao DATE NOT NULL,
    Setor_idSetor INT NOT NULL,
    FOREIGN KEY (Setor_idSetor) REFERENCES Setor(idSetor)
);

ALTER TABLE Setor ADD gestor_ID INT;
ALTER TABLE Setor ADD FOREIGN KEY (gestor_ID) REFERENCES Funcionarios(ID);

CREATE TABLE Sala (
    idSala INT AUTO_INCREMENT PRIMARY KEY,
    especialidade VARCHAR(45) NOT NULL,
    andar VARCHAR(45) NOT NULL
);

CREATE TABLE Medicos (
    Funcionario_ID INT PRIMARY KEY,
    Especialidade VARCHAR(45) NOT NULL,
    crm VARCHAR(20) NOT NULL,
    FOREIGN KEY (Funcionario_ID) REFERENCES Funcionarios(ID)
);

CREATE TABLE Enfermeiros (
    Funcionario_ID INT PRIMARY KEY,
    coren VARCHAR(20) NOT NULL,
    FOREIGN KEY (Funcionario_ID) REFERENCES Funcionarios(ID)
);

CREATE TABLE Atendente (
    Funcionario_ID INT PRIMARY KEY,
    FOREIGN KEY (Funcionario_ID) REFERENCES Funcionarios(ID)
);

CREATE TABLE Medico_Sala (
    Medicos_ID INT NOT NULL,
    Sala_idSala INT NOT NULL,
    PRIMARY KEY (Medicos_ID, Sala_idSala),
    FOREIGN KEY (Medicos_ID) REFERENCES Medicos(Funcionario_ID),
    FOREIGN KEY (Sala_idSala) REFERENCES Sala(idSala)
);

CREATE TABLE Ala (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    andar VARCHAR(45) NOT NULL,
    Especialidade VARCHAR(45) NOT NULL
);

CREATE TABLE Leito (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    andar VARCHAR(45) NOT NULL,
    tipo VARCHAR(45) NOT NULL,
    status VARCHAR(45) NOT NULL,
    Ala_ID INT NOT NULL,
    FOREIGN KEY (Ala_ID) REFERENCES Ala(ID)
);

CREATE TABLE Enfermeiro_Leito (
    Enfermeiros_ID INT NOT NULL,
    Leito_ID INT NOT NULL,
    PRIMARY KEY (Enfermeiros_ID, Leito_ID),
    FOREIGN KEY (Enfermeiros_ID) REFERENCES Enfermeiros(Funcionario_ID),
    FOREIGN KEY (Leito_ID) REFERENCES Leito(ID)
);

CREATE TABLE UTI_adulto (
    idUTI INT AUTO_INCREMENT PRIMARY KEY,
    andar VARCHAR(45) NOT NULL,
    Leito_ID INT NOT NULL,
    FOREIGN KEY (Leito_ID) REFERENCES Leito(ID)
);

CREATE TABLE UTI_pediatrica (
    idUTI INT AUTO_INCREMENT PRIMARY KEY,
    andar VARCHAR(45) NOT NULL,
    Leito_ID INT NOT NULL,
    FOREIGN KEY (Leito_ID) REFERENCES Leito(ID)
);

CREATE TABLE Banco_de_sangue (
    idBanco_de_sangue INT AUTO_INCREMENT PRIMARY KEY,
    andar VARCHAR(45) NOT NULL,
    quantidade_A_positivo INT NOT NULL,
    quantidade_A_negativo INT NOT NULL,
    quantidade_B_positivo INT NOT NULL,
    quantidade_B_negativo INT NOT NULL,
    quantidade_AB_positivo INT NOT NULL,
    quantidade_AB_negativo INT NOT NULL,
    quantidade_O_positivo INT NOT NULL,
    quantidade_O_negativo INT NOT NULL
);

CREATE TABLE Doenca (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    tipo VARCHAR(45) NOT NULL
);

CREATE TABLE Restricao (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    tipo VARCHAR(45) NOT NULL
);

CREATE TABLE Paciente (
    CPF CHAR(11) PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    endereco VARCHAR(45) NOT NULL,
    sexo CHAR(1) NOT NULL,
    tipodosangue VARCHAR(20) NOT NULL,
    convenio VARCHAR(30) NOT NULL,
    data_nascimento DATE NOT NULL
);

CREATE TABLE Paciente_Doenca (
    Paciente_CPF CHAR(11) NOT NULL,
    Doenca_id INT NOT NULL,
    PRIMARY KEY (Paciente_CPF, Doenca_id),
    FOREIGN KEY (Paciente_CPF) REFERENCES Paciente(CPF),
    FOREIGN KEY (Doenca_id) REFERENCES Doenca(id)
);

CREATE TABLE Paciente_Restricao (
    Paciente_CPF CHAR(11) NOT NULL,
    Restricao_ID INT NOT NULL,
    PRIMARY KEY (Paciente_CPF, Restricao_ID),
    FOREIGN KEY (Paciente_CPF) REFERENCES Paciente(CPF),
    FOREIGN KEY (Restricao_ID) REFERENCES Restricao(ID)
);

CREATE TABLE Internacao (
    idInternacao INT AUTO_INCREMENT PRIMARY KEY,
    Paciente_CPF CHAR(11) NOT NULL,
    Leito_ID INT NOT NULL,
    data_entrada DATE NOT NULL,
    data_saida DATE,
    FOREIGN KEY (Paciente_CPF) REFERENCES Paciente(CPF),
    FOREIGN KEY (Leito_ID) REFERENCES Leito(ID)
);

CREATE TABLE Transfusao (
    idTransfusao INT AUTO_INCREMENT PRIMARY KEY,
    Paciente_CPF CHAR(11) NOT NULL,
    Banco_de_sangue_id INT NOT NULL,
    tipo_sanguineo VARCHAR(20) NOT NULL,
    quantidade INT NOT NULL,
    data_transfusao DATE NOT NULL,
    FOREIGN KEY (Paciente_CPF) REFERENCES Paciente(CPF),
    FOREIGN KEY (Banco_de_sangue_id) REFERENCES Banco_de_sangue(idBanco_de_sangue)
);

CREATE TABLE Acompanhante (
    CPF CHAR(11) PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    data_nascimento DATE NOT NULL,
    sexo CHAR(1) NOT NULL,
    parentesco VARCHAR(45) NOT NULL,
    Paciente_CPF CHAR(11) NOT NULL,
    FOREIGN KEY (Paciente_CPF) REFERENCES Paciente(CPF)
);

CREATE TABLE Prontuario (
    idProntuario INT AUTO_INCREMENT PRIMARY KEY,
    estado VARCHAR(45) NOT NULL,
    data_abertura DATE NOT NULL,
    diagnostico VARCHAR(45) NOT NULL,
    observacoes VARCHAR(45) NOT NULL,
    Paciente_CPF CHAR(11) NOT NULL,
    Medicos_ID INT NOT NULL,
    Atendente_ID INT NOT NULL,
    FOREIGN KEY (Paciente_CPF) REFERENCES Paciente(CPF),
    FOREIGN KEY (Medicos_ID) REFERENCES Medicos(Funcionario_ID),
    FOREIGN KEY (Atendente_ID) REFERENCES Atendente(Funcionario_ID)
);

CREATE TABLE Receita (
    idReceita INT AUTO_INCREMENT PRIMARY KEY,
    medicamento VARCHAR(45) NOT NULL,
    data DATE NOT NULL,
    consumo VARCHAR(45) NOT NULL,
    Prontuario_idProntuario INT NOT NULL,
    FOREIGN KEY (Prontuario_idProntuario) REFERENCES Prontuario(idProntuario)
);

CREATE TABLE Exames (
    idExames INT AUTO_INCREMENT PRIMARY KEY,
    tipo_exame VARCHAR(45) NOT NULL,
    resultado VARCHAR(45) NOT NULL,
    data_solicitacao DATE NOT NULL,
    data_realizacao DATE NOT NULL,
    Prontuario_idProntuario INT NOT NULL,
    FOREIGN KEY (Prontuario_idProntuario) REFERENCES Prontuario(idProntuario)
);

CREATE TABLE Consulta (
    idConsulta INT AUTO_INCREMENT PRIMARY KEY,
    data_consulta DATE NOT NULL,
    Paciente_CPF CHAR(11) NOT NULL,
    Medicos_ID INT NOT NULL,
    Sala_idSala INT NOT NULL,
    FOREIGN KEY (Paciente_CPF) REFERENCES Paciente(CPF),
    FOREIGN KEY (Medicos_ID) REFERENCES Medicos(Funcionario_ID),
    FOREIGN KEY (Sala_idSala) REFERENCES Sala(idSala)
);

CREATE TABLE Procedimento (
    idProcedimento INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_realizacao DATE NOT NULL,
    Paciente_CPF CHAR(11) NOT NULL,
    Medicos_ID INT NOT NULL,
    FOREIGN KEY (Paciente_CPF) REFERENCES Paciente(CPF),
    FOREIGN KEY (Medicos_ID) REFERENCES Medicos(Funcionario_ID)
);

INSERT INTO Setor (nome) VALUES
  ('Emergência'),
  ('UTI Adulto'),
  ('UTI Pediátrica'),
  ('UTI Neonatal'),
  ('Centro Cirúrgico'),
  ('Internação Clínica'),
  ('Internação Cirúrgica'),
  ('Maternidade'),
  ('Pediatria'),
  ('Hospital Dia');

INSERT INTO Funcionarios (nome, data_nascimento, endereco, data_de_admissao, Setor_idSetor) VALUES
  ('Juliana Rodrigues Ribeiro', '1967-03-03', 'Av. Sete de Setembro, 850', '2022-01-07', 1),
  ('Marcos Araújo Silva', '1987-10-06', 'Av. Paralela, 48', '2011-12-06', 2),
  ('Aline Santos Souza', '1969-01-26', 'Av. Oceânica, 70', '2022-09-07', 3),
  ('Lucas Ribeiro Ribeiro', '1991-02-25', 'Rua das Flores, 600', '2023-02-18', 4),
  ('Ana Souza Silva', '1989-12-21', 'Rua da Paz, 306', '2019-05-27', 5),
  ('Felipe Santos Araújo', '1978-11-03', 'Rua da Paz, 115', '2023-01-17', 6),
  ('Marcos Santos Lima', '1996-12-11', 'Av. Sete de Setembro, 587', '2011-05-04', 7),
  ('Bruno Ribeiro Lima', '1984-03-07', 'Rua do Carmo, 486', '2023-02-18', 8),
  ('Patrícia Pereira Souza', '1973-01-24', 'Av. Paralela, 93', '2022-11-19', 9),
  ('Beatriz Almeida Costa', '1997-09-21', 'Rua Bahia, 304', '2023-08-29', 10),
  ('João Lima Rodrigues', '1972-05-26', 'Rua do Carmo, 165', '2020-12-19', 1),
  ('Ana Ribeiro Santos', '1999-04-19', 'Rua do Carmo, 358', '2017-11-08', 2),
  ('Larissa Gomes Almeida', '1968-02-01', 'Av. Sete de Setembro, 977', '2016-01-21', 3),
  ('Mariana Ribeiro Santos', '1967-09-22', 'Rua Chile, 672', '2022-12-18', 4),
  ('Camila Carvalho Rodrigues', '1994-12-30', 'Rua do Carmo, 33', '2020-05-10', 5),
  ('Juliana Araújo Santos', '1987-02-23', 'Rua das Flores, 233', '2016-06-12', 6),
  ('Thiago Souza Rodrigues', '1982-07-16', 'Rua Bahia, 92', '2013-09-24', 7),
  ('Aline Lima Pereira', '1971-02-22', 'Av. Oceânica, 894', '2022-05-05', 8),
  ('Mariana Rodrigues Costa', '1995-08-17', 'Av. Oceânica, 990', '2015-03-06', 9),
  ('João Oliveira Oliveira', '1975-05-29', 'Av. Paralela, 22', '2020-11-16', 10),
  ('Rafael Pereira Silva', '1971-07-15', 'Av. Oceânica, 557', '2018-04-13', 1),
  ('Juliana Carvalho Martins', '1988-02-15', 'Rua das Flores, 477', '2025-04-07', 2),
  ('Aline Rodrigues Rodrigues', '1969-08-24', 'Rua Bahia, 659', '2018-12-25', 3),
  ('Lucas Santos Souza', '1984-10-07', 'Rua da Paz, 122', '2017-08-17', 4),
  ('João Silva Araújo', '1971-10-15', 'Av. Sete de Setembro, 981', '2018-02-26', 5),
  ('João Martins Souza', '1992-07-18', 'Av. Oceânica, 162', '2024-03-25', 6),
  ('Patrícia Araújo Costa', '1986-04-09', 'Av. Sete de Setembro, 128', '2020-12-12', 7),
  ('Renata Almeida Pereira', '1968-11-08', 'Rua da Paz, 114', '2017-09-07', 8),
  ('Renata Martins Carvalho', '1972-03-30', 'Rua das Flores, 220', '2021-11-06', 9),
  ('Juliana Carvalho Lima', '1966-03-20', 'Rua Chile, 668', '2012-01-16', 10);

UPDATE Setor SET gestor_ID = 1 WHERE idSetor = 1;
UPDATE Setor SET gestor_ID = 2 WHERE idSetor = 2;
UPDATE Setor SET gestor_ID = 3 WHERE idSetor = 3;
UPDATE Setor SET gestor_ID = 4 WHERE idSetor = 4;
UPDATE Setor SET gestor_ID = 5 WHERE idSetor = 5;
UPDATE Setor SET gestor_ID = 6 WHERE idSetor = 6;
UPDATE Setor SET gestor_ID = 7 WHERE idSetor = 7;
UPDATE Setor SET gestor_ID = 8 WHERE idSetor = 8;
UPDATE Setor SET gestor_ID = 9 WHERE idSetor = 9;
UPDATE Setor SET gestor_ID = 10 WHERE idSetor = 10;

INSERT INTO Sala (especialidade, andar) VALUES
  ('Cardiologia', '1º andar'),
  ('Ortopedia', '2º andar'),
  ('Neurologia', '3º andar'),
  ('Pediatria', '4º andar'),
  ('Ginecologia', '5º andar'),
  ('Clínica Geral', '1º andar'),
  ('Cirurgia Geral', '2º andar'),
  ('Intensivista', '3º andar'),
  ('Oncologia', '4º andar'),
  ('Radiologia', '5º andar');

INSERT INTO Medicos (Funcionario_ID, Especialidade, crm) VALUES
  (1, 'Cardiologia', 'CRM-BA 10000'),
  (2, 'Ortopedia', 'CRM-BA 10037'),
  (3, 'Neurologia', 'CRM-BA 10074'),
  (4, 'Pediatria', 'CRM-BA 10111'),
  (5, 'Ginecologia', 'CRM-BA 10148'),
  (6, 'Clínica Geral', 'CRM-BA 10185'),
  (7, 'Cirurgia Geral', 'CRM-BA 10222'),
  (8, 'Intensivista', 'CRM-BA 10259'),
  (9, 'Oncologia', 'CRM-BA 10296'),
  (10, 'Radiologia', 'CRM-BA 10333');

INSERT INTO Enfermeiros (Funcionario_ID, coren) VALUES
  (11, 'COREN-BA 20143'),
  (12, 'COREN-BA 20156'),
  (13, 'COREN-BA 20169'),
  (14, 'COREN-BA 20182'),
  (15, 'COREN-BA 20195'),
  (16, 'COREN-BA 20208'),
  (17, 'COREN-BA 20221'),
  (18, 'COREN-BA 20234'),
  (19, 'COREN-BA 20247'),
  (20, 'COREN-BA 20260');

INSERT INTO Atendente (Funcionario_ID) VALUES
  (21),
  (22),
  (23),
  (24),
  (25),
  (26),
  (27),
  (28),
  (29),
  (30);

INSERT INTO Medico_Sala (Medicos_ID, Sala_idSala) VALUES
  (1, 1),
  (2, 2),
  (3, 3),
  (4, 4),
  (5, 5),
  (6, 6),
  (7, 7),
  (8, 8),
  (9, 9),
  (10, 10);

INSERT INTO Ala (andar, Especialidade) VALUES
  ('1º andar', 'Internação clínica'),
  ('2º andar', 'Internação cirúrgica'),
  ('3º andar', 'Obstetrícia / Maternidade'),
  ('4º andar', 'Pediatria'),
  ('5º andar', 'UTI adulto'),
  ('1º andar', 'UTI pediátrica'),
  ('2º andar', 'UTI neonatal'),
  ('3º andar', 'Cuidados intermediários neonatais'),
  ('4º andar', 'UCI adulto'),
  ('5º andar', 'Hospital Dia');

INSERT INTO Leito (andar, tipo, status, Ala_ID) VALUES
  ('5º andar', 'UTI adulto', 'Ocupado', 5),
  ('5º andar', 'UTI adulto', 'Ocupado', 5),
  ('5º andar', 'UTI adulto', 'Livre', 5),
  ('5º andar', 'UTI adulto', 'Livre', 5),
  ('5º andar', 'UTI adulto', 'Livre', 5),
  ('5º andar', 'UTI adulto', 'Livre', 5),
  ('5º andar', 'UTI adulto', 'Livre', 5),
  ('5º andar', 'UTI adulto', 'Livre', 5),
  ('5º andar', 'UTI adulto', 'Livre', 5),
  ('5º andar', 'UTI adulto', 'Livre', 5),
  ('1º andar', 'UTI pediátrica', 'Ocupado', 6),
  ('1º andar', 'UTI pediátrica', 'Livre', 6),
  ('1º andar', 'UTI pediátrica', 'Livre', 6),
  ('1º andar', 'UTI pediátrica', 'Livre', 6),
  ('1º andar', 'UTI pediátrica', 'Livre', 6),
  ('2º andar', 'UTI neonatal', 'Ocupado', 7),
  ('2º andar', 'UTI neonatal', 'Livre', 7),
  ('2º andar', 'UTI neonatal', 'Livre', 7),
  ('2º andar', 'UTI neonatal', 'Livre', 7),
  ('2º andar', 'UTI neonatal', 'Livre', 7),
  ('1º andar', 'Internação clínica', 'Ocupado', 1),
  ('1º andar', 'Internação clínica', 'Livre', 1),
  ('2º andar', 'Internação cirúrgica', 'Livre', 2),
  ('2º andar', 'Internação cirúrgica', 'Livre', 2),
  ('3º andar', 'Obstetrícia / Maternidade', 'Livre', 3),
  ('3º andar', 'Obstetrícia / Maternidade', 'Livre', 3),
  ('4º andar', 'Pediatria', 'Livre', 4),
  ('4º andar', 'Pediatria', 'Livre', 4),
  ('3º andar', 'Cuidados intermediários neonatais', 'Livre', 8),
  ('3º andar', 'Cuidados intermediários neonatais', 'Livre', 8),
  ('4º andar', 'UCI adulto', 'Livre', 9),
  ('4º andar', 'UCI adulto', 'Livre', 9),
  ('5º andar', 'Hospital Dia', 'Livre', 10),
  ('5º andar', 'Hospital Dia', 'Livre', 10);

INSERT INTO Enfermeiro_Leito (Enfermeiros_ID, Leito_ID) VALUES
  (11, 1),
  (12, 2),
  (13, 11),
  (14, 16),
  (15, 21),
  (16, 22),
  (17, 25),
  (18, 27),
  (19, 3),
  (20, 33);

INSERT INTO UTI_adulto (andar, Leito_ID) VALUES
  ('5º andar', 1),
  ('5º andar', 2),
  ('5º andar', 3),
  ('5º andar', 4),
  ('5º andar', 5),
  ('5º andar', 6),
  ('5º andar', 7),
  ('5º andar', 8),
  ('5º andar', 9),
  ('5º andar', 10);

INSERT INTO UTI_pediatrica (andar, Leito_ID) VALUES
  ('1º andar', 11),
  ('1º andar', 12),
  ('1º andar', 13),
  ('1º andar', 14),
  ('1º andar', 15),
  ('2º andar', 16),
  ('2º andar', 17),
  ('2º andar', 18),
  ('2º andar', 19),
  ('2º andar', 20);

INSERT INTO Banco_de_sangue (andar, quantidade_A_positivo, quantidade_A_negativo, quantidade_B_positivo, quantidade_B_negativo, quantidade_AB_positivo, quantidade_AB_negativo, quantidade_O_positivo, quantidade_O_negativo) VALUES
  ('1º andar', 64, 13, 48, 8, 10, 6, 58, 27),
  ('2º andar', 54, 21, 36, 13, 12, 4, 60, 36),
  ('3º andar', 45, 12, 27, 11, 20, 6, 33, 10),
  ('1º andar', 70, 13, 45, 7, 11, 6, 87, 35),
  ('2º andar', 79, 16, 38, 4, 12, 2, 59, 25),
  ('3º andar', 32, 15, 28, 10, 5, 8, 74, 35),
  ('1º andar', 61, 7, 57, 4, 17, 4, 91, 38),
  ('2º andar', 31, 18, 55, 8, 7, 7, 89, 22),
  ('3º andar', 67, 7, 25, 5, 9, 1, 49, 28),
  ('1º andar', 77, 19, 56, 5, 20, 6, 49, 27);

INSERT INTO Doenca (nome, tipo) VALUES
  ('Hipertensão arterial', 'Cardiovascular'),
  ('Diabetes tipo 2', 'Metabólica'),
  ('Asma', 'Respiratória'),
  ('Pneumonia', 'Infecciosa'),
  ('Infarto agudo do miocárdio', 'Cardiovascular'),
  ('AVC', 'Neurológica'),
  ('Insuficiência renal', 'Renal'),
  ('Fratura de fêmur', 'Ortopédica'),
  ('Dengue', 'Infecciosa'),
  ('Icterícia neonatal', 'Neonatal');

INSERT INTO Restricao (nome, tipo) VALUES
  ('Alergia a penicilina', 'Medicamento'),
  ('Alergia a dipirona', 'Medicamento'),
  ('Alergia a látex', 'Material'),
  ('Intolerância à lactose', 'Alimentar'),
  ('Restrição de sal', 'Dieta'),
  ('Restrição de açúcar', 'Dieta'),
  ('Gestante', 'Condição'),
  ('Uso de anticoagulante', 'Medicamento'),
  ('Alergia a iodo', 'Contraste'),
  ('Marca-passo', 'Equipamento');

INSERT INTO Paciente (CPF, nome, endereco, sexo, tipodosangue, convenio, data_nascimento) VALUES
  ('52000007919', 'Eduardo Carvalho Costa', 'Rua Bahia, 688', 'M', 'A+', 'SUS', '1969-02-02'),
  ('52000015838', 'Diego Lima Rodrigues', 'Rua da Paz, 554', 'M', 'O+', 'Bradesco Saúde', '1976-04-13'),
  ('52000023757', 'Felipe Lima Silva', 'Rua Bahia, 805', 'M', 'B+', 'Bradesco Saúde', '2017-05-12'),
  ('52000031676', 'Gustavo Silva Gomes', 'Rua da Paz, 186', 'M', 'O-', 'Bradesco Saúde', '2026-08-25'),
  ('52000039595', 'Bruno Araújo Carvalho', 'Av. Sete de Setembro, 579', 'M', 'AB+', 'Unimed', '1979-04-01'),
  ('52000047514', 'Patrícia Ribeiro Lima', 'Rua Bahia, 813', 'F', 'A-', 'Unimed', '1973-04-08'),
  ('52000055433', 'Tatiana Lima Silva', 'Av. Paralela, 205', 'F', 'O+', 'SulAmérica', '1998-11-02'),
  ('52000063352', 'Carlos Gomes Santos', 'Rua Bahia, 585', 'M', 'B-', 'Unimed', '2016-03-20'),
  ('52000071271', 'Rodrigo Santos Almeida', 'Rua do Carmo, 637', 'M', 'AB-', 'SUS', '1961-10-05'),
  ('52000079190', 'Larissa Lima Souza', 'Rua Chile, 473', 'F', 'O+', 'SUS', '1955-06-19');

INSERT INTO Paciente_Doenca (Paciente_CPF, Doenca_id) VALUES
  ('52000007919', 4),
  ('52000015838', 5),
  ('52000023757', 4),
  ('52000031676', 10),
  ('52000039595', 1),
  ('52000047514', 2),
  ('52000055433', 7),
  ('52000063352', 3),
  ('52000071271', 8),
  ('52000079190', 6);

INSERT INTO Paciente_Restricao (Paciente_CPF, Restricao_ID) VALUES
  ('52000007919', 1),
  ('52000015838', 2),
  ('52000023757', 3),
  ('52000031676', 4),
  ('52000039595', 5),
  ('52000047514', 6),
  ('52000055433', 7),
  ('52000063352', 8),
  ('52000071271', 9),
  ('52000079190', 10);

INSERT INTO Internacao (Paciente_CPF, Leito_ID, data_entrada, data_saida) VALUES
  ('52000007919', 1, '2026-09-25', NULL),
  ('52000015838', 2, '2026-09-27', NULL),
  ('52000023757', 11, '2026-09-28', NULL),
  ('52000031676', 16, '2026-09-20', NULL),
  ('52000039595', 21, '2026-09-29', NULL),
  ('52000047514', 22, '2026-08-01', '2026-08-06'),
  ('52000055433', 25, '2026-07-10', '2026-07-13'),
  ('52000063352', 27, '2026-06-02', '2026-06-07'),
  ('52000071271', 3, '2026-05-03', '2026-05-17'),
  ('52000079190', 33, '2026-08-20', '2026-08-20'),
  ('52000007919', 23, '2026-03-01', '2026-03-08'),
  ('52000047514', 4, '2026-02-10', '2026-02-20');

INSERT INTO Transfusao (Paciente_CPF, Banco_de_sangue_id, tipo_sanguineo, quantidade, data_transfusao) VALUES
  ('52000007919', 1, 'A+', 4, '2026-06-10'),
  ('52000015838', 2, 'O+', 2, '2026-07-29'),
  ('52000023757', 3, 'B+', 3, '2026-09-25'),
  ('52000031676', 4, 'O-', 2, '2026-09-04'),
  ('52000039595', 5, 'AB+', 4, '2026-03-08'),
  ('52000047514', 6, 'A-', 4, '2026-03-04'),
  ('52000055433', 7, 'O+', 4, '2026-05-25'),
  ('52000063352', 8, 'B-', 3, '2026-02-19'),
  ('52000071271', 9, 'AB-', 2, '2026-05-21'),
  ('52000079190', 10, 'O+', 1, '2026-03-27');

INSERT INTO Acompanhante (CPF, nome, data_nascimento, sexo, parentesco, Paciente_CPF) VALUES
  ('52003959500', 'Carla Santos Gomes', '1966-12-05', 'F', 'Mãe', '52000007919'),
  ('52003967419', 'Juliana Pereira Oliveira', '1980-12-24', 'F', 'Pai', '52000015838'),
  ('52003975338', 'Thiago Santos Rodrigues', '1999-09-11', 'M', 'Irmão(ã)', '52000023757'),
  ('52003983257', 'Juliana Ribeiro Martins', '1970-01-13', 'F', 'Cônjuge', '52000031676'),
  ('52003991176', 'Thiago Rodrigues Lima', '1978-02-11', 'M', 'Filho(a)', '52000039595'),
  ('52003999095', 'Aline Souza Costa', '1974-04-15', 'F', 'Tio(a)', '52000047514'),
  ('52004007014', 'Thiago Costa Silva', '1975-02-28', 'M', 'Avó/Avô', '52000055433'),
  ('52004014933', 'Renata Carvalho Silva', '1977-03-29', 'F', 'Mãe', '52000063352'),
  ('52004022852', 'Beatriz Araújo Pereira', '1982-12-23', 'F', 'Pai', '52000071271'),
  ('52004030771', 'João Gomes Souza', '1999-04-24', 'M', 'Irmão(ã)', '52000079190');

INSERT INTO Prontuario (estado, data_abertura, diagnostico, observacoes, Paciente_CPF, Medicos_ID, Atendente_ID) VALUES
  ('Aberto', '2026-02-27', 'Pneumonia grave', 'Paciente estável', '52000007919', 8, 21),
  ('Em andamento', '2026-05-20', 'Pós-operatório', 'Necessita monitoramento', '52000015838', 8, 22),
  ('Encerrado', '2026-01-25', 'Infarto agudo', 'Em observação', '52000023757', 8, 23),
  ('Aberto', '2026-05-23', 'Fratura', 'Em observação', '52000031676', 8, 24),
  ('Encerrado', '2026-03-10', 'Hipertensão', 'Alta com orientações', '52000039595', 1, 25),
  ('Em andamento', '2026-02-15', 'Diabetes tipo 2', 'Acompanhamento mensal', '52000047514', 6, 26),
  ('Encerrado', '2026-07-09', 'Insuficiência renal', 'Alta após tratamento', '52000055433', 6, 27),
  ('Aberto', '2026-06-01', 'Asma', 'Uso de bombinha', '52000063352', 4, 28),
  ('Encerrado', '2026-05-02', 'Fratura de fêmur', 'Pós-cirurgia concluído', '52000071271', 2, 29),
  ('Em andamento', '2026-08-19', 'AVC', 'Reabilitação em curso', '52000079190', 3, 30);

INSERT INTO Receita (medicamento, data, consumo, Prontuario_idProntuario) VALUES
  ('Amoxicilina 500mg', '2026-02-27', '1 cápsula a cada 8h', 1),
  ('Paracetamol 750mg', '2026-05-20', '1 comprimido a cada 6h', 2),
  ('AAS 100mg', '2026-01-25', '1 comprimido ao dia', 3),
  ('Ibuprofeno 600mg', '2026-05-23', '1 comprimido a cada 8h', 4),
  ('Losartana 50mg', '2026-03-10', '1 comprimido ao dia', 5),
  ('Metformina 850mg', '2026-02-15', '1 comprimido após o almoço', 6),
  ('Furosemida 40mg', '2026-07-09', '1 comprimido pela manhã', 7),
  ('Salbutamol spray', '2026-06-01', '2 jatos em caso de crise', 8),
  ('Tramadol 50mg', '2026-05-02', '1 cápsula a cada 8h', 9),
  ('Clopidogrel 75mg', '2026-08-19', '1 comprimido ao dia', 10);

INSERT INTO Exames (tipo_exame, resultado, data_solicitacao, data_realizacao, Prontuario_idProntuario) VALUES
  ('Raio-X de tórax', 'Opacidade pulmonar', '2026-02-27', '2026-02-27', 1),
  ('Hemograma', 'Dentro do normal', '2026-05-20', '2026-05-21', 2),
  ('Eletrocardiograma', 'Alteração isquêmica', '2026-01-25', '2026-01-25', 3),
  ('Raio-X de perna', 'Fratura confirmada', '2026-05-23', '2026-05-23', 4),
  ('Eletrocardiograma', 'Normal', '2026-03-10', '2026-03-10', 5),
  ('Glicemia em jejum', 'Elevada', '2026-02-15', '2026-02-16', 6),
  ('Ureia e creatinina', 'Alteradas', '2026-07-09', '2026-07-09', 7),
  ('Espirometria', 'Obstrução leve', '2026-06-01', '2026-06-03', 8),
  ('Raio-X de fêmur', 'Consolidação ok', '2026-05-02', '2026-05-02', 9),
  ('Tomografia de crânio', 'Lesão isquêmica', '2026-08-19', '2026-08-19', 10);

INSERT INTO Consulta (data_consulta, Paciente_CPF, Medicos_ID, Sala_idSala) VALUES
  ('2026-03-12', '52000007919', 6, 6),
  ('2026-04-15', '52000015838', 1, 1),
  ('2026-05-10', '52000023757', 4, 4),
  ('2026-06-20', '52000031676', 4, 4),
  ('2026-07-05', '52000039595', 1, 1),
  ('2026-08-11', '52000047514', 6, 6),
  ('2026-09-02', '52000055433', 3, 3),
  ('2026-09-14', '52000063352', 4, 4),
  ('2026-10-01', '52000071271', 2, 2),
  ('2026-10-20', '52000079190', 3, 3);

INSERT INTO Procedimento (nome, tipo, valor, data_realizacao, Paciente_CPF, Medicos_ID) VALUES
  ('Drenagem torácica', 'Cirúrgico', 1800.00, '2026-02-28', '52000007919', 8),
  ('Curativo complexo', 'Ambulatorial', 150.00, '2026-05-22', '52000015838', 8),
  ('Angioplastia', 'Cirúrgico', 12500.00, '2026-01-26', '52000023757', 1),
  ('Imobilização', 'Ortopédico', 400.00, '2026-05-23', '52000031676', 2),
  ('Cateterismo', 'Cardíaco', 9800.00, '2026-03-11', '52000039595', 1),
  ('Aplicação de insulina', 'Ambulatorial', 80.00, '2026-02-16', '52000047514', 6),
  ('Hemodiálise', 'Renal', 1200.00, '2026-07-10', '52000055433', 6),
  ('Nebulização', 'Ambulatorial', 90.00, '2026-06-01', '52000063352', 4),
  ('Fixação de fêmur', 'Cirúrgico', 15000.00, '2026-05-03', '52000071271', 7),
  ('Fisioterapia motora', 'Reabilitação', 250.00, '2026-08-25', '52000079190', 3);