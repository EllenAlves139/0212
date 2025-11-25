create database bd1;
use bd1;
create table motorista(
id int not null auto_increment,
nome varchar(45),
fone varchar(45),

constraint pkid primary key (id));
show tables;
describe motorista;

create table cliente(
id int not null auto_increment,
nome varchar(45),
fone varchar(45),
endereco varchar(45),

constraint pkid primary key(id));
show tables;
describe cliente;

create table veiculo(
id int not null auto_increment,
placa varchar(45),
modelo varchar(45),
cor varchar(45),
ano int,
idmotorista int,

constraint pkid primary key(id),
constraint fkidmotorista foreign key (idmotorista) references motorista (id));
show tables;
describe veiculo;

create table viagem(
id int not null auto_increment,
dataviagem date,
horarioviagem time,
valor float,
origem varchar(45),
destino varchar(45),
idcliente int not null,
idmotorista int not null,

constraint pkid primary key (id),
constraint fkidcliente foreign key (idcliente) references cliente(id),
constraint idmotoristaviagem foreign key (idmotorista) references motorista(id));
show tables;
describe viagem;

insert into motorista (id,nome,fone) values (2,'Mia Alves', '3299848-7732');
insert into motorista (id,nome,fone) values (3,'Maria Jose', '3299866-3856');
insert into motorista (id,nome,fone) values (4,'Ellena Siva', '3299657-3465');
insert into motorista (id,nome,fone) values (5,'Carla Martis', '3299435-7097');
insert into motorista (id,nome,fone) values (6,'Karol', '3299432-7732');
insert into motorista (id,nome,fone) values (7,'Lia', '3299458-7732');
insert into motorista (id,nome,fone) values (8,'Endena', '3299848-7672');
insert into motorista (id,nome,fone) values (9,'Mariana', '3299848-7364');
insert into motorista (id,nome,fone) values (10,'Lexa', '3299848-8732');
insert into motorista (id,nome,fone) values (11,'Odely', '3299848-3648');

select * from motorista;

insert into cliente (id,nome,fone,endereco) values (1, 'Jose','328755-3524','Rua Alves,22');
insert into cliente (id,nome,fone,endereco) values (2, 'Jose','328755-3524','Rua do Meio,20');
insert into cliente (id,nome,fone,endereco) values (3, 'Jose','328755-3524','Rua Principal,44');
insert into cliente (id,nome,fone,endereco) values (4, 'Jose','328755-3524','Rua Matrix,9');
insert into cliente (id,nome,fone,endereco) values (5, 'Jose','328755-3524','Rua B,52');
insert into cliente (id,nome,fone,endereco) values (6, 'Jose','328755-3524','Rua Hermes,45');
insert into cliente (id,nome,fone,endereco) values (7, 'Jose','328755-3524','Rua Olavo,150');
insert into cliente (id,nome,fone,endereco) values (8, 'Jose','328755-3524','Rua Pereira,81');
insert into cliente (id,nome,fone,endereco) values (9, 'Jose','328755-3524','Rua Addams,30');
insert into cliente (id,nome,fone,endereco) values (10, 'Jose','328755-3524','Rua Rodrigues,25');

select * from cliente;

insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (1,'DE3-43R', 'MB150', 'Roxo', 1967,6);
insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (2,'G2S-6TR', 'MB150', 'Vermelho', 2000,4);
insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (3,'WG2-54T', 'MB150', 'Verde', 2005,2);
insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (4,'RE3-65G', 'MB150', 'Azul', 1575,7);
insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (5,'GR5-TR4', 'MB150', 'Preto', 1899,3);

select * from veiculo;

insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (1,'2025-11-24','12:30:03',1520.50,'Muriaé','Belo Horizonte',1,5);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (2,'2025-11-24','12:30:03',1520.50,'Muriaé','Rio de Janeiro',3,9);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (3,'2025-11-24','12:30:03',1520.50,'São Paulo','Paris',6,8);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (4,'2025-11-24','12:30:03',1520.50,'Amapá','Estados Unidos',9,1);