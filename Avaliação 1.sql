create database hotelparaiso;
use hotelparaiso;

create table cliente (
codigo int not null auto_increment,
nome varchar(45),
CPF  varchar(45),
telefone varchar(45),
endereco varchar(45),
constraint pkcodigo primary key (codigo));
show tables;
describe cliente;

create table Quartos (
codigo int not null auto_increment,
tipo  varchar(45),
preco float,
constraint pkcodigo primary key (codigo));
show tables;
describe Quartos;
drop table quartos;

alter table quartos add column statusatual bit(1);




create table Servicos (
codigo int not null auto_increment,
nome varchar(45),
preco float,
constraint pkcodigo primary key (codigo));
show tables;
describe Servicos;

create table Reservas (
codigo int not null auto_increment,
codigocliente int not null,
codigoquartos int not null,
datacheckin date,
datacheckout date,
valortotal float,
constraint pkcodigo primary key (codigo),
constraint fkcodigocliente foreign key (codigocliente) references cliente(Codigo),
constraint fkcodigoquartos foreign key (codigoquartos) references quartos(codigo));
show tables;
describe Reservas;

 create table Consumo (
 codigo int not null auto_increment,
 codigoReservas int not null,
 codigoServicos int not null,
 quantidade int,
 constraint pkcodigo primary key (codigo),
constraint fkcodigoreservas foreign key (codigoreservas) references reservas(Codigo),
constraint fkcodigoservicos foreign key (codigoservicos) references servicos(codigo));
 show tables;
describe Consumo;
 

insert into cliente (codigo,nome,CPf,telefone,endereco) values (1, 'Jose','125-458-653-00','3298647-5432','Rua Alves,22');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (2, 'Mia','547-698-698-88','328755-3524','Rua do Meio,20');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (3, 'Maria','125-358-369-77','328755-3524','Rua Principal,44');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (4, 'Ana','147-857-987-55','328755-3524','Rua Matrix,9');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (5, 'João','854-678-856-56','328755-3524','Rua B,52');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (6, 'Antônio','254-587-124-21','328755-3524','Rua Hermes,45');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (7, 'Maria Alice','254-584-655-44','328755-3524','Rua Olavo,150');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (8, 'Francisca','365-587-120-40','328755-3524','Rua Pereira,81');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (9, 'Pedro','548-021-302-84','328755-3524','Rua Addams,30');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (10, 'Helena','478-486-982-66','328755-3524','Rua Rodrigues,25');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (11, 'Moranguinho','854-201-548-68','3298763-3784','Rua Vermelha,28');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (12, 'Lorena','842-216-739-84','321975-2713','Rua do medo,42');
insert into cliente (codigo,nome,CPf,telefone,endereco) values (13, 'Rosa','754-698-243-43','329156-4239','Rua baixa,33');


select * from cliente;


insert into Quartos (codigo,tipo,preco,statusAtual) values (1, 'Luxo',38000,0);
insert into Quartos (codigo,tipo,preco,statusAtual) values (2, 'Standard',698,0);
insert into Quartos (codigo,tipo,preco,statusAtual) values (3, 'Standard',987,1);
insert into Quartos (codigo,tipo,preco,statusAtual) values (4, 'Luxo',32200,1);
insert into Quartos (codigo,tipo,preco,statusAtual) values (5, 'Luxo',31255,0);
insert into Quartos (codigo,tipo,preco,statusAtual) values (6, 'Standard',815,1);
insert into Quartos (codigo,tipo,preco,statusAtual) values (7, 'Luxo',40000,0);
insert into Quartos (codigo,tipo,preco,statusAtual) values (8, 'Standard',750,0);
insert into Quartos (codigo,tipo,preco,statusAtual) values (9, 'Luxo','20000',0);
insert into Quartos (codigo,tipo,preco,statusAtual) values (10, 'Standard',700,1);
insert into Quartos (codigo,tipo,preco,statusAtual) values (11, 'Luxo',12000,1);
insert into Quartos (codigo,tipo,preco,statusAtual) values (12, 'Standard',500,1);
insert into Quartos (codigo,tipo,preco,statusAtual) values (13, 'Standard',405,0);
insert into Quartos (codigo,tipo,preco,statusAtual) values (14, 'Luxo',39000,1);

select * from Quartos;


insert into Servicos (codigo,nome,preco) values (1, 'Serviço de Arrumação Diária',26500);
insert into Servicos (codigo,nome,preco) values (2, 'Concierge e mordomo',984700);
insert into Servicos (codigo,nome,preco) values (3, 'Café da Manhã Incluso',58700);
insert into Servicos (codigo,nome,preco) values (4, 'Serviço de Camareira Premium',475800);
insert into Servicos (codigo,nome,preco) values (5, 'Chuveiro Pressurizado',47800);
insert into Servicos (codigo,nome,preco) values (6, 'Room Service Gourmet 24h',587741);
insert into Servicos (codigo,nome,preco) values (7, 'Kit de Amenities Essenciais',14741);
insert into Servicos (codigo,nome,preco) values (8, 'Menu de Travesseiros Personalizado',48750);
insert into Servicos (codigo,nome,preco) values (9, 'Kit Aromaterapia Lux',159484);
insert into Servicos (codigo,nome,preco) values (10, 'Serviço de Quarto Horário Limitado',87400);
insert into Servicos (codigo,nome,preco) values (11, 'Serviço de Flores Fresh',48700);
insert into Servicos (codigo,nome,preco) values (12, 'Mini Bar Selection Premium',328500);

select * from Servicos;

insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (1,3,11,'2025-02-01','2025-02-10',65500);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (2,1,2,'2025-02-01','2025-02-10',8823);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (3,9,13,'2025-02-01','2025-02-10',15410);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (4,2,9,'2025-02-01','2025-02-10',6668);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (5,8,10,'2025-02-01','2025-02-10',65875);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (6,11,1,'2025-02-01','2025-02-10',98751);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (7,4,3,'2025-02-01','2025-02-10',68712);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (8,4,3,'2016-02-01','2016-02-10',68712);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (9,13,4,'2024-02-01','2024-02-10',258742);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (10,5,6,'2015-10-01','2015-10-10',52814);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (11,7,12,'2025-08-01','2025-09-10',68710);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (12,12,5,'2025-05-01','2025-06-10',35745);
insert into Reservas (codigo,codigocliente,codigoquartos,datacheckin,datacheckout,valortotal) values (13,6,7,'2026-02-01','2026-02-10',76257);

select * from Reservas;

insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (1,10,5,10);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (2,11,9,58);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (3,6,10,84);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (4,2,8,45);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (5,9,12,87);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (6,5,7,65);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (7,1,3,85);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (8,12,4,98);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (9,4,6,64);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (10,7,1,21);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (11,3,11,54);
insert into Consumo (codigo,codigoReservas,codigoServicos,quantidade) values (12,8,2,32);

select * from Consumo;
