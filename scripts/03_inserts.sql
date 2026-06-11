insert into departamentos (nome_dep, localizacao_dep)
values
('Weg tintas','setor 1'),
('Weg motores','setor 2'),
('Weg bobinas','setor 3');

insert into fornecedor (razao_social, cnpj_forn, telefone_forn, cidade_forn)
values
('Tinturas', '123456789','47 999132456', 'Schroeder'),
('Motorizadas', '7634567654','47 654132456', 'Guaramirim'),
('Leila equipamentos', '54345653','47 909872456', 'Jaragua');

insert into categoria (nome_cat)
values
('Computação'),
('Rede'),
('Mobilidade');

insert into equipamentos (patrimônio_equip, nome_equip, descrição_equip,  fabricante_equip,  modelo_equip,  data_aquisicao, status_equip, id_forn, id_categoria)
values
('234','computador','apenas TI','Leila equipamentos', 'Cat 5', '2010-03-20','Usado',1,3),
('245','servidores','Samsung galaxi 89','Motorizadas', 'Elet 89', '2020-08-20','Novo',2,2);

insert into colaborador (nome_colab, cpf_colab, email_colab, cargo_colab, data_admissao, id_departamento, id_equip)
values
('Tauani', '23456789098','tau@gmail.weg','Tecnico','2019-02-20',1,1 ),
('Gustavo', '54326789098','gus@gmail.weg','Gerente','2014-04-20',2,2),
('Laila', '12356789098','laila@gmail.weg','chefe','2009-03-20',3,1);


insert into chamado (num_chamado, data_chamado, descricao_chamado, prioridade_chamado, status_chamado, data_encerramento_chamado, id_colab,id_equip)
values
('1','2019-02-20','Computador quebrado','Alta','Arrumado','2009-03-20',1,1),
('2','2019-03-30','Impressora quebrado','ALta','Fechado','2010-03-20',1,2);

insert into  manutencao (data_manut, descri_manut, tempo_manut, custo_manut, id_chamado)
values 
('2019-02-20','Computador quebrado','03:00','200.90',1);
