create database revisao1901;
use revisao1901;
show tables;
/*ttabela cidade*/
create table tabcidade(
codcidade int not null auto_increment,
nomecidade varchar(45),
ufcidade char(2),
cepcidade varchar(9),

constraint pkcodcidade primary key (codcidade));

describe tabcidade;
drop table tabcidade;
alter table tabcidade rename column nomecid to nomecidade;
alter table tabcidade drop column ufcidade;
alter table tabcidade add column ufcidade char(2);

/*tabela cliente*/
create table tabcliente(
codcliente int not null auto_increment,
nomecliente varchar(40),
bairrocliente varchar(40),

constraint pkcodcliente primary key (codcliente));
describe tabcliente;
alter table tabcliente add column emailcliente varchar(40);
alter table tabcliente add column codcidade int;
alter table tabcliente drop column codcidade;
alter table tabcliente add constraint fkcodcidadecliente foreign key (codcidade) references tabcidade(codcidade);

/*tabela Produto*/
create table tabproduto (
codproduto int not null auto_increment,
nomeproduto varchar(40),
vlrproduto decimal(10,2),

constraint pkcodproduto primary key (codproduto));

describe tabproduto;


/*tabela Grupo*/
create table tabgrupo(
codgrupo int not null auto_increment,
nomegrupo varchar(40),
constraint pkcodgrupo primary key (codgrupo));
alter table tabproduto add  codgrupo int;
alter table tabproduto add constraint fkcodgrupo foreign key (codgrupo) references tabgrupo(codgrupo);
describe tabgrupo;

/*tabela venda Produto */
create table tabvendaproduto(
codvendaproduto int not null auto_increment,
codproduto int,
datavenda date,
qtdvenda decimal(10,2),
codformapgto int,
vlrunitario decimal(10,2),
	
constraint pkcodvendaproduto primary key (codvendaproduto),
constraint fkcodprodutovenda foreign key (codproduto) references tabproduto(codproduto));
alter table tabvendaproduto add constraint fkvendaformapgto foreign key (codformapgto) references formapgto(codformapgto);
alter table tabvendaproduto add codvendedor int;
alter table tabvendaproduto add constraint fkcodvendedor foreign key (codvendedor) references tabvendedor(codvendedor);
describe tabvendaproduto;

/*tabela  formapgto*/
create table formapgto(
codformapgto int not null auto_increment,
nomeformapgto varchar(40),

constraint pkcodformapgto primary key (codformapgto));
describe formapgto;

/*table vendedor*/
create table tabvendedor (
codvendedor int not null auto_increment,
nomevendedor varchar(40),
dataadmissao date,
comissao int,

constraint pkcodvendedor primary key (codvendedor));
describe tabvendedor;


