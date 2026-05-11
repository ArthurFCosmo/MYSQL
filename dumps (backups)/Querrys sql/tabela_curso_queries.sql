
-- criar tabela; auto incriment: vai colocar um valor que muda automaticamente conforme se cadastra na tabela, ex 1 2 3; enum: valores exclusivos; decimal(número total de caracteres, número de caracteres decimais); primary key: chave que nao se repete --
create table pessoas(
id int not null auto_increment,
nome varchar(30) not null,
nascimento date,
sexo enum('M', 'F'),
peso decimal(5,2),
altura decimal(3,2),
nacionalidade varchar(20) default 'Brasil',
primary key (id)
) default charset = utf8mb4;


-- adicionar itens na tabela --
insert into pessoas                                  
(nome, nascimento, sexo, peso, altura, nacionalidade)
values
('Gilda', '1976-04-19','F','80', '1.55', 'Brasil'),
('Adeildo', '1956-08-24', 'M', '75', '1.72', DEFAULT),
('Guibson', '1878-09-06', 'M', '105', '1.75', DEFAULT);


-- Também pode ser feito dessa forma --
insert into pessoas                                  
(nome, profissao, nascimento, sexo, peso, altura, nacionalidade)
values
('Dedé', 'aposentada', '1948-08-04', 'F', '60', '1.75', default);


-- ver valores da tabela -- 
select * from pessoas;                                  


-- adicionar colunas na tabela (ultima posiçao) --
alter table pessoas                                  
add column profissao varchar(10);


-- excluir coluna da tabela --
alter table pessoas                                  
drop column profissao;


-- adicionar coluna em posição específica --
alter table pessoas                                  
add column profissao varchar(10) after nome;


-- adicionar coluna em posição específica --
alter table pessoas									
add column codigo int first;


alter table pessoas
drop column codigo;


-- modificar uma coluna específica --
alter table pessoas
modify column profissao varchar(25) default 'Desempregado';


-- modificar o nome da coluna change column (nome antigo) (nome novo com constraints novos) -- 
alter table pessoas
change column profissao emprego varchar(25) default 'Desempregado';


-- mudar o nome da tabela --
alter table pessoas
rename to clientes;


-- criando nova tabela: constraint unique: nao deixa ter dois elementos com o mesmo valor; unsigned: não tem sinal (+-)--
create table if not exists cursos(
nome varchar(30) not null unique,
descrição text,
carga int unsigned,
totalaulas int,
ano year default '2025'
)default charset = utf8mb4;


-- adicionar coluna id (não tem como adicionar coluna e tornar primary key de uma vez) -- 
alter table cursos
add column id int first;


-- tornar id primary key -- 
alter table cursos
add primary key (id);


select * from cursos;


-- adicionando varias linhas de uma vez sem declarar colunas -- 
insert into cursos values
('2', 'java avançado', 'curso de java avançado', '120', '60', default),
('3', 'javascrit', 'curso de javascript', '40', '20', default),
('4', 'javascript avançado', 'curso de javacript avançado', '120', '60', default),
('5', 'MYSQL', 'curso de MYSQL', '40', '20', '2019'),
('6', 'MYSQL avançado', 'curso de MYSQL avançado', '120', '60', '2019');


-- modificando os dados de uma linha -- 
update cursos
set nome = 'Java básico'
where id = '1';

-- modificando os dados de OBRIGATÓRIAMENTE APENAS UMA LINHA (caso você nao esteja orientando por uma chave primária) -- 
update cursos
set nome = 'Java avançado'
where id = '2'
limit 1;


-- comando para apagar linhas --
delete from pessoas
where id = '5';

-- comando para APAGAR TODAS AS LINHAS DE UMA TABELA --
truncate table cursos;
