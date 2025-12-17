create database Bd1612;
use Bd1612;

create table Campus  (
codCampus  int not null auto_increment,
nomeCampus  varchar(45),
endereco  varchar(45),
telefone  varchar(45),
constraint codCampus primary key (codCampus));

create table Departamento   (
codDepartamento   int not null auto_increment,
nomeDepartamento   varchar(45),
codCampus  int not null,
constraint codDepartamento  primary key (codDepartamento ),
constraint fkcodCampus  foreign key (codCampus ) references Campus (codCampus ));

CREATE TABLE Sala (
codSala int not null auto_increment,
nomeSala varchar(45),
capacidade int,
codCampusSA int ,
constraint pkcodSala primary key (codSala),
constraint fkcodCampusSA foreign key (codCampusSA) references Campus (codCampus));

CREATE TABLE Professor (
    codProfessor int not null auto_increment,
    nomeProfessor varchar(45),
    email varchar(45),
    dataContratacao date,
    codDepartamento int,
   constraint pkcodProfessor primary key (codProfessor),
constraint fkcodDepartamento  foreign key (codDepartamento ) references Departamento (codDepartamento ));

CREATE TABLE Aluno (
codAluno int not null auto_increment,
matricula varchar(45) ,
nomeAluno varchar(45) ,
dataNascimento date,
codCampusA int,
constraint pkcodAluno primary key (codAluno),
constraint fkcodCampusA foreign key (codCampusA) references Campus (codCampus));

CREATE TABLE Cargo (
codCargo int not null auto_increment,
descricaoCargo varchar(100),
constraint pkcodCargo primary key (codCargo));

CREATE TABLE Funcionario (
codFuncionario int not null auto_increment,
nomeFuncionario varchar(45),
email varchar(45),
salario decimal(10,2) ,
codCampusFu int,
codCargoFU int,
constraint pkcodFuncionario primary key (codFuncionario),
constraint fkcodCampusFU foreign key (codCampusFU) references Campus(codCampus),
constraint fkcodCargoFu  foreign key (codCargoFU) references Cargo (codCargo));

CREATE TABLE Curso (
    codCurso int not null auto_increment,
    nomeCurso varchar(45),
    cargaHoraria int not null,
    codDepartamentoCU int,
 constraint pkcodCurso primary key (codCurso),
  constraint fkcodDepartamentoCU foreign key (codDepartamentoCU) references Departamento(codDepartamento));

CREATE TABLE Disciplina (
    codDisciplina int not null auto_increment,
    nomeDisciplina varchar(45),
    cargaHoraria int,
    codCurso int,
  constraint pkcodDisciplina primary key (codDisciplina),
  constraint fkcodCurso  foreign key (codCurso) references Curso(codCurso));
  
  CREATE TABLE Turma (
    codTurma int,
    semestre varchar(45),
    ano varchar(45),
    codProfessorTU int,
    codDisciplinaTU int,
    codSalaTU int,
    dataTermino date,
    constraint pkcodturma primary key (codturma),
    constraint fkcodProfessorTU foreign key (codProfessorTU) references Professor(codProfessor),
  constraint fkcodDisciplinaTU foreign key (codDisciplinaTU) references Disciplina(codDisciplina),
   constraint fkcodSalaTU foreign key (codSalaTU) references Sala (codSala));

CREATE TABLE Matricula (
    codMatricula INT not null auto_increment,
    codAlunoMA int,
    codTurmaMA int,
    dataMatricula date,
  constraint pkcodMatricula primary key (codMatricula),
  constraint fkcodAlunoMA foreign key (codAlunoMA) references Aluno(codAluno),
   constraint fkcodTurmaMA  foreign key(codTurmaMA) references Turma(codTurma));

