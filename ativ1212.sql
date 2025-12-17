create database Bd1212;
use Bd1212;

create table CLIENTE (
codCliente int not null auto_increment,
nomeCliente varchar(45),
email varchar(45),
dataCadastro date,
constraint pkCliente primary key (codCliente));

create table PRODUTO (
codProduto int not null auto_increment, 
nomeProduto VARCHAR (45),
 valorUnitario decimal,
 codFornecedor int not null,
 constraint pkcodProduto primary key (codProduto),
 constraint fkcodFornecedor foreign key (codFornecedor) references FORNECEDOR (codFornecedor));
 
 create table FORNECEDOR (
 codFornecedor int not null auto_increment, 
 nomeFornecedor VARCHAR(45),
 cidade VARCHAR(45),
constraint pkcodFornecedor primary key (codFornecedor ));


create table PEDIDO (
codPedido int not null auto_increment,
 codCliente int not null,
 dataPedido date, 
valorTotal decimal,
constraint pkcodPedido primary key (codPedido),
constraint fkcodCliente foreign key (codCliente) references CLIENTE (codCliente));

create table ITEM_PEDIDO (
codPedido int not null auto_increment, 
codProduto int not null,
 quantidade int not null,
 precoVenda decimal,
constraint pkcodPedido primary key (codPedido),
constraint fkcodProduto foreign key (codProduto) references PRODUTO (codProduto));

create table TRANSPORTADORA(
codTransportadora int not null auto_increment, 
nomeTransportadora varchar(45), 
cnpj varchar(45),
constraint pkcodTransportadora primary key (codTransportadora));

create table ENTREGA (
codEntrega int not null auto_increment, 
codPedido int not null,
 codTransportadora int not null,
 statusEntrega varchar(45), 
 dataEnvio date,
constraint pkcodEntrega primary key (codEntrega),
constraint fkcodPedido foreign key (codPedido) references PEDIDO (codPedido),
constraint fkcodTransportadora foreign key (codTransportadora) references TRANSPORTADORA  (codTransportadora));


create table ESTOQUE (
codEstoque int not null auto_increment,
 codProduto int not null, 
 quantidadeAtual int not null,
 localizacao varchar(45),
constraint pkcodEstoque primary key (codEstoque),
constraint fkcodProdutoES foreign key (codProduto) references PRODUTO (codProduto));


insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) values (1,'Lia','liaalves@gemail.com.br','2004-02-26');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (2,'Mia','miasantos@gemail.com.br','2014-09-20');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (3,'Gelu','gelusiva@gemail.com.br','2000-04-27');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (4,'Bella','belladias@gemail.com.br','2017-11-30');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (5,'Lu','lumarlafia@gemail.com.br','2004-08-18');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (6,'Lavinia','laviniaalves@gemail.com.br','1999-12-09');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (7,'Thais','thaisbenato@gemail.com.br','2001-03-15');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) values (8,'Antonio','Antonio@gemail.com.br','2003-09-21');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (9,'Jasmim','JAsmim@gemail.com.br','2005-05-17');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (10,'Aurora','Aurora@gemail.com.br','2006-07-14');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (11,'Simon','Simon@gemail.com.br','2008-02-29');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (12,'Alvins','Alvins@gemail.com.br','1980-12-01');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (13,'Teodor','Teodor@gemail.com.br','1982-11-24');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (14,'Matheo','Matheo@gemail.com.br','1995-04-18');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (15,'Luna','Luna@gemail.com.br','1987-12-09');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (16,'Nina','Nina@gemail.com.br','2014-02-09');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (17,'Thais','Thais@gemail.com.br','2008-04-02');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (18,'Gabriele','Gabriele@gemail.com.br','2017-07-14');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (19,'Karol','KArol@gemail.com.br','1987-09-19');
insert into CLIENTE (codCliente,nomeCliente,email,dataCadastro) value (20,'Vini','Vini@gemail.com.br','1999-12-08');

insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (1,'Arroz 5kg',(10.2),14);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (2,'Feijão 1kg',(10.9),7);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (3,'Óleo de Soja 900ml',(11.2),19);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (4,'Macarão Esapaquete 500g',(9.10),3); 
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (5,'Acúcar 1k',(12.0),12);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (6,'Farinha de Trigo 1kg',(4.5),20); 
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (7,'Leite em PÓ 400g',(9.9),5);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (8,'Café em Pó 500g',(10.1),16);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (9,'Frijoles Pretos 1kg',(11.9),1);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (10,'Shampoo 400ml',(10.9),11);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (11,'Sabonete Líquido 500ml',(11.9),18);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (12,'Detergente 500ml',(10.6),9);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (13,'Papel Higiênico 12un',(9.9),2);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (14,'Refrigerante 2L',(9.9),15);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (15,'Água Mineral 1,5L',(9.4),8);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (16,'Pão de Forma 500g',(6.5),4);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (17,'Ovos 30un',(9.5),13);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (18,'Frango Congelado kg',(10.5),10);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (19,'Carne Moída kg',(9.9),17);
insert into PRODUTO (codProduto,nomeProduto,valorUnitario,codFornecedor) value (20,'Banana kg',(8.7),6);

insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (1,'Grupo Carrefour Brasil','São Paulo');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (2,'Assaí Atacadista','');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (3,'Grupo Mateus','São Paulo');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (4,'Supermercados BH','São Luís');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (5,'GPA (Pão de Açúcar)','Belo Horizonte');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (6,'Grupo Muffato','São Paulo');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (7,'Grupo Pereira','Santa Catarina');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (8,'Mart Minas','Minas Gerais'); 
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (9,'Cencosud Brasil','São Paulo');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (10,'Grupo Koch','Rio Grande do Sul');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (11,'Plurix','São Paulo');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (12,'Companhia Zaffari','Porto Alegre');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (13,'DMA Distribuidora','Minas Gerais');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (14,'Atacadão','São Paulo');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (15,'Grupo Pão de Açúcar','São Paulo');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (16,'Makro','São Paulo');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (17,'Grupo Big','Rio de Janeiro');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (18,'Prezunic','Rio de Janeiro');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (19,'Sonda','Santiago (filial SP)');
insert into FORNECEDOR (codFornecedor,nomeFornecedor,cidade) value (20,'Condor Super Center','Curitiba');
 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (1,8,'2025-01-15',1250); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (2,17,'2025-02-22',3400); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (3,3,'2025-03-10',890); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (4,12,'2025-04-05',2150); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (5,19,'2025-05-18',4780); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (6,5,'2025-06-12',1560); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (7,14,'2025-07-30',3200); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (8,1,'2025-08-09',950); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (9,20,'2025-09-25',4100); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (10,9,'2025-10-03',2780); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (11,6,'2025-11-14',1890); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (12,15,'2025-12-01',5600); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (13,2,'2025-01-28',1340); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (14,18,'2025-02-11',2950); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (15,11,'2025-03-20',720); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (16,4,'2025-04-17',3870); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (17,13,'2025-05-06',1620); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (18,7,'2025-06-24',4500); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (19,16,'2025-07-19',980); 
 insert into PEDIDO (codPedido,codCliente,dataPedido,valorTotal) value (20,10,'2025-08-08',3100); 
 
insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (1,13,25,13); 
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (2,4,12,9);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (3,19,45,26);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (4,7,8,40);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (5,16,30,15);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (6,2,60,36); 
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (7,11,18,10);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (8,20,35,23);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (9,9,22,18);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (10,15,50,45);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (11,5,15,78); 
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (12,18,40,29);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (13,1,28,15);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (14,12,7,45);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (15,10,55,32);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (16,6,32,114); 
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (17,17,10,75);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (18,3,48,41);
 insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (19,14,20,25);
  insert into ITEM_PEDIDO (codPedido,codProduto,quantidade,precoVenda) value (20,8,65,52);

 
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (1,'Trans Minas Logística','12.345.678/0001-90');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (2,'BH Cargas Rápidas','23.456.789/0001-12');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (3,'Uberlândia Frete','34.567.890/0001-34');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (4,'Mart Log Transportes','45.678.901/0001-56');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (5,'BH Supermercados Express','56.789.012/0001-78');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (6,'Contagem Distribuidora','67.890.123/0001-90');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (7,'Juiz de Fora Cargas','78.901.234/0001-12');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (8,'Betim Transportes','89.012.345/0001-34');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (9,'Supermercados BH Log','90.123.456/0001-56');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (10,'Minas Frete Nacional','01.234.567/0001-78');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (11,'DMA Logística','12.345.678/0002-90');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (12,'Triângulo Mineiro Cargas','23.456.789/0002-12');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (13,'BH Atacado Transportes','34.567.890/0002-34');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (14,'Vale do Aço Frete','45.678.901/0002-56');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (15,'Mart Minas Express','56.789.012/0002-78');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (16,'Centro-Oeste Log','67.890.123/0002-90');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (17,'Patos de Minas Cargas','78.901.234/0002-12');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (18,'Divinópolis Transportes','89.012.345/0002-34');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (19,'Pampulha Frete','90.123.456/0002-56');
insert into TRANSPORTADORA (codTransportadora,nomeTransportadora,cnpj) value (20,'MG Sul Logística','01.234.567/0002-78');
 
 insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (1,5,10,'Postado','2025-01-16');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (2,18,2,'Em Trânsito','2025-02-23');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (3,12,16,'Em Separação','2025-03-11');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (4,3,19,'Saiu para Entrega','2025-04-06');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (5,20,7,'Entregue','2025-06-13');
 insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (6,9,14,'Aguardando Retirada','2025-06-13');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (7,14,4,1,'Devolvido ao Remetente','2025-07-31');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (8,1,20,'Em Análise','2025-08-10');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (9,17,11,'Cancelado','2025-09-26');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (10,7,18,'Pendente','2025-10-04');
 insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (11,11,1,'Faturado','2025-11-15');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (12,4,15,'Em Rota','2025-12-02');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (13,19,9,'Atrasado','2025-01-29');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (14,2,6,'Recusado pelo Destinatário','2025-02-12');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (15,16,17,'Em Espera','2025-03-21');
 insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (16,13,3,'Parcialmente Entregue','2025-04-18');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (17,8,13,'Em Devolução','2025-05-07');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (18,15,5,'Confirmado','2025-06-25');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (19,10,12,'Extraviado','2025-07-20');
