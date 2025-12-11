create database Bd0412;
use Bd0412;

/*Tabela Proofessor*/
create table Professor (
codProfessor int not null auto_increment,
nomeProfessor varchar(45),
especialidade varchar(45),
constraint pkcodProfessor primary key (codProfessor)); 

show tables;
describe Professor;
select * from Professor;


/*Tabela Curso*/
create table Curso(
codCurso int not null auto_increment,
nomeCurso varchar(45),
cargaHoraria int,
codProfessor int,
constraint pkcodCurso primary key (codCurso),
constraint fkcodProfessor foreign key (codProfessor) references Professor(codProfessor));


show tables;
describe Curso;
select * from Curso;


/*Tabela Aluno*/
create table Aluno(
matricula int not null auto_increment,
nomeAluno varchar(45),
dataNascimento date,
emailAluno varchar(45),
constraint pkmatricula primary key (matricula));

show tables;
describe Aluno;
select * from Aluno;



alter table Professor add column telefone varchar(45);
alter table Aluno  drop  column dataNascimento;


insert into Professor (codProfessor,nomeProfessor,especialidade,telefone) value (1,'Joao','Historia',3298767634);
insert into Professor (codProfessor,nomeProfessor,especialidade,telefone) value (2,'Maria','Matematica',22789974);
insert into Professor (codProfessor,nomeProfessor,especialidade,telefone) value (3,'Lia','Geografia',248789147);

insert into Curso(codCurso,nomeCurso,cargaHoraria,codProfessor) values (1,'TI','1200',1);
insert into Curso(codCurso,nomeCurso,cargaHoraria,codProfessor) values (2,'Moda','1200',1);
insert into Curso(codCurso,nomeCurso,cargaHoraria,codProfessor) values (3,'Artes','1100',3);
insert into Curso(codCurso,nomeCurso,cargaHoraria,codProfessor) values (4,'Portugues','1200',2);
insert into Curso(codCurso,nomeCurso,cargaHoraria,codProfessor) values (5,'EdFicia','1200',3);

insert into Aluno (matricula,nomeAluno,emailAluno) value (1,'Mia','miasantos@gemail.com.br');
insert into Aluno (matricula,nomeAluno,emailAluno) value (2,'Gelu','gelusiva@gemail.com.br');
insert into Aluno (matricula,nomeAluno,emailAluno) value (3,'Bella','belladias@gemail.com.br');
insert into Aluno (matricula,nomeAluno,emailAluno) value (4,'Lu','lumarlafia@gemail.com.br');
insert into Aluno (matricula,nomeAluno,emailAluno) value (5,'Lavinia','laviniaalves@gemail.com.br');
insert into Aluno (matricula,nomeAluno,emailAluno) value (6,'Thais','thaisbenato@gemail.com.br');

update Curso set codProfessor=1 where  codCurso IN (1,3);
delete from Professor where codProfessor=3;
update Curso set codProfessor=2 where codCurso=5;
select * from curso where cargaHoraria<=1150;
select nomeCurso as'Nome Curso', min(cargaHoraria) as 'Carga Horaria' from curso group by nomeCurso order by min(CargaHoraria);	
delete from curso where codcurso=3;
select* from curso where codProfessor in (1,2,3,4,5);

/*inner join*/
select nomecurso, nomeProfessor from curso
inner join Professor 
on curso.codProfessor = Professor.codProfessor;

alter table aluno add codCurso int;

alter table aluno 
add foreign key(codCurso) references curso(codCurso);
select nomeCurso,nomeProfessor from curso
inner join Professor
on curso.codProfessor = Professor.codProfessor
 where nomeCurso= 'Moda' or 'Portugues' order by nomeProfessor asc ;

alter table aluno add datanasc date;
update aluno set datanasc =('1999-05-20') where matricula=1;
update aluno set datanasc =('1994-01-20') where matricula=2;
update aluno set datanasc =('1995-04-20') where matricula=3;
update aluno set datanasc =('2000-06-20') where matricula=4;
update aluno set datanasc =('2001-08-20') where matricula=5;
update aluno set datanasc =('2005-12-20') where matricula=6;

select nomeAluno,emailaluno
from  Aluno
where not datanasc <'2000-01-01';

select nomeCurso,cargaHoraria,codProfessor
from Curso
where cargaHoraria between '1200' and '1400'
and codProfessor !=1;

select nomeAluno,matricula
from Aluno
order by  matricula desc;

select nomeCurso,cargaHoraria, nomeProfessor
from Curso
inner join  Professor 
where cargahoraria between '1200' and '1400';