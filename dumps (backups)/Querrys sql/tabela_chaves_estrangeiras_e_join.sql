-- USANDO CHAVES ESTRANGEIRAS --

-- Criando nova coluna na tabela --
alter table gafanhotos add column cursopreferido int;

-- Tornando a nova coluna chave estrangeira --
alter table gafanhotos
add foreign key(cursopreferido)
references cursos(idcurso);

desc gafanhotos;

select * from gafanhotos;
select * from cursos;

-- CRIANDO VIEWS MOSTRANDO DADOS DA CHAVE ESTRANGEIRA --
select nome, cursopreferido from gafanhotos;

select nome, ano from cursos;

-- JOIN ADICIONA MAIS UMA TABELA PARA PUXAR DADOS, PODENDO MESCLAR TODOS OS DADOS DE AMBAS AS TABELAS --
select gafanhotos.nome, gafanhotos.cursopreferido, cursos.nome, cursos.ano from gafanhotos join cursos;

-- PARA FILTRAR APENAS ALGUNS DADOS DA TABELA ANEXADA, USAMOS A CLÁUSULA "ON" -- 
-- NESSE CASO FILTRAMOS PARA AS CÉLULAS IDCURSO E CURSO PREFERIDO, QUE DEVEM SER IGUAIS NAS LINHAS CORRETAS --
select gafanhotos.nome, cursos.nome, cursos.ano from gafanhotos
join cursos
on cursos.idcurso = gafanhotos.cursopreferido;

-- TAMBÉM PODEMOS USAR ABREVIAÇÕES PARA AS COLUNAS USANDO "AS" --
select g.nome, c.nome, c.ano from gafanhotos as g
join cursos as c
on c.idcurso = g.cursopreferido;

-- PODEMOS USAR O "OUTER JOIN" PARA EXIBIR PARTES DA TABELA QUE NÃO TEM LIGAÇÃO COM OUTRA -- 
/* POR EXEMPLO, UM GAFANHOTO QUE NÃO PREFERE CURSO NENHUM. OU UM CURSO QUE NÃO É PREFERIDO POR NGM
ESSE COMANDO A SEGUIR IRÁ MOSTRAR TODOS OS GAFANHOTOS (NOME, NOME DO CURSO, ANO DO CURSO), ATÉ MESMO
OS GAFANHOTOS QUE NAO PREFEREM NADA, O OUTER DARÁ PREFERENCIA A UMA DAS TABALEAS, INDICADO POR
LEFT OU RIGHT. EXEMPLO COM LEFT (GAFANHHOTOS): */
select g.nome, c.nome, c.ano from gafanhotos as g
left outer join cursos as c
on c.idcurso = g.cursopreferido;

/* EXEMPLCO COM RIGHT(CURSOS), DARÁ PREFERÊNCIA EM MOSTRAR TODOS OS CURSOS, MESMO OS QUE NÃO SÃO
PREFERIDOS POR NINGUÉM: */
select g.nome, c.nome, c.ano from gafanhotos as g
right outer join cursos as c
on c.idcurso = g.cursopreferido;


/* VAMOS FAZER AGORA UMA RELAÇÃO DE MUITOS PARA MUITOS (N PARA N), NELA EXISTIRÁ UMA TABELA QUE SERÁ A OPERAÇÃO
EX: PESSOA COMPRA PRODUTO, EM QUE A COMPRA POSSUI UMA CHAVE PRIMÁRIA, E TERÁ COMO CHAVE ESTRANGEIRA PESSOA + PRODUTO*/

create table assiste_curso(
id int auto_increment,
idgafanhoto int,
idcurso int,
primary key(id),
foreign key (idgafanhoto) references gafanhotos(id),
foreign key (idcurso) references cursos(idcurso)
) default charset = utf8mb4;

/* VAMOS AGORA ADICIONAR DADOS NO ASSISTE CURSO*/

insert into assiste_curso values
(default, 10, 11);

/* AGORA VAMOS EXIBIR QUAIS CURSOS CADA UM PREFERE USANDO JOINS, PODEMOS USAR MAIS DE UM JOIN
PARA PUXAR DADOS DE MAIS DE UMA TABELA E EXIBI-LOS EM UMA ÚNICA VIEW */
select g.nome, a.idcurso, c.nome from gafanhotos as g
join assiste_curso as a
on g.id = a.idgafanhoto
join cursos as c
on c.idcurso = a.idcurso;