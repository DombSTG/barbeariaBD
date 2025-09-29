CREATE TABLE Clientes (
	Id_Cliente SERIAL PRIMARY KEY,
	Nome TEXT NOT NULL,
	Email TEXT UNIQUE NOT NULL,
	Telefone TEXT NOT NULL
);

CREATE TABLE Servico (
	Id_Servico SERIAL PRIMARY KEY,
	Descricao TEXT NOT NULL,
	Duracao_Minutos INTEGER NOT NULL CHECK (Duracao_Minutos > 0),
	Preco DECIMAL(10, 2) NOT NULL CHECK (Preco > 0)
);

CREATE TABLE Funcionarios (
	Id_Func SERIAL PRIMARY KEY,
	Nome TEXT NOT NULL,
	Telefone TEXT,
	Especialidade TEXT
);

CREATE TABLE Agendamento (
	Id_Agendamento SERIAL PRIMARY KEY,
	Data_Atendimento TIMESTAMP NOT NULL,
	
	Id_Servico INTEGER NOT NULL,
	Id_Func INTEGER NOT NULL,
	Id_Cliente INTEGER NOT NULL,

	FOREIGN KEY (Id_Servico) REFERENCES Servico (Id_Servico),
	FOREIGN KEY (Id_Func) REFERENCES Funcionarios (Id_Func),
	FOREIGN KEY (Id_Cliente) REFERENCES Clientes (Id_Cliente),

	UNIQUE (Id_Cliente, Id_Func, Data_Atendimento)
);