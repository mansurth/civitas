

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

CREATE TABLE Cidade 
(
	id_cidade INT PRIMARY KEY,
	nome_cidade VARCHAR,
	uf VARCHAR(2)
);

CREATE TABLE ZonaEleitoral 
(
	id_zona INT PRIMARY KEY, 
	numero_zona INT, 
	id_cidade INT
);

CREATE TABLE usuario
(
    id_usuario INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, -- cria id novo de usuario automaticamente, evita de cadastrar manualmente no java 
    nome_usuario VARCHAR(100) NOT NULL, -- campo nao pode ficar sem um valor 
    email VARCHAR(150) NOT NULL UNIQUE, --unique significa que o valor nao pode se repetir nessa coluna 
    senha_hash TEXT NOT NULL,
    foto_perfil_url TEXT,
    data_cadastro TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP, --DEFAULT: define um valor padrão caso nenhum seja informado.
														 --CURRENT_TIMESTAMP: obtém a data e o horário atuais.
														 
    ativo BOOLEAN DEFAULT TRUE --toda conta será criada como ativa, a menos que outro valor seja informado.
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

ALTER TABLE ZonaEleitoral ADD FOREIGN KEY(id_cidade) REFERENCES Cidade(id_cidade)

ALTER TABLE secaoeleitoral
ADD CONSTRAINT fk_secao_zona
FOREIGN KEY (id_zona)
REFERENCES zonaeleitoral (id_zona);


ALTER TABLE boletim_urna
ADD CONSTRAINT fk_boletim_urna
FOREIGN KEY (id_urna)
REFERENCES urna (id_urna);


ALTER TABLE boletim_urna
ADD CONSTRAINT fk_boletim_eleicao
FOREIGN KEY (id_eleicao)
REFERENCES eleicao (id_eleicao);

ALTER TABLE Candidatura DROP CONSTRAINT candidatura_id_cargo_fkey1;

ALTER TABLE Candidatura DROP CONSTRAINT candidatura_id_eleicao_fkey1;

ALTER TABLE Voto DROP CONSTRAINT candidatura_id_candida_fkey1;

ALTER TABLE eleicao ALTER COLUMN ano_eleicao TYPE INTEGER
USING EXTRACT(YEAR FROM ano_eleicao)::INTEGER;

ALTER TABLE usuario
ALTER COLUMN data_cadastro SET NOT NULL,
ALTER COLUMN ativo SET NOT NULL;

ALTER TABLE candidato
ALTER COLUMN nome_candidato TYPE VARCHAR(150),
ALTER COLUMN nome_candidato SET NOT NULL;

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

SELECT
    table_name AS tabela,
    STRING_AGG(
        column_name || ' (' || data_type || ')',', ' ORDER BY ordinal_position) AS estrutura
FROM information_schema.columns WHERE table_schema = 'public'
  AND table_name IN (
      'candidato',
      'candidatura',
      'cargo',
      'eleicao',
      'partido',
      'cidade',
      'zonaeleitoral',
      'secaoeleitoral'
  )
GROUP BY table_name
ORDER BY table_name;