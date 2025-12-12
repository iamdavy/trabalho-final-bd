# Sistema de Clínica Veterinária - Banco de Dados Relacional

## Descrição do Projeto

Este projeto implementa um banco de dados relacional completo para gerenciamento de uma clínica veterinária. O sistema permite o controle de clientes, animais, veterinários, vacinas aplicadas e consultas realizadas, atendendo às necessidades operacionais de uma clínica veterinária real.

Este trabalho foi desenvolvido como **Trabalho Final da disciplina de Banco de Dados da Faculdade Princesa do Oeste**, demonstrando os conhecimentos adquiridos em modelagem relacional, SQL e implementação de sistemas de banco de dados.

O banco de dados foi projetado seguindo as melhores práticas de modelagem relacional, com integridade referencial, índices para otimização de consultas e dados realistas para demonstração.

## Estrutura do Banco de Dados

### Diagrama Lógico

O modelo relacional completo está documentado nas imagens:
- `img01.jpeg` - Modelo Entidade-Relacionamento (MER)
- `img02.jpeg` - Modelo Relacional detalhado

### Esquema de Tabelas

#### 1. **CLIENTE**
Armazena informações cadastrais dos clientes da clínica.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| `CPF` | CHAR(11) | Chave primária - CPF do cliente |
| `Nome` | VARCHAR(100) | Nome completo do cliente |
| `Rua` | VARCHAR(100) | Nome da rua do endereço |
| `Numero` | INT | Número do endereço |
| `Bairro` | VARCHAR(50) | Bairro do endereço |
| `Cidade` | VARCHAR(50) | Cidade do endereço |

#### 2. **TEL_CLIENTE**
Armazena os números de telefone dos clientes (atributo multivalorado).

| Campo | Tipo | Descrição |
|-------|------|-----------|
| `CPF_cliente` | CHAR(11) | Chave primária parcial e estrangeira para CLIENTE |
| `Numero_telefone` | VARCHAR(15) | Chave primária parcial - Número de telefone |

**Relacionamento:** Um cliente pode ter múltiplos telefones (1:N).

#### 3. **VETERINARIO**
Armazena informações dos veterinários cadastrados na clínica.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| `CRMV` | VARCHAR(10) | Chave primária - Registro do Conselho Regional |
| `Nome` | VARCHAR(100) | Nome completo do veterinário |
| `Data_admissao` | DATE | Data de admissão na clínica |

#### 4. **ANIMAL**
Armazena informações dos animais atendidos na clínica.

| Campo | Tipo | Descrição |
|-------|------|-----------|
| `Codigo` | INT | Chave primária - Código único do animal |
| `Nome` | VARCHAR(50) | Nome do animal |
| `Data_nascimento` | DATE | Data de nascimento (pode ser NULL) |
| `Tamanho` | VARCHAR(20) | Tamanho do animal (Pequeno, Médio, Grande) |
| `Raca` | VARCHAR(30) | Raça do animal |
| `CPF_dono` | CHAR(11) | Chave estrangeira para CLIENTE |

**Relacionamento:** Um cliente pode ter múltiplos animais (1:N).

#### 5. **VACINA**
Armazena informações sobre vacinas aplicadas nos animais (entidade fraca).

| Campo | Tipo | Descrição |
|-------|------|-----------|
| `Codigo_animal` | INT | Chave primária parcial e estrangeira para ANIMAL |
| `Codigo_vacina` | INT | Chave primária parcial - Código da vacina |
| `Nome_imunizante` | VARCHAR(50) | Nome da vacina (ex: V8, V10, Antirrábica) |
| `Data_aplicacao` | DATE | Data de aplicação da vacina |

**Relacionamento:** Um animal pode receber múltiplas vacinas (1:N).

#### 6. **CONSULTA**
Armazena informações sobre consultas veterinárias realizadas (entidade fraca).

