-- Liste todos os departamentos cadastrados na empresa.
select * from departamentos;

-- Liste o nome, cargo e e-mail corporativo de todos os colaboradores.
select nome_colab, cargo_colab, email_colab
from colaborador;

-- Exiba o patrimônio, descrição e fabricante de todos os equipamentos cadastrados.
select patrimônio_equip, descrição_equip, fabricante_equip
from equipamentos;

-- Exiba apenas a descrição e o status dos equipamentos.
select  descrição_equip, status_equip
from equipamentos;

-- Liste os colaboradores admitidos após uma determinada data informada pelo professor.
select nome_colab, data_admissao
from colaborador
where data_admissao > '2013-04-20';

-- Exiba todos os equipamentos cuja data de aquisição seja posterior a uma data informada pelo professor.
select nome_equip, data_aquisicao
from equipamentos
where data_aquisicao > '2010-03-20';

-- Liste todos os fornecedores localizados em uma cidade específica.
select cidade_forn
from fornecedor
WHERE cidade_forn like 'Schroeder';

-- Exiba os equipamentos pertencentes a uma categoria informada pelo professor.
select nome_equip, id_categoria
from equipamentos
where id_categoria like '2';

-- Liste os colaboradores que ocupam um cargo informado pelo professor.
select nome_colab
from colaborador
WHERE cargo_colab like 'Tecnico';

-- Exiba os fornecedores que possuem telefone cadastrado.
select razao_social
from fornecedor
where telefone_forn is not null;

-- Liste os equipamentos cuja descrição contenha uma palavra ou trecho informado pelo professor.
select descrição_equip
from equipamentos
where descrição_equip like '%TI';

-- Exiba os chamados com status "Fechado".
select num_chamado
from chamado
where status_chamado like 'Fechado';

-- Liste os chamados com prioridade "Alta".
select num_chamado
from chamado
where prioridade_chamado like 'Alta';

-- Exiba todos os equipamentos ordenados pela descrição em ordem alfabética.
select nome_equip
from equipamentos
ORDER BY nome_equip;

-- Liste os equipamentos ordenados pela data de aquisição da mais recente para a mais antiga.
select nome_equip, data_aquisicao
from equipamentos
ORDER BY  data_aquisicao desc;

-- Exiba a quantidade total de colaboradores cadastrados na empresa.
select count (nome_colab)
from colaborador;

-- Apresente a quantidade total de equipamentos cadastrados.
select count (patrimônio_equip)
from equipamentos;

-- Exiba a data mais antiga de admissão entre todos os colaboradores.
select min (data_admissao)
from colaborador;

-- Apresente a quantidade de equipamentos cadastrados em cada categoria.
select nome_equip, count(nome_cat)
from equipamentos
join categoria
on equipamentos.id_categoria = categoria.id_categoria
GROUP BY nome_equip;

-- Exiba a quantidade de equipamentos cadastrados por fornecedor.
select count(patrimônio_equip)
from equipamentos
join fornecedor
on equipamentos.id_forn = fornecedor.id_forn;

-- Liste o nome dos colaboradores e o nome dos departamentos aos quais pertencem.
select nome_colab, nome_dep
from colaborador
join departamentos
on  colaborador.id_departamento = departamentos.id_departamento;

-- Exiba a descrição dos equipamentos juntamente com o nome de suas respectivas categorias.
select descrição_equip, nome_equip, nome_cat
from equipamentos
join categoria
on equipamentos.id_categoria = categoria.id_categoria;

-- Liste a descrição do equipamento, a razão social do fornecedor e o status do equipamento.
select descrição_equip, razao_social, status_equip
from equipamentos
join fornecedor
on equipamentos.id_forn = fornecedor.id_forn;

-- Exiba o(s) equipamento(s) com a data de aquisição mais recente cadastrada no sistema.
select max(data_aquisicao)
from equipamentos;

-- Liste os colaboradores cuja data de admissão seja superior à data média de admissão dos colaboradores cadastrados.
select nome_colab
from colaborador
where data_admissao > avg (data_admissao);