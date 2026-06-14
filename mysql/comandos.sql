#cria o banco de dados#
create database cadastro;

#seleciona o banco de dados#
use cadastro;

#cria a tabela e as colunas, define o primary key e define utf8 padrao#
create table if not exists pessoas(
id int auto_increment,
nome varchar(30),
profissao varchar(20),
nascimento date,
sexo enum('M','F'),
peso decimal(5,2),
altura decimal(3,2),
nacionalidade varchar(20) default'Brasil',
primary key (id)
) default charset=utf8;

#visualiza as informações das colunas da tabela#
desc pessoas;

#visualiza os dados inseridos nas colunas#
select * from pessoas;

#adiciona dados as colunas da tabela#
insert into pessoas (id, nome, profissao, nascimento, sexo, peso, altura, nacionalidade)
values(default, 'Yago', 'Design', '2000-12-30', 'M', '82.9', '1.72', default);

#add uma coluna a tabela#
alter table pessoas
add codigo int first;

#exclui uma coluna da tabela#
alter table pessoas
drop codigo;

#altera o nome da tabela#
alter table pessoas
change column pro prof varchar(20);

#altera os valores da tabela#
alter table pessoas
modify column profissao varchar(20) not null default '';

#Altera o nome da tabela#
alter table alunos
rename to pessoas;

#cria a tabela e as colunas, define unique para não repetir o nome do curso e define utf8 padrao#
create table if not exists cursos(
nome varchar(30) not null unique,
descricao text,
carga int unsigned, #sem sinal, para nao ser negativo#
totalAulas int,
ano year default '2016'
) default charset=utf8;

desc cursos;

#Adiciona uma coluna a tabela#
alter table cursos
add column idCursos int first;

#Define a chave primaria da tabela#
alter table cursos
add primary key(idCursos);

drop table cursos;

#Cria uma tabela#
create table if not exists teste(
id int,
nome varchar(30),
idade int
);

#Insere dados as colunas da tabela#
insert into teste value
(default, 'Pedrosa', '50'),
(default, 'Maria', '35');

select * from teste;

drop table if exists teste;