create database avaliacao1012;
use avaliacao1012;

create table Paciente (
codPaciente int not null auto_increment,
nomePaciente varchar(45),
dataNascimento date,
convenio varchar(45),
constraint pkcodPaciente primary key (codPaciente));

show tables;
describe Paciente;


create table Medico (
crm int not null auto_increment,
nomeMedico varchar(45),
especialidade varchar(45),
constraint pkcrm primary key (crm));

show tables;
describe Medico;


create table TipoExame (
codExame int not null auto_increment,
nomeExame varchar(45),
valorBase float,
setor varchar(45),
constraint pkcodExame primary key (codExame));

show tables;
describe TipoExame;


create table Consulta (
codConsulta int not null auto_increment,
codPaciente int not null,
crm int not null,
dataConsulta date,
constraint pkcodConsulta primary key (codConsulta),
constraint fkcodPaciente foreign key (codPaciente) references Paciente(codPaciente),
constraint fkcrm foreign key (crm) references Medico (crm));

show tables;
describe Consulta;

 
 create table SolicitacaoExame(
 codSolicitacao int not null auto_increment,
 codConsulta int not null,
 codExame int not null,
dataColeta date,
 statusExame varchar(45),
 constraint pkcodSolicitacao primary key (codSolicitacao),
 constraint fkcodConsulta foreign key (codConsulta) references Consulta (codConsulta),
constraint fkcodExame foreign key (codExame) references TipoExame (codExame));

show tables;
describe SolicitacaoExame;


create table Unidade (
codUnidade int not null auto_increment,
nomeUnidade varchar(45),
endereco varchar(45),
constraint pkcodUnidade primary key (codUnidade));

show tables;
describe Unidade;


create table Convenio (
nomeConvenio varchar(45),
cnpj varchar(45),
descontoPadrao float,
constraint pknomeConvenio primary key (nomeConvenio));

show tables;
describe Convenio;



insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (1, 'Jose','2002-02-05','Amil');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (2, 'Mia','1985-03-15','Unimed');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (3, 'Maria','1992-07-22','SulAmérica');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (4, 'Ana','1978-11-08','Bradesco Saúde');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (5, 'João','2001-05-30','Hapvida');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (6, 'Antônio','1965-09-12','NotreDame');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (7, 'Maria Alice','1989-01-04','Golden Cross');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (8, 'Francisca','2005-12-18','Porto Seguro Saúde');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (9, 'Pedro','1974-04-27','Assim Saúde');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (10, 'Helena','1997-06-14','Cassi');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (11, 'Thais','1982-10-09','Omint');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (12, 'Laura','2008-02-25','Intermédica ');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (13, 'Valentina','1969-08-03','SAMI');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (14, 'Júlia','1994-11-19','Care Plus');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (15, 'Fernanda','1980-07-11','Medial Saúde');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (16, 'Patrícia','2003-03-07','Qualicorp');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (17, 'Miguel','1976-12-01','Dix Amico');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (18, 'Lucas','1990-05-16','São Lucas Copa');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (19, 'Gabriel','2000-09-28','Prece');
insert into Paciente (codPaciente,nomePaciente,dataNascimento,convenio) values (20, 'Sofia','1987-01-21','Blue');

select * from Paciente;