insert into ENTREGA (codEntrega,codPedido,codTransportadora,statusEntrega,dataEnvio) value (20,6,8,'Finalizado','2025-08-09');
 
 INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (1, 5, 25, 'BH-A1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (2, 18, 12, 'BH-B2');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (3, 12, 45, 'Contagem-C1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (4, 3, 8, 'BH-D3');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (5, 20, 30, 'Uberlandia-E1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (6, 9, 60, 'BH-F2');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (7, 14, 18, 'Betim-G1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (8, 1, 35, 'BH-H3');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (9, 17, 22, 'JuizFora-I1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (10, 7, 50, 'BH-J2');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (11, 11, 15, 'Contagem-K1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (12, 4, 40, 'BH-L3');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (13, 19, 28, 'Divinopolis-M1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (14, 2, 7, 'BH-N2');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (15, 16, 55, 'PatosDeMinas-O1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (16, 13, 32, 'BH-P3');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (17, 8, 10, 'ValeDoAco-Q1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (18, 15, 48, 'BH-R2');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (19, 10, 20, 'Triangulo-S1');
INSERT INTO ESTOQUE (codEstoque, codProduto, quantidadeAtual, localizacao) VALUES (20, 6, 65, 'BH-T3');

 
 ALTER TABLE PRODUTO ADD COLUMN descontoMaximo DECIMAL(5,2);
UPDATE PRODUTO SET descontoMaximo=descontoMaximo * 1.10 where codfornecedor=5 and valorunitario<100;

UPDATE PRODUTO
SET valorUnitario = valorUnitario * 1.10
WHERE codFornecedor = 5 AND valorUnitario < 100.00;

DELETE FROM FORNECEDOR
WHERE cidade = 'Cidade A' OR nomeFornecedor LIKE 'B%';

SELECT codCliente AS Identificador, email
FROM CLIENTE
ORDER BY dataCadastro ASC;

SELECT nomeCliente, dataCadastro
FROM CLIENTE
WHERE dataCadastro BETWEEN '2024-01-01' AND '2024-12-31';

SELECT nomeProduto, valorUnitario
FROM PRODUTO
WHERE nomeProduto NOT LIKE '%Notebook%' AND valorUnitario > 500.00;

SELECT nomeFornecedor, cidade
FROM FORNECEDOR
WHERE cidade IN ('São Paulo', 'Rio de Janeiro', 'Belo Horizonte');

SELECT nomeTransportadora
FROM TRANSPORTADORA
WHERE codTransportadora NOT IN (1, 5, 10, 15);

SELECT c.nomeCliente, p.codPedido, p.valorTotal
FROM CLIENTE c
INNER JOIN PEDIDO p ON c.codCliente = p.codCliente
WHERE p.valorTotal > 500.00;

SELECT pr.nomeProduto, f.nomeFornecedor, f.cidade
FROM PRODUTO pr
INNER JOIN FORNECEDOR f ON pr.codFornecedor = f.codFornecedor
ORDER BY f.nomeFornecedor DESC;

SELECT p.codPedido, pr.nomeProduto, ip.quantidade
FROM PEDIDO p
INNER JOIN ITEM_PEDIDO ip ON p.codPedido = ip.codPedido
INNER JOIN PRODUTO pr ON ip.codProduto = pr.codProduto
WHERE p.dataPedido > '2025-01-01' AND ip.quantidade > 2;

SELECT c.nomeCliente, pr.nomeProduto, p.dataPedido
FROM CLIENTE c INNER JOIN PEDIDO p ON c.codCliente = p.codCliente
INNER JOIN ITEM_PEDIDO ip ON p.codPedido = ip.codPedido
INNER JOIN PRODUTO pr ON ip.codProduto = pr.codProduto
WHERE pr.codProduto = 15;

SELECT pr.codFornecedor, COUNT(DISTINCT pr.codProduto) AS ProdutosFornecidos
FROM PRODUTO pr INNER JOIN FORNECEDOR f ON pr.codFornecedor = f.codFornecedor
GROUP BY pr.codFornecedor;

SELECT f.cidade, MIN(pr.valorUnitario) AS ProdutoMaisBarato
FROM PRODUTO pr INNER JOIN FORNECEDOR f ON pr.codFornecedor = f.codFornecedor
GROUP BY f.cidade;

SELECT e.localizacao, MAX(e.quantidadeAtual) AS EstoqueMax
FROM ESTOQUE e INNER JOIN PRODUTO pr ON e.codProduto = pr.codProduto
GROUP BY e.localizacao;

SELECT c.nomeCliente, t.nomeTransportadora
FROM CLIENTE c INNER JOIN PEDIDO p ON c.codCliente = p.codCliente
INNER JOIN ENTREGA e ON p.codPedido = e.codPedido
INNER JOIN TRANSPORTADORA t ON e.codTransportadora = t.codTransportadora
WHERE e.statusEntrega != 'Entregue' AND e.codTransportadora != 7;

SELECT t.nomeTransportadora, e.statusEntrega
FROM ENTREGA e INNER JOIN TRANSPORTADORA t ON e.codTransportadora = t.codTransportadora
WHERE t.nomeTransportadora LIKE 'T%' AND e.codEntrega BETWEEN 100 AND 200;

SELECT c.nomeCliente, pr.nomeProduto, p.dataPedido, e.statusEntrega
FROM CLIENTE c INNER JOIN PEDIDO p ON c.codCliente = p.codCliente
INNER JOIN ITEM_PEDIDO ip ON p.codPedido = ip.codPedido
INNER JOIN PRODUTO pr ON ip.codProduto = pr.codProduto
INNER JOIN ENTREGA e ON p.codPedido = e.codPedido
WHERE pr.codProduto IN (2, 4, 6) ORDER BY e.dataEnvio DESC;

SELECT ip.codPedido, SUM(ip.precoVenda * ip.quantidade) AS FaturamentoBruto
FROM ITEM_PEDIDO ip GROUP BY ip.codPedido;

SELECT p.codCliente, AVG(p.valorTotal) AS TicketMedio
FROM PEDIDO p GROUP BY p.codCliente;

SELECT c.nomeCliente, p.dataPedido, e.statusEntrega
FROM CLIENTE c INNER JOIN PEDIDO p ON c.codCliente = p.codCliente
INNER JOIN ENTREGA e ON p.codPedido = e.codPedido
WHERE c.nomeCliente NOT LIKE '%Junior%' OR e.statusEntrega != 'Enviado';

SELECT pr.nomeProduto, f.nomeFornecedor, e.quantidadeAtual
FROM PRODUTO pr INNER JOIN FORNECEDOR f ON pr.codFornecedor = f.codFornecedor
INNER JOIN ESTOQUE e ON pr.codProduto = e.codProduto
ORDER BY f.nomeFornecedor ASC, e.quantidadeAtual DESC;

SELECT c.nomeCliente, pr.nomeProduto, ip.precoVenda
FROM CLIENTE c INNER JOIN PEDIDO p ON c.codCliente = p.codCliente
INNER JOIN ITEM_PEDIDO ip ON p.codPedido = ip.codPedido
INNER JOIN PRODUTO pr ON ip.codProduto = pr.codProduto
WHERE p.dataPedido BETWEEN '2025-03-01' AND '2025-05-31' AND ip.precoVenda > 200.00;

SELECT STRFTIME('%Y-%m', p.dataPedido) AS mes, COUNT(DISTINCT c.codCliente) AS ClientesDistintos
FROM PEDIDO p INNER JOIN CLIENTE c ON p.codCliente = c.codCliente
GROUP BY mes;

UPDATE ESTOQUE SET quantidadeAtual = 0 WHERE codProduto IN (7,8,9,11);

SELECT c.nomeCliente, p.dataPedido
FROM CLIENTE c INNER JOIN PEDIDO p ON c.codCliente = p.codCliente
WHERE c.email LIKE '%@gmail.com' AND c.codCliente NOT IN (1,2,3);

SELECT pr.nomeProduto, MIN(ip.precoVenda) AS MenorPrecoHistorico
FROM PRODUTO pr INNER JOIN ITEM_PEDIDO ip ON pr.codProduto = ip.codProduto
GROUP BY pr.nomeProduto;

SELECT c.nomeCliente, pr.nomeProduto, t.nomeTransportadora, e.statusEntrega
FROM CLIENTE c INNER JOIN PEDIDO p ON c.codCliente = p.codCliente
INNER JOIN ITEM_PEDIDO ip ON p.codPedido = ip.codPedido
INNER JOIN PRODUTO pr ON ip.codProduto = pr.codProduto
INNER JOIN ENTREGA e ON p.codPedido = e.codPedido
INNER JOIN TRANSPORTADORA t ON e.codTransportadora = t.codTransportadora
WHERE e.statusEntrega = 'Cancelado' OR t.nomeTransportadora = 'Entrega Rápida';
 
 
show tables;
describe CLIENTE;
select * from CLIENTE;
describe PRODUTO;
select * from PRODUTO;
describe FORNECEDOR;
select * from FORNECEDOR;
describe PEDIDO;
select * from PEDIDO;
describe ITEM_PEDIDO;
select * from ITEM_PEDIDO;
describe TRANSPORTADORA;
select * from TRANSPORTADORA;
describe ENTREGA;
select * from ENTREGA;
describe ESTOQUE;
select * from ESTOQUE;


