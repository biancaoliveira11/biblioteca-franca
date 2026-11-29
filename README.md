# Sistema de Gerenciamento de Biblioteca Municipal

Projeto Final – 2º Bimestre
Disciplina: Modelagem de Banco de Dados

## 1. Cenário

### 1.1. Descrição da instituição

O projeto será inspirado na Biblioteca Municipal de Franca, no interior de São Paulo, porém será apresentado em um cenário fictício. Trata-se de uma instituição pública de uso da comunidade, que promove o acesso à leitura, à informação, à cultura e ao conhecimento para a população de Franca.

### 1.2. Problema identificado

A biblioteca enfrenta certas dificuldades em relação ao gerenciamento e à organização do seu acervo:

- Livros que não são encontrados durante a pesquisa no sistema;
- Falta de informações sobre os leitores que pegaram exemplares emprestados e não realizaram a devolução;
- Dificuldade em identificar a quantidade de exemplares disponíveis de cada livro do acervo;
- Dificuldade de acesso ao catálogo on-line de livros, fazendo com que a comunidade precise comparecer presencialmente para verificar os livros disponíveis;
- Dificuldade na localização de livros armazenados em prateleiras incorretas;
- Falta de controle sobre a entrada e a saída dos livros do acervo.

### 1.3. Objetivo do sistema

O projeto tem como objetivo desenvolver um banco de dados relacional para auxiliar no gerenciamento do acervo da Biblioteca Municipal de Franca, facilitando o trabalho dos bibliotecários e demais funcionários, além de beneficiar os leitores e a comunidade que participa das atividades da biblioteca.

**O sistema deverá permitir:**

- Cadastro de novos livros e exemplares;
- Cadastro de leitores;
- Controle de empréstimos e devoluções;
- Consulta de livros pelos bibliotecários e leitores;
- Identificação da disponibilidade e localização dos exemplares;
- Controle da quantidade de exemplares de cada obra;
- Identificação dos leitores com empréstimos pendentes;
- Registro da retirada definitiva de exemplares do acervo.


### 1.4. Entidades e atributos
O sistema será composto por seis entidades principais, responsáveis pelo armazenamento das informações necessárias para o gerenciamento da biblioteca.

#### Livro

- id_livro (chave primária);
- titulo;
- ano_publicacao;
- genero;
- quantidade_exemplares (atributo derivado).

#### Autor

- id_autor (chave primária);
- nome;
- nacionalidade.

#### Leitor

- id_leitor (chave primária);
- nome;
- cpf;
- data_nascimento;
- endereco (atributo composto por rua, número, bairro, cidade e CEP);
- telefone (atributo multivalorado);
- email;
- idade (atributo derivado).

#### Carteirinha

- id_carteirinha (chave primária);
- data_emissao;
- data_validade;
- situacao.

#### Empréstimo

- id_emprestimo (chave primária);
- data_emprestimo;
- data_prevista_devolucao;
- data_devolucao;
- quantidade_renovacoes;
- dias_atraso (atributo derivado).

#### Exemplar

- id_exemplar (chave primária);
- numero_exemplar;
- edicao;
- estante;
- prateleira;
- estado_conservacao;
- situacao;
- data_aquisicao.

#### Classificação dos atributos

| Tipo de atributo | Exemplo |
|---|---|
| Simples | Título do livro |
| Composto | Endereço do leitor |
| Multivalorado | Telefone do leitor |
| Derivado | Idade do leitor |
| Chave primária | ID do leitor |

### 1.5. Regras de negócio e relacionamentos

#### Regras de negócio

