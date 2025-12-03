create database Bd0212;
use Bd0212;

create table Funcionario (
codFun int not null auto_increment,
nomeFun varchar(45),
cargoFun varchar(45),
salarioFun float,
dataAdmissao date,
cpfFun varchar(45),
constraint pkFun primary key (codFun));


alter table Funcionario rename column salarioFun to salario;
alter table Funcionario add column telefone varchar(45);
alter table Funcionario drop column cpfFun;

show tables;
describe Funcionario;
select * from Funcionario;

insert into  Funcionario (codFun,nomeFun,cargoFun,salario,dataAdmissao,telefone) values (1,'Jadean','Assistente Administrativo',3200, '2022-03-15', '(11) 91234-5678');
insert into  Funcionario (codFun,nomeFun,cargoFun,salario,dataAdmissao,telefone) values (2,'Joancélio','Analista de Marketing', 3800, '2021-07-01', '(21) 99876-5432');
insert into  Funcionario (codFun,nomeFun,cargoFun,salario,dataAdmissao,telefone) values (3,'Fabricio','Técnico de Informática', 3500, '2023-11-20', '(31) 98765-4321');
insert into  Funcionario (codFun,nomeFun,cargoFun,salario,dataAdmissao,telefone) values (4,'Fabiana','Coordenador de Vendas', 4000, '2020-01-10', '(41) 97654-3210');
insert into  Funcionario (codFun,nomeFun,cargoFun,salario,dataAdmissao,telefone) values (5,'Marcilene','Supervisor de Produção', 4200, '2019-06-05', '(51) 96543-2109');

update Funcionario set salario =3400 where codFun=1;
update Funcionario set nomeFun ='Jadean' where codFun=1;
update Funcionario set nomeFun ='Joancélio' where codFun=2;
update Funcionario set nomeFun ='Fabricio' where codFun=3;
update Funcionario set nomeFun ='Fabiana' where codFun=4;
update Funcionario set nomeFun ='Marcilene' where codFun=5;
update Funcionario set cargoFun ='Gerente' where codFun=5;
update Funcionario set cargoFun ='Analista' where codFun=2;


update Funcionario set cargoFun ='Vendedor' where codFun=5;
update Funcionario set cargoFun ='Consultor de Vendas' where codFun=5;

delete from Funcionario where codFun=5;

select * from Funcionario;
select * from Funcionario where Salario between 2000 and 3500;
select * from Funcionario where dataAdmissao<'2023-01-01';
select * from Funcionario where cargoFun in('Gerente', 'Analista');
select * from Funcionario where nomeFun like '%lio'; 
select * from Funcionario where (cargoFun= 'vendedor' or cargoFun = 'Técnico') and Salario > 4000;