CREATE TABLE HistoricoNota (
    codHistorico int not null auto_increment,
    codMatriculaHI int,
    notaFinal decimal(10,2),
    frequencia decimal(10,2),
   constraint pkcodHistorico primary key (codHistorico),
   constraint fkcodMatriculaHI foreign key (codMatriculaHI) references Matricula(codMatricula));
   
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (1,'BH Centro','Rua A 100 BH','(31)9999-0001');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (2,'BH Savassi','Av B 200 BH','(31)9999-0002');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (3,'Contagem','Rua C 300 Contagem','(31)9999-0003');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (4,'Uberlândia','Av D 400 Uberlândia','(34)9999-0004');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (5,'Juiz de Fora','Rua E 500 JF','(32)9999-0005');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (6,'BH Virtual','Online BH','(31)9999-0006');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (7,'Betim','Av F 600 Betim','(31)9999-0007');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (8,'Divinópolis','Rua G 700 Divinópolis','(37)9999-0008');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (9,'Patos de Minas','Av H 800 Patos','(38)9999-0009');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (10,'Vale do Aço','Rua I 900 Ipatinga','(31)9999-0010');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (11,'Triângulo','Av J 1000 Uberaba','(34)9999-0011');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (12,'Norte MG','Rua K 1100 Montes Claros','(38)9999-0012');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (13,'Sul MG','Av L 1200 Varginha','(35)9999-0013');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (14,'Leste MG','Rua M 1300 Teófilo Otoni','(32)9999-0014');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (15,'Oeste MG','Av N 1400 Unaí','(38)9999-0015');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (16,'Central MG','Rua O 1500 Sete Lagoas','(31)9999-0016');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (17,'Pampulha','Av P 1600 BH','(31)9999-0017');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (18,'Buritis','Rua Q 1700 BH','(31)9999-0018');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (19,'Funcionários','Av R 1800 BH','(31)9999-0019');
INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) VALUES (20,'Sion','Rua S 1900 BH','(31)9999-0020');

select * from Campus;

INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (1,'Ciência da Computação',7);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (2,'Engenharia Software',14);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (3,'Administração',2);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (4,'Marketing',19);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (5,'Direito',11);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (6,'Engenharia Civil',4);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (7,'Medicina',20);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (8,'Enfermagem',3);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (9,'Odontologia',16);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (10,'Farmácia',9);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (11,'Contabilidade',5);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (12,'Economia',18);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (13,'Psicologia',1);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (14,'Pedagogia',13);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (15,'Arquitetura',10);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (16,'Design',6);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (17,'Jornalismo',15);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (18,'Publicidade',8);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (19,'Eng Mecânica',12);
INSERT INTO Departamento (codDepartamento, nomeDepartamento, codCampus) VALUES (20,'Eng Elétrica',17);

select * from Departamento ;

INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (1,'Sala A1',30,7);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (2,'Lab B1',25,14);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (3,'Sala C1',40,2);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (4,'Lab D1',20,19);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (5,'Sala E1',35,11);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (6,'Lab F1',28,4);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (7,'Sala G1',45,20);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (8,'Lab H1',22,3);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (9,'Sala I1',50,16);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (10,'Lab J1',18,9);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (11,'Sala K1',32,5);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (12,'Lab L1',26,18);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (13,'Sala M1',38,1);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (14,'Lab N1',24,13);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (15,'Sala O1',42,10);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (16,'Lab P1',20,6);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (17,'Sala Q1',36,15);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (18,'Lab R1',29,8);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (19,'Sala S1',44,12);
INSERT INTO Sala (codSala, nomeSala, capacidade, codCampusSA) VALUES (20,'Lab T1',23,17);

select * from Sala;

INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (1,'Coordenador');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (2,'Analista RH');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (3,'Assistente Admin');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (4,'Diretor');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (5,'Técnico TI');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (6,'Secretária');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (7,'Auxiliar Contábil');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (8,'Supervisor');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (9,'Gerente');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (10,'Estagiário');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (11,'Consultor');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (12,'Auditor');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (13,'Analista Financeiro');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (14,'Assistente TI');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (15,'Coordenador Pedagógico');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (16,'Técnico Laboratório');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (17,'Bibliotecário');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (18,'Manutentor');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (19,'Motorista');
INSERT INTO Cargo (codCargo, descricaoCargo) VALUES (20,'Zelador');

