create database Bd2711;
use Bd2711;


create table Cliente (
codigoCliente int not null auto_increment,
nomeCliente varchar(45),
bairroCliente varchar(45),
constraint pkCliente primary key (codigoCliente));

insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (1,'Ellen','Incofidencia');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (2,'Eloisy','Incofidencia');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (3,'Maria','Barra');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (4,'Isabela','Joanopolis');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (5,'Mia','Barra');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (6,'Karol','Pico doce');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (7,'Lia','santana');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (8,'Yara','Porto');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (9,'Vitoria','Valiverde');
insert into  Cliente (codigoCliente,nomeCliente,bairroCliente) values (10,'Thais','Incofidencia2');


show tables;
describe Cliente;
select * from Cliente;

select * from Cliente where bairroCliente='Incofidencia';
select  codigoCliente,nomeCliente from cliente where bairroCliente='Incofidencia';
select  codigoCliente,nomeCliente from cliente where codigoCliente>3;




alter table cliente add column profCliente varchar(45);
alter table cliente add emailCliente varchar(45);


update cliente set emailCliente='Ellen@gmail.com' where codigocliente=1;
update cliente set emailCliente='Eloisyn@gmail.com' where codigocliente=2;
update cliente set emailCliente='Maria@gmail.com' where codigocliente=3;
update cliente set emailCliente='Isabela@gmail.com' where codigocliente=4;
update cliente set emailCliente='Mia@gmail.com' where codigocliente=5;
update cliente set emailCliente='Karolalmeida@gmail.com' where codigocliente=6;
update cliente set emailCliente='Liasiva@gmail.com' where codigocliente=7;
update cliente set emailCliente='Yaradias@gmail.com' where codigocliente=8;
update cliente set emailCliente='Vitoriatavares@gmail.com' where codigocliente=9;
update cliente set emailCliente='Thaisalves@gmail.com' where codigocliente=10;




update cliente set profCliente='Tecnologia da Informação' where codigocliente=1;
update cliente set profCliente='Jornalista' where codigocliente=2;
update cliente set profCliente='Cardiologista' where codigocliente=3;
update cliente set profCliente='Bióloga' where codigocliente=4;
update cliente set profCliente='Policial' where codigocliente=5;
update cliente set profCliente='Escritar' where codigocliente=6;
update cliente set profCliente='Historiadar' where codigocliente=7;
update cliente set profCliente='Advogada' where codigocliente=8;
update cliente set profCliente='Médicao' where codigocliente=9;
update cliente set profCliente='Ceo' where codigocliente=10;


DELETE FROM Cliente WHERE nomeCliente = 'Ellen' AND codigoCliente = 4;
DELETE FROM Cliente WHERE nomeCliente = 'Ellen' AND codigoCliente = 5;
update cliente set nomeCliente = 'Eloiso' where codigoCliente=2;
delete from cliente where codigoCliente=4;

alter table cliente add column cpfCliente int;
alter table cliente add column datanascCliente date;
alter table cliente drop datanascCliente;

select * from Cliente;

update cliente set cpfCliente=01435835778 where codigocliente=1;
update cliente set cpfCliente=546874489 where codigocliente=2;
update cliente set cpfCliente= 412654569 where codigocliente=3;
update cliente set cpfCliente=215687547 where codigocliente=4;
update cliente set cpfCliente=157896452 where codigocliente=5;
update cliente set cpfCliente= 987354354 where codigocliente=6;
update cliente set cpfCliente=987546324 where codigocliente=7;
update cliente set cpfCliente=325487358 where codigocliente=8;
update cliente set cpfCliente= 324787654 where codigocliente=9;
update cliente set cpfCliente=574865324  where codigocliente=10;


update cliente set datanascCliente='2000-01-05' where codigocliente=1;
update cliente set datanascCliente='2005-07-25' where codigocliente=2;
update cliente set datanascCliente='2002-02-09' where codigocliente=3;
update cliente set datanascCliente='2007-11-13' where codigocliente=4;
update cliente set datanascCliente='2001-08-05' where codigocliente=5;
update cliente set datanascCliente='2004-01-09' where codigocliente=6;
update cliente set datanascCliente='2000-01-05' where codigocliente=7;
update cliente set datanascCliente='2003-01-04' where codigocliente=8;
update cliente set datanascCliente='2006-01-05' where codigocliente=9;
update cliente set datanascCliente='2008-11-25' where codigocliente=10;


select * from cliente where nomeCliente like '%a';  
select * from cliente where bairroCliente in ('Incofidencia','Barra');  
   