- Cada leitor poderá possuir no máximo dois empréstimos ativos simultaneamente, referentes a livros diferentes.
- Cada registro de empréstimo será referente a apenas um exemplar.
- O prazo inicial para devolução será de 30 dias.
- Será permitida apenas uma renovação por empréstimo, acrescentando 15 dias ao prazo de devolução.
- Leitores com empréstimos atrasados não poderão realizar novos empréstimos.
- Cada leitor deverá possuir uma única carteirinha.
- A carteirinha terá validade de dois anos.
- Cada livro será classificado em um único gênero literário.
- Cada livro deverá possuir pelo menos um exemplar cadastrado.
- Edições diferentes de uma mesma obra serão cadastradas como exemplares distintos do mesmo livro.
- Cada livro deverá possuir pelo menos um autor identificado.
- Cada autor cadastrado deverá estar associado a pelo menos um livro.
- Um exemplar não poderá estar emprestado para dois leitores simultaneamente.
- Exemplares perdidos, danificados ou retirados definitivamente do acervo terão sua situação atualizada, preservando o histórico.
- Novos exemplares recebidos pela biblioteca deverão possuir registros próprios.

#### Relacionamentos

| Entidades | Relacionamento | Cardinalidades |
|---|---|---|
| Leitor e Empréstimo | Realiza | 1:N |
| Livro e Exemplar | Possui | 1:N |
| Exemplar e Empréstimo | Participa | 1:N |
| Autor e Livro | Escreve | N:N |
| Leitor e Carteirinha | Possui | 1:1 |

## 2. Modelagem Conceitual

O modelo conceitual foi desenvolvido utilizando a ferramenta
Draw.io, seguindo a notação de Chen.

O Diagrama Entidade-Relacionamento (DER) apresenta as seis
entidades principais do sistema, seus atributos, relacionamentos
e respectivas cardinalidades.

O modelo contempla atributos simples, compostos, multivalorados,
derivados e identificadores, além dos relacionamentos
1:1, 1:N e N:N.

### 2.1. Diagrama Entidade-Relacionamento (DER)

![Modelo Conceitual](diagramas/modelo-conceitual-biblioteca.drawio%20%282%29.png)

Em desenvolvimento.

## 3. Modelagem Lógica

O modelo lógico foi desenvolvido a partir do modelo conceitual, transformando as entidades em tabelas relacionais, com a definição dos atributos, tipos de dados, chaves primárias, chaves estrangeiras e cardinalidades.

O modelo é composto por oito tabelas: autor, livro, exemplar, leitor, carteirinha, emprestimo, livro_autor e telefone_leitor.

A tabela livro_autor foi criada para representar o relacionamento muitos-para-muitos entre livros e autores, enquanto a tabela telefone_leitor foi criada para armazenar os múltiplos telefones dos leitores.

![Modelo Lógico da Biblioteca](diagramas/modelo-logico-biblioteca.drawio%20%282%29.png) 



## 4. Modelagem Física

A implementação do banco de dados foi realizada utilizando o PostgreSQL, por meio da plataforma Supabase.

O banco de dados é composto por oito tabelas:

- autor
- livro
- leitor
- exemplar
- carteirinha
- emprestimo
- livro_autor
- telefone_leitor

### 4.1. Implementação

Foram implementados os seguintes recursos:

- Chaves primárias (PRIMARY KEY);
- Chaves estrangeiras (FOREIGN KEY);
- Restrições de unicidade (UNIQUE);
- Restrições de validação (CHECK);
- Identificadores automáticos (IDENTITY);
- Índice único parcial;
- Funções em PL/pgSQL;
- Triggers;
- Segurança em nível de linha (RLS).

### 4.2. Regras de negócio implementadas

- Limite de dois empréstimos ativos por leitor;
- Bloqueio de novos empréstimos para leitores com empréstimos atrasados;
- Prazo de devolução de 30 dias;
- Uma renovação de 15 dias por empréstimo;
- Validade da carteirinha de dois anos;
- Impedimento de empréstimos simultâneos do mesmo exemplar;
- Impedimento de empréstimos simultâneos de exemplares do mesmo livro para um leitor;
- CPF único por leitor;
- Uma carteirinha por leitor;
- Data de devolução igual ou posterior à data do empréstimo.

