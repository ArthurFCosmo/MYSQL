-- comando select para ordenar os nomes de maneira personalizada -- 
select * from cursos
order by nome;


-- comando select para ordenar os nomes de trás pra frente (desc) -- 
select * from cursos
order by nome desc;

-- comando select para ordenar os nomes com vários critérios (primeiro ordena por ano, depois por nome)-- 
select * from cursos
order by ano, nome desc;


-- comando select para filtrar os campos (colunas) -- 
select nome, carga, ano from cursos;


-- comando select para filtrar os dados (linhas) -- 
select * from cursos
where ano = '2016'
order by nome;


select nome, ano from cursos
where ano <= '2015'
order by ano desc;


-- comando BETWEEN para filtrar os dados por faixas de valores -- 
select nome, descricao, ano from cursos
where ano between '2014' and '2016'
order by ano desc, nome asc;


-- comando IN para filtrar os dados por vários VALORES chave --
select nome, descricao, ano from cursos
where ano in('2018', '2019', '2020')
order by ano desc, nome asc;


-- comando diversos com operadores para buscas mais precisas --
select * from cursos
where ano > '2015' and carga <= '30'
order by ano desc, nome asc;


-- temos os operadores principais and, or, not --
select nome, descricao, ano from cursos
where ano not between '2014' and '2016'
order by ano desc, nome asc;


-- operador like para buscar por texto (usando operador % como coringa para representar "qualquer, múltiplos, ou, nenhum caracter" --
-- like 'p%' significa: qualquer nome que começe com p e tenha carateres, ou não, em seguida (mostrára todos dados que começam com o a letra "p") -- 
select nome, descricao, ano from cursos
where nome like 'P%'
order by nome asc;


-- comando que mostrára todos dados que terminam com o a letra "a" --
select nome, descricao, ano from cursos
where nome like '%a'
order by nome asc;


-- comando que mostrára todos dados que tenham "a" em qualquer lugar --
-- (um comando para dados que nao tenham "A" no nome seria: where nome not like '%a%';  --
select nome, descricao, ano from cursos
where nome like '%a%'
order by nome asc;


-- temos o comando "_" que siginifca: presença de 1 carctere, ou seja, não pode ser vazio, e deve ser apenas 1 caracter --
select nome, descricao, ano from cursos
where nome like 'p__%';


select id, nome, profissao, nascimento from gafanhotos
where nome like '%silva'
order by nome asc;


-- select DISTINCT traz uma única (a primeira) ocorrencia de cada valor, dispensando valores repetidos. --
-- Ex: trazer os países dos cadastrados sem repetir, para ver a variedade --
select distinct nacionalidade from gafanhotos
order by nacionalidade;


-- select COUNT serve para contar a quantidade de itens distintos --
select count(*) from cursos;

select count(*) from cursos
where carga < 40;


-- select MAX serve para trazer o maior valor especifico da tabela --
select max(carga) from cursos;


-- select MIN serve para trazer o maior valor especifico da tabela --
select min(carga) from cursos 
where ano in ('2016', '2017', '2018');


-- group by serve para agrupar registros baseados em um critério, e retornar a distinção entre eles, assim como o distinct --
-- pode-se ser adicionado o count(), para que se conte quantos registros exitem em cada grupo --
select carga, count(nome) from cursos
group by carga;


-- comando para verificar a carga, e agrupar mostrando só um por ano, e depois contar quantos existem em cada grupo de ano --
select nome, descricao, ano, carga, count(nome) from cursos
where carga = '40'
group by ano;


-- posso usar o comando HAVING para exibir apenas o grupo que atende a certos requisitos --
-- mostrando apenas os grupos (ano) que tenham mais de 2 cursos com a carga 40 -- 
-- o HAVING para o GROUP BY, funciona como o WHERE para o SELECT --

select nome, descricao, ano, carga, count(nome) from cursos
where carga = '40'
group by ano
having count(*) > 2
order by count(*);

-- EXERCÍCIOS --

-- Comandos para saber quais profissões tem na tabela, e quantas pessoas exercem cada profissão --
select * from gafanhotos;

select nome, profissao, sexo, altura, nacionalidade, count(nome) from gafanhotos
group by profissao;

-- comando para saber quantos homens, e quantas mulheres nasceram depois de 2004 -- 

Select sexo, nascimento, count(nome) from gafanhotos
where nascimento > 01/01/2005
group by sexo;

-- Comando para saber quantas pessoas existem em de cada nacionalidade que não sejam Brasil e tenha mais que 3 pessoas --

select nacionalidade, count(nome) from gafanhotos
group by nacionalidade
having count(nome) > 3 and not nacionalidade = 'Brasil';

-- comando para retornar uma lista agrupado pela altura, mostrando quantas pessoas pesam mais de 100kg e que estão acima da média da altura de todos cadastrados --
select nome, profissao, peso, altura, count(nome) from gafanhotos
where altura > (select avg(altura) from gafanhotos) and peso > 100
group by altura;