| Campo | Tipo | Descrição |
|-------|------|-----------|
| `Codigo_animal` | INT | Chave primária parcial e estrangeira para ANIMAL |
| `Data_hora` | TIMESTAMP | Chave primária parcial - Data e hora da consulta |
| `CRMV_veterinario` | VARCHAR(10) | Chave estrangeira para VETERINARIO |
| `Diagnostico` | VARCHAR(255) | Diagnóstico realizado |
| `Tratamento` | VARCHAR(255) | Tratamento prescrito |
| `Prescricao_remedio` | VARCHAR(100) | Remédio prescrito |
| `Prescricao_dosagem` | VARCHAR(50) | Dosagem do remédio |

**Relacionamento:** 
- Um animal pode ter múltiplas consultas (1:N)
- Um veterinário pode realizar múltiplas consultas (1:N)

### Índices Criados

Para otimização de consultas, foram criados os seguintes índices:

- `idx_animal_cpf_dono` - Índice na coluna `CPF_dono` da tabela `ANIMAL`
- `idx_consulta_crmv` - Índice na coluna `CRMV_veterinario` da tabela `CONSULTA`
- `idx_consulta_data` - Índice na coluna `Data_hora` da tabela `CONSULTA`
- `idx_vacina_data` - Índice na coluna `Data_aplicacao` da tabela `VACINA`

### Integridade Referencial

O banco implementa integridade referencial com as seguintes políticas:

- **ON DELETE CASCADE:** Quando um cliente é removido, seus telefones são removidos automaticamente. Quando um animal é removido, suas vacinas e consultas são removidas.
- **ON DELETE RESTRICT:** Impede a remoção de um cliente que possui animais cadastrados e impede a remoção de um veterinário que possui consultas registradas.
- **ON UPDATE CASCADE:** Atualizações em chaves primárias são propagadas para as chaves estrangeiras relacionadas.

## Instalação e Execução

### Pré-requisitos

- PostgreSQL 9.5+ instalado
- Acesso a um servidor de banco de dados com privilégios de criação de banco de dados e tabelas

### Passos para Execução

#### 1. Criar o Banco de Dados

```sql
CREATE DATABASE clinica_veterinaria;
\c clinica_veterinaria
```

#### 2. Executar o Script de Criação

Execute o script que cria todas as tabelas, chaves estrangeiras e índices:

```bash
psql -U seu_usuario -d clinica_veterinaria -f 01_criacao_banco.sql
```

Ou através do cliente psql:

```sql
\i 01_criacao_banco.sql
```

#### 3. Popular o Banco de Dados

Execute o script de povoamento com dados de exemplo:

```bash
psql -U seu_usuario -d clinica_veterinaria -f 02_povoamento.sql
```

Ou através do cliente psql:

```sql
\i 02_povoamento.sql
```

#### 4. Executar Consultas

As consultas podem ser executadas individualmente ou em lote:

```bash
psql -U seu_usuario -d clinica_veterinaria -f 03_consultas.sql
```

Ou execute cada consulta individualmente através do cliente psql.

## Consultas SQL Implementadas

O projeto contém **16 consultas SQL** que demonstram o uso de diversos recursos da linguagem SQL, atendendo aos requisitos do trabalho acadêmico.

### Resumo das Consultas

