-- SCRIPT PARA INSERÇÃO DE DADOS FICTÍCIOS

-- Inserindo 5 Clientes
-- Os IDs serão gerados automaticamente pelo SERIAL
INSERT INTO Clientes (Nome, Email, Telefone) VALUES
('Ana Silva', 'ana.silva@email.com', '(11) 98765-4321'),
('Bruno Costa', 'bruno.costa@email.com', '(21) 91234-5678'),
('Carlos Souza', 'carlos.souza@email.com', '(31) 95555-1212'),
('Daniela Lima', 'daniela.lima@email.com', '(41) 94444-3434'),
('Eduardo Pereira', 'eduardo.p@email.com', '(51) 93333-7878');

-- Inserindo 5 Serviços
-- Os IDs serão gerados automaticamente pelo SERIAL
INSERT INTO Servico (Descricao, Duracao_Minutos, Preco) VALUES
('Corte Masculino', 45, 50.00),
('Barba Terapia', 30, 35.00),
('Pezinho e Desenho', 15, 20.00),
('Hidratação Capilar', 60, 80.50),
('Sobrancelha Masculina', 20, 25.00);

-- Inserindo 5 Funcionários
-- Os IDs serão gerados automaticamente pelo SERIAL
INSERT INTO Funcionarios (Nome, Telefone, Especialidade) VALUES
('Fernando Rocha', '(11) 99999-0001', 'Barbeiro Especialista'),
('Gabriela Alves', '(11) 99999-0002', 'Cabeleireira e Esteticista'),
('Heitor Martins', '(11) 99999-0003', 'Barbeiro'),
('Isabela Santos', '(11) 99999-0004', 'Esteticista'),
('Jorge Mendes', '(11) 99999-0005', 'Barbeiro');

-- Inserindo 6 Agendamentos
-- Agora usamos os IDs que sabemos que foram criados (de 1 a 5) para cada entidade
INSERT INTO Agendamento (Data_Atendimento, Id_Cliente, Id_Servico, Id_Func) VALUES
-- Ana (Cliente 1) com Fernando (Func 1) para um Corte (Serviço 1)
('2025-09-29 09:00:00', 1, 1, 1),
-- Bruno (Cliente 2) com Gabriela (Func 2) para uma Barba (Serviço 2)
('2025-09-29 10:30:00', 2, 2, 2),
-- Carlos (Cliente 3) com Fernando (Func 1) para um Pezinho (Serviço 3)
('2025-09-29 11:15:00', 3, 3, 1),
-- Daniela (Cliente 4) com Isabela (Func 4) para Sobrancelha (Serviço 5)
('2025-09-29 14:00:00', 4, 5, 4),
-- Eduardo (Cliente 5) com Jorge (Func 5) para um Corte (Serviço 1)
('2025-09-30 15:00:00', 5, 1, 5),
-- Ana (Cliente 1) novamente, agora com Gabriela (Func 2) para Hidratação (Serviço 4)
('2025-10-01 16:00:00', 1, 4, 2);