select * from Cargo;

INSERT INTO Professor (codProfessor, nomeProfessor, email, dataContratacao, codDepartamento) VALUES (1,'Ana Silva','ana@univ.br','2020-01-15',1);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (2,'João Santos','joao@univ.br','2019-03-10',2);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (3,'Maria Oliveira','maria@univ.br','2021-05-20',3);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (4,'Pedro Costa','pedro@univ.br','2018-07-12',4);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (5,'Carla Lima','carla@univ.br','2022-02-28',5);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (6,'Roberto Almeida','roberto@univ.br','2017-09-05',6);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (7,'Fernanda Souza','fernanda@univ.br','2020-11-18',7);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (8,'Lucas Pereira','lucas@univ.br','2019-12-03',8);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES(9,'Juliana Ferreira','juliana@univ.br','2021-08-22',9);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (10,'Marcos Rocha','marcos@univ.br','2018-04-14',10);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (11,'Patricia Dias','patricia@univ.br','2022-06-09',11);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (12,'Gustavo Mendes','gustavo@univ.br','2020-10-25',12);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (13,'Camila Barbosa','camila@univ.br','2019-01-30',13);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (14,'Rafael Nunes','rafael@univ.br','2021-03-17',14);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (15,'Sofia Carvalho','sofia@univ.br','2018-11-08',15);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (16,'Thiago Martins','thiago@univ.br','2022-07-21',16);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (17,'Larissa Ribeiro','larissa@univ.br','2020-05-12',17);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (18,'Eduardo Lopes','eduardo@univ.br','2019-09-27',18);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (19,'Vanessa Castro','vanessa@univ.br','2021-12-04',19);
INSERT INTO Professor (codProfessor, nomeProfessor,email,dataContratacao,codDepartamento) VALUES (20,'André Pinto','andre@univ.br','2018-02-19',20);


select * from Professor;

INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (1,'2025001','Lucas Silva','2005-03-15',1);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (2,'2025002','Mariana Costa','2004-07-22',2);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (3,'2025003','Gabriel Santos','2005-11-08',3);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (4,'2025004','Isabela Oliveira','2004-01-30',4);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (5,'2025005','Matheus Lima','2005-09-12',5);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (6,'2025006','Sofia Almeida','2004-05-25',6);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (7,'2025007','Enzo Souza','2005-12-03',7);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (8,'2025008','Valentina Pereira','2004-08-18',8);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (9,'2025009','Arthur Ferreira','2005-04-07',9);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (10,'2025010','Alice Rocha','2004-10-14',10);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES (11,'2025011','Heitor Dias','2005-02-28',11);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES (12,'2025012','Helena Mendes','2004-06-09',12);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (13,'2025013','Theo Barbosa','2005-11-21',13);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (14,'2025014','Laura Nunes','2004-03-17',14);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (15,'2025015','Yago Carvalho','2005-07-05',15);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (16,'2025016','Lívia Martins','2004-12-12',16);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (17,'2025017','Bento Ribeiro','2005-01-30',17);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (18,'2025018','Júlia Lopes','2004-09-27',18);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES (19,'2025019','Davide Castro','2005-05-04',19);
INSERT INTO Aluno (codAluno, matricula, nomeAluno, dataNascimento, codCampusA) VALUES  (20,'2025020','Manuela Pinto','2004-11-19',20);

select * from Aluno;

INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (1,'Carlos Silva','carlos@univ.br',3500.00,1,1);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (2,'Renata Souza','renata@univ.br',2800.00,2,2);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (3,'Paulo Lima','paulo@univ.br',2500.00,3,3);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (4,'Mônica Santos','monica@univ.br',2200.00,4,4);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (5,'Diego Oliveira','diego@univ.br',3000.00,5,5);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (6,'Tatiana Costa','tatiana@univ.br',2600.00,6,6);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (7,'Felipe Almeida','felipe@univ.br',2400.00,7,7);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (8,'Bianca Ferreira','bianca@univ.br',2300.00,8,8);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (9,'Ricardo Rocha','ricardo@univ.br',2700.00,9,9);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (10,'Amanda Dias','amanda@univ.br',2100.00,10,10);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (11,'Sergio Mendes','sergio@univ.br',2900.00,11,11);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (12,'Natália Barbosa','natalia@univ.br',2550.00,12,12);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (13,'Bruno Nunes','bruno@univ.br',2350.00,13,13);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (14,'Cristina Carvalho','cristina@univ.br',2450.00,14,14);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (15,'Marcelo Martins','marcelo@univ.br',3100.00,15,15);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (16,'Priscila Ribeiro','priscila@univ.br',2250.00,16,16);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (17,'Wagner Lopes','wagner@univ.br',2650.00,17,17);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (18,'Eliane Castro','eliane@univ.br',2150.00,18,18);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (19,'Otávio Pinto','otavio@univ.br',2750.00,19,19);
INSERT INTO Funcionario (codFuncionario, nomeFuncionario, email, salario, codCampusFu, codCargoFU) VALUES (20,'Vera Moreira','vera@univ.br',2850.00,20,20);

select * from Funcionario;

INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (1,'Bacharelado CC',3600,1);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (2,'Engenharia Software',4200,2);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (3,'Administração',3200,3);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (4,'Marketing',2800,4);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (5,'Direito',5200,5);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (6,'Engenharia Civil',4500,6);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (7,'Medicina',7200,7);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (8,'Enfermagem',3800,8);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (9,'Odontologia',4800,9);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (10,'Farmácia',4100,10);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (11,'Contabilidade',3000,11);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (12,'Economia',3400,12);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (13,'Psicologia',3600,13);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (14,'Pedagogia',3200,14);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (15,'Arquitetura',4400,15);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (16,'Design Gráfico',3000,16);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (17,'Jornalismo',3600,17);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (18,'Publicidade',3400,18);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (19,'Eng Mecânica',4600,19);
INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) VALUES (20,'Eng Elétrica',4500,20);

select * from Curso;

INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (1,'Algoritmos',60,1);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (2,'Programação OO',80,1);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (3,'Gestão Empresarial',60,3);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (4,'Marketing Digital',40,4);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (5,'Direito Constitucional',80,5);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (6,'Cálculo Estrutural',60,6);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (7,'Anatomia Humana',120,7);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (8,'Cuidados Intensivos',80,8);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (9,'Odontologia Preventiva',60,9);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (10,'Farmacologia',80,10);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (11,'Auditoria',60,11);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (12,'Macroeconomia',60,12);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (13,'Psicologia Clínica',80,13);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (14,'Didática',60,14);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (15,'Projeto Arquitetônico',80,15);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (16,'Design Digital',60,16);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (17,'Redação Jornalística',60,17);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (18,'Planejamento Publicitário',60,18);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (19,'Termodinâmica',80,19);
INSERT INTO Disciplina (codDisciplina, nomeDisciplina, cargaHoraria, codCurso) VALUES (20,'Circuitos Elétricos',80,20);

select * from Disciplina;

INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (1,'1º','2025',1,1,1,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (2,'2º','2025',2,2,3,'2025-12-20');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (3,'1º','2025',3,3,5,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (4,'1º','2025',4,4,6,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (5,'2º','2025',5,5,11,'2025-12-20');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (6,'1º','2025',6,6,7,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (7,'3º','2025',7,7,9,'2026-01-30');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (8,'2º','2025',8,8,10,'2025-12-20');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (9,'1º','2025',9,9,12,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (10,'2º','2025',10,10,13,'2025-12-20');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (11,'1º','2025',11,11,14,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (12,'2º','2025',12,12,18,'2025-12-20');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (13,'1º','2025',13,13,19,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (14,'1º','2025',14,14,20,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (15,'2º','2025',15,15,4,'2025-12-20');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (16,'1º','2025',16,16,14,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (17,'2º','2025',17,17,17,'2025-12-20');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (18,'1º','2025',18,18,2,'2025-07-15');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (19,'2º','2025',19,19,16,'2025-12-20');
INSERT INTO Turma (codTurma, semestre, ano, codProfessorTU, codDisciplinaTU, codSalaTU, dataTermino) VALUES (20,'1º','2025',20,20,17,'2025-07-15');

select * from Turma;

INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (1,1,18,'2025-03-24');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (2,7,18,'2025-01-16');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (3,14,8,'2025-01-05');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (4,15,19,'2025-02-06');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (5,9,1,'2025-02-02');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (6,6,14,'2025-01-30');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (7,11,9,'2025-01-19');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (8,5,7,'2025-01-15');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (9,11,4,'2025-03-29');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (10,3,13,'2025-03-12');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (11,4,12,'2025-01-13');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (12,12,20,'2025-03-18');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (13,9,2,'2025-02-25');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (14,15,18,'2025-01-06');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (15,4,13,'2025-01-05');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (16,3,18,'2025-01-13');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (17,10,20,'2025-01-29');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (18,12,19,'2025-01-31');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (19,7,3,'2025-03-07');
INSERT INTO Matricula (codMatricula, codAlunoMA, codTurmaMA, dataMatricula) VALUES (20,2,8,'2025-03-20');


select * from Matricula;

INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (1,14,8.5,92.5);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (2,3,7.8,88.0);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (3,9,9.2,95.0);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (4,17,6.9,82.3);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (5,6,8.9,94.1);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (6,11,7.5,85.6);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (7,2,9.8,98.2);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (8,19,8.2,90.4);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (9,15,7.1,83.7);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (10,8,8.7,91.2);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (11,20,9.0,96.5);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (12,4,6.8,79.8);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (13,12,8.4,89.3);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (14,1,7.9,87.1);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (15,16,9.1,93.8);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (16,10,8.0,86.2);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (17,7,7.6,84.9);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (18,5,9.3,97.0);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (19,13,8.6,92.7);
INSERT INTO HistoricoNota (codHistorico, codMatriculaHI, notaFinal, frequencia) VALUES (20,18,7.4,81.5);


select * from HistoricoNota;

SELECT nomeProfessor, email, dataContratacao FROM Professor ORDER BY dataContratacao ASC;
 SELECT nomeAluno FROM Aluno WHERE dataNascimento > '2005-01-01';
 SELECT nomeCurso, cargaHoraria FROM Curso ORDER BY cargaHoraria DESC;
 SELECT * FROM Sala WHERE codCampusSA != 4;
 SELECT nomeProfessor FROM Professor WHERE email IS NULL;
SELECT codMatriculaHI AS codMatricula FROM HistoricoNota WHERE notaFinal > 6.90;
 SELECT * FROM Curso WHERE cargaHoraria BETWEEN 3200 AND 4000;
 SELECT nomeFuncionario, email FROM Funcionario WHERE codCargoFU IN (1, 3, 5);
 SELECT nomeProfessor FROM Professor WHERE nomeProfessor LIKE 'A%';
 SELECT nomeAluno FROM Aluno WHERE dataNascimento NOT BETWEEN '2000-01-01' AND '2004-12-31';
SELECT nomeDisciplina FROM Disciplina WHERE nomeDisciplina LIKE '%OO%';
 SELECT * FROM Funcionario WHERE salario > 3000.00;
SELECT nomeProfessor FROM Professor WHERE nomeProfessor LIKE '%a';
SELECT nomeAluno, dataNascimento
FROM Aluno WHERE dataNascimento BETWEEN '2004-01-01' AND '2005-12-31';
SELECT * FROM Departamento WHERE nomeDepartamento LIKE 'Engenharia%' AND codCampus IN (4,12,14,17);
SELECT descricaoCargo FROM Cargo ORDER BY descricaoCargo DESC;
SELECT * FROM Turma WHERE codSalaTU IN (10, 20);
SELECT * FROM Campus WHERE codCampus IN (2, 5);
SELECT nomeAluno FROM Aluno WHERE nomeAluno LIKE '_____ %';
SELECT notaFinal FROM HistoricoNota WHERE notaFinal BETWEEN 5.0 AND 7.0 ORDER BY notaFinal ASC;

SELECT a.nomeAluno, c.nomeCampus FROM Aluno a INNER JOIN Campus c ON a.codCampusA = c.codCampus;
 SELECT p.nomeProfessor, d.nomeDepartamento FROM Professor p INNER JOIN Departamento d ON p.codDepartamento = d.codDepartamento;
 SELECT c.nomeCurso, dis.nomeDisciplina FROM Curso c INNER JOIN Disciplina dis ON c.codCurso = dis.codCurso;
SELECT dis.nomeDisciplina, p.nomeProfessor, s.nomeSala FROM Turma t 
   INNER JOIN Disciplina dis ON t.codDisciplinaTU = dis.codDisciplina 
   INNER JOIN Professor p ON t.codProfessorTU = p.codProfessor 
   INNER JOIN Sala s ON t.codSalaTU = s.codSala;
 SELECT a.nomeAluno, dis.nomeDisciplina, hn.notaFinal FROM HistoricoNota hn 
   INNER JOIN Matricula m ON hn.codMatriculaHI = m.codMatricula 
   INNER JOIN Aluno a ON m.codAlunoMA = a.codAluno 
   INNER JOIN Turma t ON m.codTurmaMA = t.codTurma 
   INNER JOIN Disciplina dis ON t.codDisciplinaTU = dis.codDisciplina;
 SELECT f.nomeFuncionario, ca.descricaoCargo, c.endereco FROM Funcionario f 
   INNER JOIN Cargo ca ON f.codCargoFU = ca.codCargo 
   INNER JOIN Campus c ON f.codCampusFu = c.codCampus;
 SELECT c.nomeCurso, dis.nomeDisciplina FROM Curso c LEFT JOIN Disciplina dis ON c.codCurso = dis.codCurso;
 SELECT p.nomeProfessor, t.codTurma FROM Professor p LEFT JOIN Turma t ON p.codProfessor = t.codProfessorTU;
SELECT d.nomeDepartamento, p.nomeProfessor FROM Departamento d RIGHT JOIN Professor p ON d.codDepartamento = p.codDepartamento;
 SELECT a.nomeAluno, t.codTurma FROM Aluno a LEFT JOIN Matricula m ON a.codAluno = m.codAlunoMA LEFT JOIN Turma t ON m.codTurmaMA = t.codTurma;
 SELECT c.nomeCampus, p.nomeProfessor, s.nomeSala FROM Turma t 
   INNER JOIN Sala s ON t.codSalaTU = s.codSala 
   INNER JOIN Professor p ON t.codProfessorTU = p.codProfessor 
   INNER JOIN Campus c ON s.codCampusSA = c.codCampus;
 SELECT f.nomeFuncionario, c.nomeCampus FROM Funcionario f LEFT JOIN Campus c ON f.codCampusFu = c.codCampus;
 SELECT dis.nomeDisciplina, d.nomeDepartamento FROM Disciplina dis 
   INNER JOIN Curso cur ON dis.codCurso = cur.codCurso 
   INNER JOIN Departamento d ON cur.codDepartamentoCU = d.codDepartamento;
 SELECT cur.nomeCurso, p.nomeProfessor FROM Curso cur 
   INNER JOIN Disciplina dis ON cur.codCurso = dis.codCurso 
   INNER JOIN Turma t ON dis.codDisciplina = t.codDisciplinaTU 
   INNER JOIN Professor p ON t.codProfessorTU = p.codProfessor;
 SELECT a.nomeAluno, d.nomeDepartamento FROM Aluno a 
   INNER JOIN Matricula m ON a.codAluno = m.codAlunoMA 
   INNER JOIN Turma t ON m.codTurmaMA = t.codTurma 
   INNER JOIN Disciplina dis ON t.codDisciplinaTU = dis.codDisciplina 
   INNER JOIN Curso cur ON dis.codCurso = cur.codCurso 
   INNER JOIN Departamento d ON cur.codDepartamentoCU = d.codDepartamento;
 SELECT f.nomeFuncionario, ca.descricaoCargo FROM Funcionario f INNER JOIN Cargo ca ON f.codCargoFU = ca.codCargo;
 SELECT s.nomeSala FROM Sala s INNER JOIN Campus c ON s.codCampusSA = c.codCampus 
   INNER JOIN Departamento d ON c.codCampus = d.codCampus WHERE d.codDepartamento = 5;
SELECT a.nomeAluno, dis.nomeDisciplina, hn.notaFinal 
FROM HistoricoNota hn 
INNER JOIN Matricula m ON hn.codMatriculaHI = m.codMatricula 
INNER JOIN Aluno a ON m.codAlunoMA = a.codAluno 
INNER JOIN Turma t ON m.codTurmaMA = t.codTurma 
INNER JOIN Disciplina dis ON t.codDisciplinaTU = dis.codDisciplina 
WHERE hn.notaFinal < 8.0;
 SELECT p.nomeProfessor, c.nomeCampus FROM Professor p 
   INNER JOIN Departamento d ON p.codDepartamento = d.codDepartamento 
   INNER JOIN Campus c ON d.codCampus = c.codCampus;
SELECT f.nomeFuncionario, c.nomeCampus FROM Funcionario f 
   INNER JOIN Cargo ca ON f.codCargoFU = ca.codCargo 
   INNER JOIN Campus c ON f.codCampusFu = c.codCampus 
   WHERE ca.descricaoCargo LIKE '%Coordenador%';

 INSERT INTO Professor (codProfessor, nomeProfessor, email, dataContratacao, codDepartamento) 
    VALUES (21, 'Novo Professor', 'novo@univ.br', '2025-12-16', 4);
 INSERT INTO Curso (codCurso, nomeCurso, cargaHoraria, codDepartamentoCU) 
    VALUES (21, 'Análise de Dados', 3200, 1);
UPDATE Aluno SET matricula = '2025999' WHERE codAluno = 12;
UPDATE Funcionario SET salario = salario * 1.15 WHERE codCargoFU = 1;
 DELETE FROM Funcionario WHERE codFuncionario = 7;
 INSERT INTO Campus (codCampus, nomeCampus, endereco, telefone) 
    VALUES (21, 'GlobalTech Virtual', 'Online', '(11) 9999-9999');
 UPDATE Aluno SET codCampusA = 21 WHERE codAluno = 25;
 UPDATE Campus SET telefone = '0000-0000' WHERE nomeCampus LIKE '%Norte%';
 
SET FOREIGN_KEY_CHECKS = 0;
SELECT COUNT(*) FROM Turma;
SELECT semestre, COUNT(*) FROM Turma GROUP BY semestre;
SET FOREIGN_KEY_CHECKS = 1;
DELETE FROM Disciplina WHERE codCurso IS NULL;

show tables;
describe Campus;
describe Departamento ;
describe Sala;
describe Professor;
describe Aluno;
describe Cargo;
describe Funcionario;
describe Curso;
describe Disciplina;
describe Turma;
describe Matricula;
describe HistoricoNota;
DROP TABLE turma;