| # | Descrição | Recursos SQL Utilizados |
|---|-----------|------------------------|
| 1 | Veterinários com mais de 10 consultas | COUNT, GROUP BY, HAVING, INNER JOIN |
| 2 | Animais com mais consultas que TODOS da mesma raça | ALL, COUNT, GROUP BY, HAVING, consulta aninhada |
| 3 | Animais com consultas mas sem vacinas | EXISTS, NOT EXISTS, COUNT, GROUP BY |
| 4 | Animais que nunca receberam vacina | NOT EXISTS, consulta aninhada, INNER JOIN |
| 5 | Média de consultas por veterinário | AVG, COUNT, GROUP BY, LEFT JOIN |
| 6 | Clientes com animais de raças específicas | IN, INNER JOIN |
| 7 | Clientes com telefones e animais | GROUP_CONCAT, COUNT, GROUP BY, LEFT JOIN |
| 8 | Veterinários e raças específicas | IN, COUNT, GROUP BY, INNER JOIN múltiplo |
| 9 | Clientes com seus animais | INNER JOIN |
| 10 | Contagem de animais por cliente | COUNT, GROUP BY, LEFT JOIN |
| 11 | Animais com vacinas aplicadas | LEFT JOIN |
| 12 | Consultas do último ano | INNER JOIN múltiplo, função de data |
| 13 | Animais com vacinas obrigatórias | COUNT, GROUP BY, HAVING |
| 14 | Top 10 animais com mais consultas | COUNT, GROUP BY, ORDER BY, LIMIT |
| 15 | Vacinas por mês/ano | COUNT, GROUP BY, função de data |
| 16 | Veterinários por experiência | COUNT, GROUP BY, função de data, ORDER BY |

### Detalhamento das Consultas Prioritárias

#### Consulta 1: Veterinários que realizaram mais de 10 consultas
**Recursos:** Função agregada (COUNT), GROUP BY, HAVING, INNER JOIN

Identifica os veterinários mais ativos da clínica, mostrando apenas aqueles que realizaram mais de 10 consultas.

**Resultado esperado:** CRMV, nome do veterinário e total de consultas, ordenado por total decrescente.

---

#### Consulta 2: Animais com mais consultas que TODOS os outros da mesma raça
**Recursos:** ALL, consulta aninhada, COUNT, GROUP BY, HAVING

Identifica os animais líderes em número de consultas dentro de cada raça, utilizando o operador `ALL` para comparação.

**Resultado esperado:** Código, nome, raça e total de consultas dos animais que têm o maior número de consultas em sua respectiva raça.

---

#### Consulta 3: Animais com consultas mas sem vacinas registradas
**Recursos:** EXISTS, NOT EXISTS, COUNT, GROUP BY

Identifica animais que já foram consultados mas nunca receberam vacinas, útil para controle de vacinação.

**Resultado esperado:** Código, nome, raça e total de consultas dos animais sem registro de vacinação.

---

#### Consulta 4: Animais que nunca receberam vacina
**Recursos:** NOT EXISTS, consulta aninhada, INNER JOIN

Lista todos os animais que nunca receberam nenhuma vacina, incluindo informações do dono.

**Resultado esperado:** Código, nome, raça e nome do dono dos animais sem vacinas.

---

#### Consulta 5: Média de consultas por veterinário
**Recursos:** AVG, COUNT, GROUP BY, LEFT JOIN

Calcula estatísticas sobre a atividade de cada veterinário, incluindo média de dias trabalhados.

**Resultado esperado:** CRMV, nome, total de consultas e dias trabalhados na clínica.

---

#### Consulta 6: Clientes com animais de raças específicas
**Recursos:** IN, INNER JOIN

Encontra clientes que possuem animais das raças mais populares: Labrador, Golden Retriever, Bulldog, Pastor Alemão ou Yorkshire.

**Resultado esperado:** CPF, nome do cliente, cidade e raça do animal.

---

#### Consulta 7: Clientes com telefones cadastrados e seus animais
**Recursos:** GROUP_CONCAT, COUNT, GROUP BY, LEFT JOIN múltiplo

Lista todos os clientes com seus telefones agrupados e contagem de animais, útil para relatórios de contato.

**Resultado esperado:** CPF, nome, telefones concatenados e total de animais por cliente.

---

#### Consulta 8: Veterinários que realizaram consultas em animais de raças específicas
**Recursos:** IN, COUNT, GROUP BY, INNER JOIN múltiplo

Mostra quais veterinários atendem animais das raças mais comuns e quantas consultas realizaram por raça.

