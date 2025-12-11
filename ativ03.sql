create database Bd0312;
use Bd0312;

create table Cliente (
codigoCliente int not null auto_increment,
nomeCliente varchar(45),
bairroCliente varchar(45),
profCliente varchar(45),
emailCliente varchar(45),
datanCliente date,
cpfCliente varchar(45),
constraint pkCliente primary key (codigoCliente));

insert into Cliente (codigoCliente,nomeCliente,bairroCliente,profCliente,emailCliente,datanCliente,cpfCliente) values (1,'Lia','São Joaquim','Advogada','liaalves@gemail.com.br','2004-02-26',01435835778);
insert into Cliente (codigoCliente,nomeCliente,bairroCliente,profCliente,emailCliente,datanCliente,cpfCliente) values (2,'João Silva','Centro','Advogado','joao.silva@exemplo.com','1980-05-10',123-456-789-00);
insert into Cliente (codigoCliente,nomeCliente,bairroCliente,profCliente,emailCliente,datanCliente,cpfCliente) values (3,'Maria Oliveira','Jardim América','Professora','maria.oliveira@mail.com','1975-09-22',987-654-321-11);
insert into Cliente (codigoCliente,nomeCliente,bairroCliente,profCliente,emailCliente,datanCliente,cpfCliente) values (4,'Mia','Barra','Policial','Mia.alves@exemplo.com','2006-06-01',153-456-788-00);
insert into Cliente (codigoCliente,nomeCliente,bairroCliente,profCliente,emailCliente,datanCliente,cpfCliente) values (5,'Carlos Souza','Vila Nova','Engenheiro','carlos.souza@exemplo.com','1980-05-10',456-789-123-22);

select * from Cliente;

update Cliente set cpfCliente ='12345678900' where codigoCliente=2;
update Cliente set cpfCliente ='98765432111' where codigoCliente=3;
update Cliente set cpfCliente ='15345678800' where codigoCliente=4;
update Cliente set cpfCliente ='45678912322' where codigoCliente=5;

alter table Cliente modify column cpfCliente varchar(15);

show tables;
describe Cliente;
select * from Cliente;

update Cliente set bairroCliente = 'Santa Cruz' where codigoCliente = 1;
update Cliente set profCliente = 'Comerciante' where bairroCliente = 'barra';
select min(codigoCliente) from Cliente;
delete Cliente where codigoCliente in (select min(codigoCliente) from Cliente);

select nomeCliente, datanCliente from Cliente order by dataCliente asc, nomeCliente asc;