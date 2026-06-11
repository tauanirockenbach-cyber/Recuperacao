create table departamentos(
    id_departamento int AUTO_INCREMENT PRIMARY KEY,
    nome_dep varchar (100) not null,
    localizacao_dep varchar (100) not null
);

create table fornecedor (
    id_forn int AUTO_INCREMENT PRIMARY KEY,
    razao_social varchar (100) not null,
    cnpj_forn char(14) not null unique,
    telefone_forn CHAR(12),
    cidade_forn varchar (100) not null
);
create table categoria(
    id_categoria int AUTO_INCREMENT PRIMARY KEY,
    nome_cat varchar (100) not null
);

create table equipamentos (
    id_equip int AUTO_INCREMENT PRIMARY KEY,
    nome_equip varchar (100) not null,
    patrimônio_equip decimal(10,2) not null unique,
    descrição_equip text,
    fabricante_equip varchar (100) not null,
    modelo_equip varchar (100),
    data_aquisicao date not null,
    status_equip TEXT,

    id_categoria int,
    id_colab int,
    id_forn int,
    Foreign Key (id_forn) REFERENCES fornecedor (id_forn),
    Foreign Key ( id_categoria) REFERENCES categoria (id_categoria)
);

create table colaborador (
    id_colab int AUTO_INCREMENT PRIMARY KEY,
    nome_colab varchar (100) not null,
    cpf_colab char (11) not null unique,
    email_colab varchar (100) unique,
    cargo_colab varchar (100) not null,
    data_admissao date,
    id_departamento int,
    id_equip int,
    Foreign Key (id_departamento) REFERENCES departamentos (id_departamento),
    Foreign Key (id_equip) REFERENCES equipamentos (id_equip)
    
);


create table chamado(
    id_chamado int AUTO_INCREMENT PRIMARY KEY,
    num_chamado int not null unique,
    data_chamado date not null,
    descricao_chamado text not null,
    prioridade_chamado text not null,
    status_chamado text not null,
    data_encerramento_chamado date not null,

    id_colab int,
    id_equip int,
    Foreign Key (id_colab) REFERENCES colaborador (id_colab),
    Foreign Key (id_equip) REFERENCES equipamentos (id_equip)
);

create table manutencao (
    id_manut int AUTO_INCREMENT PRIMARY KEY,
    data_manut date,
    descri_manut text not null,
    tempo_manut time not null,
    custo_manut int not null,

    id_chamado int,
    Foreign Key (id_chamado)  REFERENCES chamado (id_chamado)
);



