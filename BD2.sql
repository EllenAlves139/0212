create database BD2;
use BD2;

create table cliente (
Codigo int not null auto_increment,
Nome varchar(45),
Endereco varchar(45),
Bairro varchar(45),
Cidade varchar(45),
UF varchar(2),
Telefone varchar(45),

constraint pkcodigo primary key (codigo));
show tables;
describe cliente;

create table titulo (
Codigo int not null auto_increment,
Nome varchar(45),
Tipo varchar(45),
Locado bit(1),

constraint pkcodigo primary key (codigo));
show tables;
describe titulo;

create table  locacoes (
Codigo int not null auto_increment,
DataSaida datetime,
DataRetorno datetime,
codigocliente int not null,
codigotitulo int not null,

constraint pkcodigo primary key (codigo),
constraint fkcodigocliente foreign key (codigocliente) references cliente(Codigo),
constraint fkcodigoTitulo foreign key (codigotitulo) references titulo(codigo));

ALTER TABLE locacoes DROP FOREIGN KEY codigoTitulo;
ALTER TABLE locacoes
ADD CONSTRAINT fkcodigoTitulo constraint_type (column_name(s));
drop table locacoes;

show tables;
describe locacoes;

insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (1, 'Jose','Rua Alves,22','Santana','Muriaé','MG','3298647-5432');
insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (2, 'Mia','Rua do Meio,20','Bom Pastor','Muriaé','MG','328755-3524');
insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (3, 'Maria','Rua Principal,44','Padre Tiago','Muriaé','MG','328755-3524');
insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (4, 'Ana','Rua Matrix,9','Inconfidência','Muriaé','Mg','328755-3524');
insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (5, 'João','Rua B,52','Chalé','Muriaé','MG','328755-3524');
insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (6, 'Antônio','Rua Hermes,45','Edgard Miranda','Muriaé','MG','328755-3524');
insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (7, 'Maria Alice','Rua Olavo,150','Porto Belo','Muriaé','MG','328755-3524');
insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (8, 'Francisca','Rua Pereira,81','Vila Conceição','Muriaé','MG','328755-3524');
insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (9, 'Pedro','Rua Addams,30','São Pedro','Muriaé','MG','328755-3524');
insert into cliente (codigo,nome,nndereco,bairro,cidade,uf,telefone) values (10, 'Helena','Rua Rodrigues,25','Recanto Verde','Muriaé','MG','328755-3524');

select * from cliente;
select * from titulo;


insert into titulo (codigo,nome,tipo,locado) values (1,'A Odisseia','Poesia',0);
insert into titulo (codigo,nome,tipo,locado) values (2,'Dom Quixote','Romance',1);
insert into titulo (codigo,nome,tipo,locado) values (3,'Hamlet','Drama',0);
insert into titulo (codigo,nome,tipo,locado) values (4,'O Corvo','Poesia/Lírico',1);
insert into titulo (codigo,nome,tipo,locado) values (5,'A revolução dos bichos','Ficção/Alegoria',1);
insert into titulo (codigo,nome,tipo,locado) values (6,'É Assim Que Acaba','Romance/Drama',0);
insert into titulo (codigo,nome,tipo,locado) values (7,'A Hipótese do Amor','Ficção/romance',1);
insert into titulo (codigo,nome,tipo,locado) values (8,'Um Conto de Duas Cidades','Romance',1);
insert into titulo (codigo,nome,tipo,locado) values (9,'As mil partes do meu coração','ficção juvenil/romance',0);
insert into titulo (codigo,nome,tipo,locado) values (10,'Cem Anos de Solidão','Romance',1);

select * from titulo;

insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (1,'2021-01-15','2021-02-20',5,4);
insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (2,'2022-05-20','2022-07-16','8','1');
insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (3,'2020-07-24','2020-08-20','6','9');
insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (4,'2005-07-29','2005-09-12','4','2');
insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (5,'2000-06-25','2001-01-10','1','3');
insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (6,'2007-03-15','2007-09-29','3','5');
insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (7,'2023-11-11','2024-02-31','2','7');
insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (8,'2024-09-28','2025-06-25','9','10');
insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (9,'2019-04-03','2020-04-05','7','6');
insert into locacoes (Codigo,DataSaida,DataRetorno,codigocliente,codigotitulo) values (10,'2006-01-26','2006-12-29','10','8');

select * from locacoes;
use bd2;
show tables;
describe locacoes;


