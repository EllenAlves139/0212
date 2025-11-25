

create table tabCidade(codCidade int not null  auto_increment,
nomeCidade varchar (50),
ufCidade char (2),

constraint pkcodCidade primary key (codCidade));


create table tabcliente(codcliente int not null auto_increment,
nomecliente varchar(50),
bairrocliente varchar(50),
cpfcliente int,
telcliente int,
codCidade int,

constraint pkcodcliente primary key (codcliente),
constraint fkcodcidade foreign key (codcidade) references tabcidade(codcidade));

show tables;
describe tabcliente;
use aula2;

insert into tabcliente(
codcliente,nomecliente,bairrocliente,cpfcliente,
tecliente,codcidade) values (1,'karol','barra',22222,44444,1);

insert into tabcliente(
codcliente,nomecliente,bairrocliente,cpfcliente,
tecliente,codcidade) values (2,'Lia','São joaquim',88872,7777,2);

insert into tabcliente(
codcliente,nomecliente,bairrocliente,cpfcliente,
tecliente,codcidade) values (3,'Ellen','Inconfidência',433566,55557,3);

insert into tabcidade(
codcidade,nomecidade,ufcidade) values (1,'Sombrio','SC');

insert into tabcidade(
codcidade,nomecidade,ufcidade) values (2,'Recife','PE');

insert into tabcidade(
codcidade,nomecidade,ufcidade) values (3,'Magé','RJ');





