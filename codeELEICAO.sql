

CREATE TABLE Eleicao 
( 
 id_eleicao INT PRIMARY KEY,  
 ano_eleicao INT,  
 descricao_eleicao VARCHAR  
); 

CREATE TABLE Cargo 
( 
 id_cargo INT PRIMARY KEY,  
 nome_cargo VARCHAR,  
 nivel_cargo VARCHAR
); 

CREATE TABLE Partido 
( 
 id_partido INT PRIMARY KEY,  
 nome_partido VARCHAR,  
 sigla_partido VARCHAR
); 

CREATE TABLE Candidato 
( 
 id_candidato INT PRIMARY KEY,  
 nome_candidato VARCHAR,  
 id_partido INT
); 

CREATE TABLE Candidatura 
( 
 id_candidatura INT PRIMARY KEY,  
 numero_candidato INT,  
 id_candidato INT,  
 id_eleicao INT,  
 id_cargo INT 
); 

CREATE TABLE Voto 
( 
 id_voto INT PRIMARY KEY,  
 Tipo_voto VARCHAR,  
 id_candidatura INT,  
 id_urna INT,  
 titulo_eleitor INT 
); 

CREATE TABLE Eleitor 
( 
 titulo_eleitor INT PRIMARY KEY,  
 nome_eleitor VARCHAR,  
 data_nascimento DATE,  
 id_secao INT
); 

CREATE TABLE Urna 
( 
 id_urna INT PRIMARY KEY,  
 numero_urna INT,  
 id_secao INT  
); 

CREATE TABLE secao_eleitoral 
( 
 id_secao INT PRIMARY KEY,  
 numero_secao INT,  
 situacao_secao VARCHAR,  
 id_zona INT
); 

CREATE TABLE Mesario 
( 
 id_mesario INT PRIMARY KEY,  
 nome_mesario VARCHAR,  
 funcao_mesario VARCHAR,  
 id_secao INT
); 

CREATE TABLE Boletim_Urna 
( 
 id_boletim INT PRIMARY KEY,  
 data_emissao DATE,  
 id_urna INT,  
 id_eleicao INT
); 

ALTER TABLE Candidato ADD FOREIGN KEY(id_partido) REFERENCES Partido (id_partido)
ALTER TABLE Candidatura ADD FOREIGN KEY(id_candidato) REFERENCES Candidato (id_candidato)
ALTER TABLE Candidatura ADD FOREIGN KEY(id_eleicao) REFERENCES Eleicao (id_eleicao)
ALTER TABLE Candidatura ADD FOREIGN KEY(id_cargo) REFERENCES Cargo (id_cargo)
ALTER TABLE Voto ADD FOREIGN KEY(id_candidatura) REFERENCES Candidatura (id_candidatura)
ALTER TABLE Voto ADD FOREIGN KEY(titulo_eleitor) REFERENCES Eleitor (titulo_eleitor)
ALTER TABLE Eleitor ADD FOREIGN KEY(id_secao) REFERENCES secao_eleitoral (id_secao)
ALTER TABLE Urna ADD FOREIGN KEY(id_secao) REFERENCES secao_eleitoral (id_secao)
ALTER TABLE Mesario ADD FOREIGN KEY(id_secao) REFERENCES secao_eleitoral (id_secao)
ALTER TABLE Boletim_Urna ADD FOREIGN KEY(id_urna) REFERENCES Urna (id_urna)
ALTER TABLE Boletim_Urna ADD FOREIGN KEY(id_eleicao) REFERENCES Eleicao (id_eleicao)

ALTER TABLE Candidatura ADD FOREIGN KEY(id_cargo) REFERENCES Cargo(id_cargo)

ALTER TABLE Candidatura ADD FOREIGN KEY(id_eleicao) REFERENCES Eleicao(id_eleicao)

ALTER TABLE Voto ADD FOREIGN KEY(id_candidatura) REFERENCES Candidatura(id_candidatura)

ALTER TABLE Voto ADD FOREIGN KEY(id_urna) REFERENCES Urna(id_urna)

ALTER TABLE Eleitor ADD FOREIGN KEY(id_secao) REFERENCES secaoeleitoral(id_secao)

ALTER TABLE Urna ADD FOREIGN KEY(id_secao) REFERENCES secaoeleitoral (id_secao)

ALTER TABLE Candidatura
DROP CONSTRAINT candidatura_id_cargo_fkey1;

ALTER TABLE Candidatura
DROP CONSTRAINT candidatura_id_eleicao_fkey1;

ALTER TABLE Voto
DROP CONSTRAINT voto_id_candidatura_fkey1;

ALTER TABLE Urna ADD FOREIGN KEY(id_urna) REFERENCES Voto(id_urna)

									/*schema é uma estrutura que organiza  
									os objetos dentro de um banco de dados, 
									como tabelas, funções e visualizações. */
									--É COMO SE FOSSE UM PACKAGE EM JAVA

SELECT table_name, column_name, constraint_name
	FROM information_schema.key_column_usage
		WHERE table_schema = 'public'
			ORDER BY table_name, column_name;
-- consulta de nomes, pk, fk 


SELECT table_name
	FROM information_schema.tables
		WHERE table_schema = 'public'
			AND table_type = 'BASE TABLE'
				ORDER BY table_name; 
--consulta do nome das tabelas existentes 

