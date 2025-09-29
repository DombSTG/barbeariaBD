# Projeto de Banco de Dados: Sistema de Agendamento para Barbearia

Este repositório contém todo o desenvolvimento do banco de dados para o Projeto Interdisciplinar do 1º Semestre de Ciências da Computação e ADS. O objetivo é criar uma estrutura de dados robusta para gerenciar clientes, serviços, funcionários e agendamentos de uma barbearia.

## Modelo Entidade-Relacionamento (MER)

![DERcert](https://github.com/user-attachments/assets/0ab6ef5a-82dc-46d9-9377-43829f46091e)

## Descrição das Tabelas

**Clientes**: Armazena os dados cadastrais dos clientes da barbearia, como nome, email e telefone.

**Servicos**: Contém a lista de serviços oferecidos, com sua descrição, duração em minutos e preço.

**Funcionarios**: Mantém o registro dos funcionários, seus contatos e especialidades.

**Agendamento**: É a tabela central que conecta tudo, registrando um serviço agendado para um cliente com um funcionário específico em uma data e hora.

## Como Utilizar

Para recriar este banco de dados em um ambiente local, siga os passos:

1. Certifique-se de ter o PostgreSQL instalado.
2. Crie um novo banco de dados (ex: 'barbearia_db').
3. Execute o script contido em 'schema.sql' para criar toda a estrutura de tabelas e relacionamentos.
4. (Opcional) Execute o script 'seeds.sql' para popular o banco com dados de exemplo.