insert into Medico (crm,nomeMedico,especialidade) values (123456,'Dr. Carlos Silva','Cardiologia');
insert into Medico (crm,nomeMedico,especialidade) values (987654,'Dra. Laura Santos','Clínica Médica'),
(045612,'Dr. Francisco Santos',' Pediatria'),
(334455,'Dra. Valentina Oliveira','Ginecologia'),
(678901,'Dr. Luiz Oliveira','Anestesiologia'),
(112233,'Dra. Júlia Silva','Radiologia'),
(556677,'Dr. Paulo Souza','Dermatologia'),
(009988,'Dra. Fernanda Souza','Ortopedia'),
(223344,'Dr. Gabriel Lima','Neurologia'),
(667788,'Dra. Patrícia Lima','Psiquiatria'),
(101112,'Dr. Lucas Ferreira','Anestesiologia'),
(343536,'Dra. Sofia Ferreira','Oftalmologia'),
(474849,'Dr. Miguel Costa','Otorrinolaringologia'),
(505152,'Dra. Isabella Costa','Urologia'),
(606162,'Dr. Arthur Rodrigues','Endocrinologia'),
(707172,'Dra. Lorena Rodrigues','Gastroenterologia'),
(808182,'Dr. Heitor Almeida','Reumatologia '),
(909192,'Dra. Alice Almeida','Pneumologia'),
(131415,'Dr. Theo Pereira','Infectologia '),
(161718,'Dra. Clara Pereira','Cirurgia Geral ');

select * from Medico;


insert into TipoExame (codExame,nomeExame,valorBase,setor) values (1,'Hemograma Completo',35.00,'Hematologia'),
(2,'Glicemia de Jejum',35.00,'Hematologia'),
(3,'Glicemia de Jejum',200.00,'Bioquímica'),
(4,'Lipidograma',650.00,'Bioquímica'),
(5,'TSH + T4 Livre',35.00,'Hematologia'),
(6,'Creatinina',80.00,'Hematologia'),
(7,' Urina Tipo I',25.00,'Hematologia'),
(8,'EAS (Elementos Anormais)',30.00,'Hematologia'),
(9,'Parasitológico de Fezes',40.00,'Hematologia'),
(10,'TGO/TGP',45.00,'Hematologia'),
(11,'PSA Total',50.00,'Hematologia'),
(12,'Eletrólitos (Na/K/Cl)',70.00,'Hematologia'),
(13,'Ácido Úrico',55.00,'Hematologia'),
(14,'Hemoglobina Glicada',28.00,'Hematologia'),
(15,'Colesterol Total',9.00,'Hematologia'),
(16,'VDRL (Sífilis)',25.00,'Hematologia'),
(17,'HIV 1+2',60.00,'Hematologia'),
(18,'Eletrocardiograma',120.00,'Hematologia'),
(19,'Raio-X Tórax',250.00,'Hematologia'),
(20,'Papanicolau',80.00,'Hematologia');

select * from TipoExame;

insert into Consulta (codConsulta,codPaciente,crm,dataConsulta) values (1,2,987654,'2025-01-10'),
(2,1,123456,'2025-01-27'),
(3,4,334455 ,'2025-02-05'),
(4,3,045612,'2025-02-21'),
(5,6,112233,'2025-03-03'),
(6,5,678901,'2025-03-18'),
(7,8,009988,'2025-04-09'),
(8,7,556677,'2025-04-25'),
(9,10,667788,'2025-05-07'),
(10,9,223344,'2025-05-23'),
(11,12,343536,'2025-06-11'),
(12,11,101112,'2025-06-28'),
(13,14,505152,'2025-06-28'),
(14,13,474849 ,'2025-07-04'),
(15,16,707172,'2025-07-19'),
(16,15,606162,'2025-08-06'),
(17,18,808182,'2025-08-22'),
(18,17, 909192,'2024-09-13'),
(19,20,161718,'2024-10-02'),
(20,19,131415 ,'2024-11-18');

select * from Consulta;

