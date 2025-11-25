create database BD3;
use BD3;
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

insert into motorista (id,nome,fone) values (1,'Mia Alves', '3299848-7732');
insert into motorista (id,nome,fone) values (2,'Maria Jose', '3299866-3856');
insert into motorista (id,nome,fone) values (3,'Ellena Siva', '3299657-3465');
insert into motorista (id,nome,fone) values (4,'Carla Martis', '3299435-7097');
insert into motorista (id,nome,fone) values (5,'Karol', '3299432-7732');
insert into motorista (id,nome,fone) values (6,'Lia', '3299458-7732');
insert into motorista (id,nome,fone) values (7,'Endena', '3299848-7672');
insert into motorista (id,nome,fone) values (8,'Mariana', '3299848-7364');
insert into motorista (id,nome,fone) values (9,'Lexa', '3299848-8732');
insert into motorista (id,nome,fone) values (10,'Odely', '3299848-3648');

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
insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (6,'KGF-73R', 'MB150', 'Lilás', 2024,9);
insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (7,'LTR-9TR', 'MB150', 'Azul', 2000,5);
insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (8,'UVR-M78', 'MB150', 'Branco', 2005,8);
insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (9,'GRE-65G', 'MB150', 'Azul', 1575,10);
insert into veiculo (id,placa,modelo,cor,ano,idmotorista) values (10,'GR5-TR4', 'MB150', 'Preto', 1899,1);
select * from veiculo;

insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (1,'2025-11-24','12:30:03',1520.50,'Muriaé','Belo Horizonte',1,6);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (2,'2025-01-24','12:30:03',1520.50,'Muriaé','Rio de Janeiro',3,3);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (3,'2025-12-24','16:40:09',1520.50,'São Paulo','Paris',4,8);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (4,'2025-01-24','12:30:40',1520.50,'Rio de Janeiro','Amazonas',2,5);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (5,'2025-10-24','14:30:03',1520.50,'Amapá','Estados Unidos',6,2);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (6,'2025-07-24','20:30:03',1520.50,'Sergipe ',' Santa Catarina',7,7);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (7,'2025-03-24','17:30:03',1520.50,' Pernambuco','Paraíba',5,4);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (8,'2025-08-24','18:30:03',1520.50,'Piauí','Roraima',8,1);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (9,'2025-07-24','21:30:03',1520.50,'Santa Catarina','Tocantins',9,9);
insert into viagem (id,dataviagem,horarioviagem,valor,origem,destino,idcliente,idmotorista) values (10,'2025-04-24','23:30:03',1520.50,'Maranhão','Bahia',9,10);

select * from viagem;