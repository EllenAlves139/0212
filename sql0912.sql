create database BD0912;
use BD0912;

create table Funcionario (
codFuncionario int not null auto_increment,
nomeFuncionario varchar(45),
cargo varchar(45),
salarioHora decimal,
constraint pkcodFuncionario primary key (codFuncionario));

show tables;
describe Funcionario;
select * from Funcionario;

create table Projeto (
codProjeto int not null auto_increment,
nomeProjeto varchar(45),
dataInicio date,
statusP varchar(45),
constraint pkcodProjeto primary key (codProjeto));

show tables;
describe Projeto;
select * from Projeto;

create table Tecnologia (
nomeTecnologia varchar (45), 
descricao varchar (45),
constraint pknomeTecnologia primary key (nomeTecnologia));

show tables;
describe Tecnologia;

create table ProjetoeTecnologia (
idProjeto int,
idTecnologia int,
primary key(idProjeto,idTecnologia),
foreign key(idProjeto) references Projeto(idProjeto),
foreign key(idTecnologia) references Tecnologia(idTecnologia));

show tables;
describe ProjetoeTecnologia;

insert into Funcionario (codFuncionario,nomeFuncionario,Cargo,salarioHora) values (1,'Lia','Arquiteta', 6500);
insert into Funcionario (codFuncionario,nomeFuncionario,Cargo,salarioHora) values (2,'Ellen','Escritora',3200);
insert into Funcionario (codFuncionario,nomeFuncionario,Cargo,salarioHora) values (3,'Jasmim','Estilista', 4500);
insert into Funcionario (codFuncionario,nomeFuncionario,Cargo,salarioHora) values (4,'Matheo', 'Seguranca', 2700);
insert into Funcionario (codFuncionario,nomeFuncionario,Cargo,salarioHora) values (5,'Simon', 'desenvolvedor', 7500);

insert into Projeto (codprojeto,nomeProjeto, dataInicio,statusP) values (1,'Sistema Web', '2017-03-27', 'ativo');
insert into Projeto (codprojeto,nomeProjeto, dataInicio,statusP) values (2,'Implementação de Nova Rede Corporativa', '2015-06-20', 'em andamento');
insert into Projeto (codprojeto,nomeProjeto, dataInicio,statusP) values (3,'Sistema Integrado de Gestão', '2020-07-03', 'desativado');

insert into Tecnologia (nomeTecnologia,descricao) values ('Segurança da Informação','Configura segurança backups e recuperação');
insert into Tecnologia (nomeTecnologia,descricao) values ('Tecnologias Emergentes','Testa apps para bugs e vulnerabilidades');
insert into Tecnologia (nomeTecnologia,descricao) values ('Suporte Técnico','Atualiza patches e escala issues complexos');
insert into Tecnologia (nomeTecnologia,descricao) values ('Administração de Redes','Firewalls, criptografia, detecção');
insert into Tecnologia (nomeTecnologia,descricao) values ('Qualidade de Software','Atualiza patches e escala issues complexos');

insert into ProjetoeTecnologia (codProjeto,nomeTecnologia,nivelNecessario) values (2,'Tecnologias Emergentes','10');
insert into ProjetoeTecnologia (codProjeto,nomeTecnologia,nivelNecessario) values (1,'Segurança da Informação','9');
insert into ProjetoeTecnologia (codProjeto,nomeTecnologia,nivelNecessario) values (3,'Administração de Redes','7');
insert into ProjetoeTecnologia (codProjeto,nomeTecnologia,nivelNecessario) values (4,'Suporte Técnico','10');
insert into ProjetoeTecnologia (codProjeto,nomeTecnologia,nivelNecessario) values (5,'Qualidade de Software','8');
insert into ProjetoeTecnologia (codProjeto,nomeTecnologia,nivelNecessario) values (6,'Tecnologias Emergentes','10');
insert into ProjetoeTecnologia (codProjeto,nomeTecnologia,nivelNecessario) values (7,'Qualidade de Software','5');
insert into ProjetoeTecnologia (codProjeto,nomeTecnologia,nivelNecessario) values (8,'Segurança da Informação','10');

alter table Funcionario modify column Cargo varchar (50);
describe ProjetoeTecnologia;
update Funcionario set salarioHora = 65.00 where codFuncionario=5;
delete from Projeto where codprojeto =3;