insert into SolicitacaoExame (codSolicitacao ,codConsulta,codExame,dataColeta,statusExame) values (201,2,1,'2025-04-09', 'Liberado'),
(002,1,15,'2025-01-10','Coletado'),
(2003,4,11 ,'2025-01-12','Em análise'),
(2004,3,4,'2025-01-15','Liberado'),
(2005,6,19,'2025-01-20',' Coletado'),
(2006,5,2,'2025-01-25', 'Cancelado'),
(007,8,5,'2025-02-01', 'Em análise'),
(08,7,3,'2025-02-05', 'Liberado'),
(2009,10,6,'2025-02-09', 'Coletado'),
(0010,9,8,'2025-02-14', 'Em análise'),
(0011,12,7,'2025-02-18', 'Liberado'),
(0012,11,9,'2025-03-02', 'Coletado'),
(2013,14,12,'2025-03-06', 'Em análise'),
(2014,13, 10,'2025-03-11', 'Liberado'),
(215,16,14,'2025-03-15', 'Coletado'),
(2016,15,13,'2025-03-19', 'Cancelado'),
(017,18,20,'2025-03-22', 'Em análise'),
(2018,17, 16,'2025-03-27', 'Liberado'),
(219,20,17,'2025-04-01', 'Coletado'),
(20,19,18 ,'2025-04-05', 'Em análise');

select * from SolicitacaoExame;

insert into Unidade (codUnidade ,nomeUnidade ,crm,dataConsulta) values (1,987654,'Clínica Central Saúde','Rua das Flores 120','Centro'),
(2,123456,'Hospital São Lucas', 'Av. Brasil 950',' Bairro Industrial'),
(3,045612, 'Laboratório Vida', 'Rua Pernambuco 45', 'Centro'),
(4,334455, 'UBS Jardim Esperança', 'Rua das Mangueiras 210', 'Jardim Esperança'),
(5,678901,'Policlínica Modelo', 'Av. Paulista 1500', 'Bela Vista'),
(6,112233,'Clínica Santa Maria', 'Rua Rio Branco 380', 'Centro'),
(7,556677, 'Laboratório DiagnosLab', 'Av. Atlântica 721', 'Beira-Mar'),
(8,009988, 'Hospital Nossa Senhora da Paz',' Rua Pará 999', 'Vila Nova'),
(9,223344,'Centro Médico Primavera', 'Rua Primavera 33,' 'Bairro Verde'),
(10,667788,'Clínica Família Bem-Estar, Rua Dom Pedro II 410', 'Centro'),
(11,101112,'UPA 24h Vila Rica', 'Av. das Nações 2000', 'Vila Rica'),
(12,343536,'Laboratório Exato, Rua Goiás 77', 'Centro'),
(13,474849,'Clínica São Rafael', 'Rua das Acácias 142', 'Jardim Sul'),
(14,505152,'Hospital Municipal Vida Nova',' Av. Independência 3000', 'Vida Nova'),
(15,606162, 'Centro de Imagem Alfa', 'Rua Paraná 268', 'Centro'),
(16,707172,'UBS Parque das Águas', 'Rua das Águas 560', 'Parque das Águas'),
(17,808182,'Clínica OrtoMais', 'Av. Sete de Setembro 845', 'Centro'),
(18,909192,'Laboratório BioAnálises', 'Rua Bahia 120', 'Bairro São José'),
(19,131415,'Centro Médico Horizonte', 'Av. Horizonte 400', 'Morada do Sol'),
(20,161718,'Clínica Bem Viver', 'Rua XV de Novembro 52', 'Centro');

select * from Unidade;

insert into Convenio (codConsulta,codPaciente,crm,dataConsulta) values (1,2,987654,'2025-01-10'),
(2,1,123456,'2025-01-27'),
(3,4,334455 ,'2025-02-05'),
(4,3,045612,'2025-02-21'),
(5,6,112233,'2025-03-03'),
(6,5,678901,'2025-03-18'),
(7,8,009988,'2025-04-09'),
(8,7,556677,'2025-04-25'),
(9,10,667788,'2025-05-07'),
(10,9,223344,'2025-05-23'),
(11,12,343536,'2025-06-11'),
(12,11,101112,'2025-06-28'),
(13,14,505152,'2025-06-28'),
(14,13,474849 ,'2025-07-04'),
(15,16,707172,'2025-07-19'),
(16,15,606162,'2025-08-06'),
(17,18,808182,'2025-08-22'),
(18,17, 909192,'2024-09-13'),
(19,20,161718,'2024-10-02'),
(20,19,131415 ,'2024-11-18');

select * from Convenio;