/*tabcidade*/
insert into tabcidade (codcidade,nomecidade,ufcidade,cepcidade) values (1,'limeira','MG','36770-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('muriae','MG','36760-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('juiz de fora','MG','36770-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('santa catarina','MG','36770-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('vermelho','SC','36770-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('rio','RJ','36770-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('belo horizonte','MG','36760-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('macae','PM','36770-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('sao paulo','RJ','36770-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('laranjal','MG','36770-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('mirassol','SP','96770-707');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('londrina','PR','36580-130');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('rio das ostras','RJ','36540-840');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('Salvador ','RJ','36770-000');
insert into tabcidade (nomecidade,ufcidade,cepcidade) values ('joanopis','MG','36770-967');

select * from tabcidade;

/*tabcliente*/
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Fabricio','Gavea','fabricio@gmail.com');
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Mia','Barra','miaalves@gmail.com');
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Vanessa','Inconfidência','vanessa@gmail.com');
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Thais','Cento','thais@gmail.com');
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Mara','Pico Doce','mara@gmail.com');
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Karine','Barra','Karine@gmail.com');
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Fabricio','Centro','fabricio@gmail.com');
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Larissa','Joanopolis','larissa@gmail.com');
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Amanda','Planalto','amanda@gmail.com');
insert into tabcliente (nomecliente,bairrocliente,emailcliente) values ('Priscila','Alto do Castelo','priscila@gmail.com');

update tabcliente set codcidade = 2 where codcliente =1 ;
update tabcliente set codcidade = 4 where codcliente =2 ;
update tabcliente set codcidade = 4 where codcliente =4 ;
update tabcliente set codcidade = 3 where codcliente =3 ;
update tabcliente set codcidade = 6 where codcliente =5 ;

select codcliente,nomecliente,nomecidade from tabcliente inner join tabcidade on tabcliente.codcidade = tabcidade.codcidade;
select codcliente as cod,nomecliente as nome,nomecidade as cidade from tabcliente inner join tabcidade on tabcliente.codcidade = tabcidade.codcidade;

select * from tabcliente;

/*tabproduto*/
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Arroz','28','7');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Feijão','8','7');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Açúcar','5','7');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Carne bovina','38','6');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Linguiça','18','6');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Salsicha','6.50','6');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Maçã','8.00','5');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Tomate','6.50','5');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Laranja','3.50','5');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Milho verde','4.00','4');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Atum','8.50','4');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Extrato de tomate','4.50','4');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Biscoito recheado','4.00','3');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Salgadinho','6.50','3');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Pipoca de micro-ondas','4.00','3');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Detergente','2.50','2');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Amaciante','10.00','2');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Desinfetante','6.00','2');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Shampoo','15.00','1');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Condicionador','15.00','1');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Creme dental','5.50','1');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Água mineral','3.00','8');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Refrigerante','9.00','8');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Suco de caixinha','6.00','8');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Cerveja lata','4.00','11');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Vinho nacional','35.00','11');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Vodka','30.00','11');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Panelas','122.12','10');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Vassouras','37.00','10');
insert into tabproduto(nomeproduto,vlrproduto,codgrupo) values ('Baldes','19.00','10');

select * from tabproduto;

/*tabproduto*/
insert into tabgrupo(nomegrupo) values ('Higiene pessoal');
insert into tabgrupo(nomegrupo) values ('Limpeza');
insert into tabgrupo(nomegrupo) values ('Biscoitos e snacks');
insert into tabgrupo(nomegrupo) values ('Enlatados e conservas');
insert into tabgrupo(nomegrupo) values ('Hortifruti');
insert into tabgrupo(nomegrupo) values ('Carnes e frios');
insert into tabgrupo(nomegrupo) values ('Alimentos básicos');
insert into tabgrupo(nomegrupo) values ('Bebidas não alcoólicas');
insert into tabgrupo(nomegrupo) values ('Frios e Laticínios');
insert into tabgrupo(nomegrupo) values ('Utilidades Domésticas');
insert into tabgrupo(nomegrupo) values ('Bebidas alcoólicas');

select * from tabgrupo;

insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-05','2','1','15',4);
insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-08','1','5','6.50',3);
insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-10','5','4','38',7);
insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-12','3','2','12',9);
insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-15','10','1','4',2);
insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-18','4','3','8.50',10);
insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-20','6',5,5.50,7);
insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-22','2',2,'28',5);
insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-25','7','4','3.50',1);
insert into tabvendaproduto(datavenda,qtdvenda,codformapgto,vlrunitario,codvendedor) values ('2025-01-28','1','3','120',8);


select * from tabvendaproduto;

insert into formapgto(nomeformapgto) values ('Dinheiro');
insert into formapgto(nomeformapgto) values ('Pix');
insert into formapgto(nomeformapgto) values ('Cartao');
insert into formapgto(nomeformapgto) values ('Debito');
insert into formapgto(nomeformapgto) values ('Credito');

select * from formapgto;


insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('João Silva','2020-02-10','5');
insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('Maria Oliveira','2019-06-15','7');
insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('Patrícia Nogueira','2023-12-02','10');
insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('Carlos Santos','2021-01-20','6');
insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('Ana Pereira','2018-09-05','8');
insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('Lucas Almeida','2022-11-12','4');
insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('Fernanda Costa','2020-03-30','6');
insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('Rafael Rodrigues','2017-07-18','9');
insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('Juliana Martins','2021-08-25','7');
insert into tabvendedor(nomevendedor,dataadmissao,comissao) values ('Bruno Ferreira','2019-04-09','10');

select * from tabvendedor;

update tabcidade set nomecidade = 'muriae' where  codcidade=2;
delete from tabcidade where codcidade=5;
select * from tabcidade where nomecidade like'%a';