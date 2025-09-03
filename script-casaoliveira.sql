-- Comando para criar banco de dados. Utilizaremos o comando CREATE DATABASE
CREATE DATABASE casaoliveira;
-- O comando USE, seleciona o banco de dados que deseja trabalhar
USE casaoliveira;

-- Criação da tabela Clientes
CREATE TABLE Clientes(
id_clientes int auto_increment primary key not null,
nome_completo varchar(100) not null,
cpf int unique not null,
endereco varchar(200) not null,
data_nascimento date not null,
telefone char(20),
email varchar(100)
);

CREATE TABLE Funcionarios(
id_funcionarios int  auto_increment primary key not null,
nome_completo varchar(100) not null,
cpf int unique not null,
endereco varchar(200) not null,
telefone char(30) not null,
estado_civil enum('Casado(a)', 'Solteiro(a)','Viúvo(a)','União Estável','Outros'),
dependentes int not null,
data_nascimento date not null,
cargo varchar(30) not null,
turno int not null,
salario decimal(7,2) not null,
email varchar(100)not null
);

CREATE TABLE produtos(
id_produtos int auto_increment primary key not null,
nome_produtos varchar(50) not null,
preco_custo decimal(8,2)not null,
tipo_produto varchar(40) not null,
marca varchar(50) not null,
fornecedor varchar(255) not null,
preco_venda decimal(62) not null
);

CREATE TABLE estoques(
id_estoques int auto_increment primary key not null,
lotes int not null,
data_entrada date default current_timestamp,
quantidade int not null,
setor varchar(40) not null
);

create table vendas(
id_vendas int auto_increment primary key not null,
data date default current_timestamp,
hora time default current_timestamp,
clientes int not null,
funcionario int not null,
total decimal(8,2) not null
);

create table itens_vendidos(
id_itens_vendidos int auto_increment primary key not null,
quantiade int default 1 not null,
vendas int not null,
codigo_produto int not null,
desconto decimal(6,2) not null
);

CREATE TABLE pagamento(
id_pagamentos int auto_increment primary key not null,
valor_pago decimal(8,2) not null, 
bandeiras varchar(20),
forama_pagamento enum('pix','Dinheiro','Crédito','débito','Alimentação','Refeição'),
data_hora datetime default current_timestamp,
troco decimal(5,2),
vendas int not null
);

CREATE TABLE lotes(
id_lotes int auto_increment primary key not null,
produtos int not null,
data_fabricacao date not null,
data_validade date not null
);

/*
Vamos criar os relacionamentos entre as tabelas.alter
Começamos com a tabela estoque, que faz relação com
a tabela de lotes. Os dados são trocados entre os
campos lotes(tabela estoque) e id_lotes(tabela lotes).

Alteramos a estrutura da tabela estoque para adicionar
uma chave estrangeira e, também uma restrição com um
nome para identificar o relacionamento.
O comando add constraint indica a adiçaão da restrição
do relacionamento seguido pelo nome da restrição.
Veja que foi adotado o padão fk-> para indicar
chave estrangeira e pk-> para indicar chave primária
o comando Foreign key diz qual o campo é chave estrangeira
e o comando references indica qual é tabela e o campo
que é chave primária
*/



ALTER TABLE estoques
ADD CONSTRAINT `fk_estoques_pk_lotes`
FOREIGN KEY estoques(`lotes`)
REFERENCES lotes(`id_lotes`);

/*Esse comando SQL altera a tabela vendas para adicionar uma chave estrangeira (FOREIGN KEY) chamada fk_vendas_pk_clientes, que faz referência ao campo id_clientes da tabela clientes.

👉 Resumo:
O comando ALTER TABLE adiciona uma restrição de integridade referencial, ligando a coluna clientes da tabela vendas à coluna id_clientes da tabela clientes, garantindo que só sejam inseridos valores existentes como referência.
*/


ALTER TABLE vendas
ADD CONSTRAINT `fk_vendas_pk_clientes`
FOREIGN KEY vendas(`clientes`)
REFERENCES clientes(`id_clientes`);


 