### 4.3. Script SQL

O script de criação do banco de dados está disponível no link abaixo:

[Script da Modelagem Física](scripts/01_modelagem_fisica.sql)

### 4.4. Evidências da implementação

#### Estrutura do banco de dados no Supabase

![Estrutura do banco](prints/estrutura-banco-supabase.png)

#### Verificação das tabelas

![Verificação das tabelas](prints/verificacao-tabelas.png)

#### Verificação das chaves

![Verificação das chaves](prints/verificacao-chaves.png)

#### Verificação das restrições

![Verificação das restrições](prints/verificacao-restricoes.png)

#### Verificação dos triggers

![Verificação dos triggers](prints/verificacao-triggers.png)



## 5. Dados

Para realizar os testes e simular o funcionamento da biblioteca municipal, foram inseridos dados fictícios no banco de dados utilizando comandos SQL e a função `generate_series()` do PostgreSQL.

Foram inseridos 500 registros em cada uma das oito tabelas, totalizando 4.000 registros.

### Quantidade de registros por tabela

| Tabela | Quantidade |
|---|---:|
| autor | 500 |
| livro | 500 |
| leitor | 500 |
| exemplar | 500 |
| carteirinha | 500 |
| emprestimo | 500 |
| livro_autor | 500 |
| telefone_leitor | 500 |
| **Total** | **4.000** |

### Situação dos empréstimos

Para simular diferentes situações do cotidiano da biblioteca, foram gerados empréstimos devolvidos, ativos, atrasados e renovados.

| Situação | Quantidade |
|---|---:|
| Total de empréstimos | 500 |
| Devolvidos | 334 |
| Dentro do prazo | 137 |
| Atrasados | 29 |
| Renovados | 19 |

Os empréstimos renovados fazem parte do total de empréstimos, não sendo registros adicionais.

Todos os dados utilizados são fictícios e destinados exclusivamente a fins acadêmicos.

### Script SQL

[Script de inserção e verificação dos dados](scripts/02_insercao_dados.sql)

### Evidências da inserção dos dados

#### Verificação da quantidade de registros

A consulta realizada no Supabase confirmou a existência de 500 registros em cada uma das oito tabelas, totalizando 4.000 registros.

![Verificação da quantidade de registros](prints/verificacao-quantidade-registros.png)

#### Verificação da situação dos empréstimos

A consulta confirmou a existência de empréstimos devolvidos, dentro do prazo, atrasados e renovados, permitindo simular diferentes situações do cotidiano da biblioteca.

![Verificação da situação dos empréstimos](prints/verificacao-situacao-emprestimos.png)


## 6. CRUD

As operações CRUD foram implementadas e testadas no
PostgreSQL, por meio do SQL Editor do Supabase.

Para demonstrar as quatro operações, foi utilizada
a tabela `telefone_leitor`, simulando o cadastro,
a consulta, a atualização e a exclusão de um
telefone adicional de um leitor.

### 6.1. Create (INSERT)

Foi cadastrado um novo telefone para o leitor
de ID 1, gerando o registro de ID 501.

![Operação Create](prints/crud-create.png)

### 6.2. Read (SELECT)

Foi realizada uma consulta para localizar e
visualizar o telefone cadastrado.

![Operação Read](prints/crud-read.png)

### 6.3. Update (UPDATE)

O número de telefone do registro 501 foi
atualizado de (00) 00000-9999 para
(00) 00000-8888.

![Operação Update](prints/crud-update.png)

### 6.4. Delete (DELETE)

O telefone adicional utilizado durante o teste
foi excluído do banco de dados.

![Operação Delete](prints/crud-delete.png)

### 6.5. Verificação após a exclusão

Após a exclusão, foi realizada uma consulta
para confirmar que o registro 501 não existia
mais na tabela.