**Resultado esperado:** CRMV, nome do veterinário, raça e quantidade de consultas realizadas nessa raça.

---

### Consultas Adicionais

As consultas 9 a 16 complementam o conjunto, demonstrando outros recursos SQL como:
- LEFT JOIN para incluir registros sem correspondência
- Funções de data (DATE_SUB, DATE_FORMAT, DATEDIFF)
- ORDER BY com LIMIT para rankings
- GROUP BY com funções de agregação
- Consultas com múltiplas tabelas relacionadas

## Estatísticas do Banco de Dados

O banco de dados foi populado com dados realistas e variados:

- **Clientes:** 105 registros
- **Telefones:** 105 registros (1 telefone por cliente)
- **Veterinários:** 105 registros
- **Animais:** 106 registros
- **Vacinas:** 113 registros (múltiplas vacinas por animal)
- **Consultas:** 108+ registros (múltiplas consultas por animal)

### Características dos Dados

- Nomes brasileiros realistas
- Datas com intervalos plausíveis (2015-2024)
- Endereços variados na cidade de São Paulo
- Raças de animais diversas
- Diagnósticos e tratamentos variados
- Valores NULL quando aplicável para simular dados reais

## Recursos SQL Demonstrados

Todas as consultas implementadas atendem aos requisitos técnicos:

### Requisitos Atendidos

- **Múltiplas relações:** Todas as 16 consultas envolvem múltiplas tabelas
- **Funções agregadas:** COUNT, AVG, SUM, MAX, MIN
- **Consultas aninhadas:** Subconsultas correlacionadas e não correlacionadas
- **GROUP BY:** Agrupamento de resultados em todas as consultas agregadas
- **HAVING:** Filtragem de grupos (consultas 1, 2, 13)
- **ALL/SOME/ANY:** Uso de ALL na consulta 2
- **EXISTS:** Consultas 3 e 4 utilizam EXISTS e NOT EXISTS
- **IN:** Consultas 6 e 8 utilizam o operador IN
- **JOINs:** INNER JOIN, LEFT JOIN em diferentes combinações

### Tipos de JOIN Utilizados

- **INNER JOIN:** Para relacionamentos obrigatórios
- **LEFT JOIN:** Para incluir registros sem correspondência (ex: animais sem vacinas)

## Estrutura de Arquivos

```
trabalho-final/
│
├── 01_criacao_banco.sql      # Script de criação do esquema
├── 02_povoamento.sql          # Script de inserção de dados
├── 03_consultas.sql           # Consultas SQL implementadas
├── README.md                   # Este arquivo
├── parte1.png                  # Diagrama MER
├── parte2.png                  # Modelo Relacional
└── parte3.png                  # Justificativas do projeto
```

## Tecnologias Utilizadas

- **SGBD:** PostgreSQL 9.5+
- **Linguagem:** SQL (DDL e DML)
- **Modelagem:** Modelo Relacional

## Observações Importantes

1. **Dados de Teste:** Os dados inseridos são fictícios e foram criados apenas para demonstração do sistema.

2. **Compatibilidade:** Os scripts foram desenvolvidos para PostgreSQL 9.5+. Utilizam funções específicas do PostgreSQL como `STRING_AGG()`, `TO_CHAR()`, `CURRENT_DATE` e `INTERVAL`. Para outros SGBDs, serão necessários ajustes de sintaxe.

3. **Performance:** Os índices criados otimizam as consultas mais frequentes. Para ambientes de produção, considere análise adicional de performance.

4. **Integridade:** O banco implementa integridade referencial completa, garantindo consistência dos dados.

## Autores

- Francisco Davy Silva Ferreira
- Kauan Moreira Petro

## Licença

Este projeto foi desenvolvido para fins acadêmicos como parte da disciplina de Banco de Dados da **Faculdade Princesa do Oeste**.

---

**Desenvolvido com dedicação e atenção aos detalhes técnicos**