O resultado confirmou que a tabela permaneceu
com 500 registros, atendendo à quantidade
mínima exigida pelo projeto.

![Verificação da exclusão](prints/crud-verificacao-exclusao.png)

### Script SQL

[Script completo das operações CRUD](scripts/03_crud.sql)

## 7. Relatórios

Foram desenvolvidos dez relatórios utilizando consultas SQL no PostgreSQL, executadas no ambiente Supabase.

As consultas utilizam comandos SELECT, WHERE, ORDER BY e JOIN, além de funções de agregação, como COUNT, GROUP BY e FILTER, quando necessário.

O objetivo dos relatórios é auxiliar os bibliotecários na tomada de decisões, no gerenciamento do acervo e no acompanhamento dos empréstimos e leitores.

### 7.1. Catálogo de livros e autores

Apresenta os livros cadastrados, seus respectivos autores, gêneros e anos de publicação, organizados por título.

![Relatório 01](prints/relatorio-01-catalogo-livros-autores.png)

### 7.2. Livros disponíveis

Apresenta os exemplares disponíveis para empréstimo, incluindo título, gênero, estante e prateleira, facilitando sua localização no acervo.

![Relatório 02](prints/relatorio-02-livros-disponiveis.png)

### 7.3. Empréstimos atrasados

Identifica os empréstimos que ultrapassaram o prazo de devolução, apresentando o leitor, o livro, as datas e a quantidade de dias de atraso.

Na execução realizada, foram identificados 29 empréstimos atrasados.

![Relatório 03](prints/relatorio-03-emprestimos-atrasados.png)

### 7.4. Empréstimos dentro do prazo

Apresenta os empréstimos ativos que ainda estão dentro do prazo de devolução, informando a quantidade de dias restantes.

![Relatório 04](prints/relatorio-04-emprestimos-dentro-do-prazo.png)

### 7.5. Empréstimos renovados

Identifica os empréstimos que receberam uma renovação de 15 dias, totalizando um prazo de 45 dias.

Na execução realizada, foram identificados 19 empréstimos renovados.

![Relatório 05](prints/relatorio-05-emprestimos-renovados.png)

### 7.6. Empréstimos devolvidos

Apresenta o histórico dos empréstimos finalizados, incluindo a data efetiva de devolução e a quantidade de dias de utilização do exemplar.

![Relatório 06](prints/relatorio-06-emprestimos-devolvidos.png)

### 7.7. Quantidade de exemplares por livro

Apresenta a quantidade total de exemplares cadastrados para cada livro e a quantidade disponível para empréstimo.

Esse relatório auxilia no controle do acervo e na identificação da disponibilidade dos títulos.

![Relatório 07](prints/relatorio-07-quantidade-exemplares.png)

### 7.8. Carteirinhas válidas

Apresenta as carteirinhas que ainda estão dentro do período de validade, incluindo os dados do leitor, as datas de emissão e vencimento e a quantidade de dias restantes.

![Relatório 08](prints/relatorio-08-carteirinhas-validas.png)

### 7.9. Empréstimos por gênero

Apresenta a quantidade de empréstimos agrupados por gênero literário, permitindo analisar a distribuição dos empréstimos entre os diferentes gêneros.

![Relatório 09](prints/relatorio-09-emprestimos-por-genero.png)

### 7.10. Leitores com empréstimos ativos

Apresenta os leitores que possuem empréstimos ativos, a quantidade de empréstimos em aberto e as vagas restantes em relação ao limite de dois empréstimos simultâneos.

A existência de vagas não elimina as demais restrições de empréstimo, como o bloqueio por atraso.

![Relatório 10](prints/relatorio-10-leitores-emprestimos-ativos.png)

### Script SQL dos relatórios

O arquivo abaixo contém as dez consultas SQL utilizadas para a geração dos relatórios.

[Acessar o script SQL dos relatórios](scripts/04_relatorios.sql)
