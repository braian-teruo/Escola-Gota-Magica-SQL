  CREATE TABLE turma (
  idTurma int NOT NULL,
  Turno varchar(45) NOT NULL,
  Horario_aula varchar(45) NOT NULL,
  Carga_horaria varchar(45) NOT NULL,
  Ensalamento varchar(45) NOT NULL,
  Data_aula varchar(45) NOT NULL,
  PRIMARY KEY (idTurma)
) ;

CREATE TABLE contrato (
  cod_contrato int NOT NULL,
  data_inicio varchar(45) NOT NULL,
  data_fim varchar(45) NOT NULL,
  valor float NOT NULL,
  PRIMARY KEY (cod_contrato)
);

CREATE TABLE coordenacao (
  idCoordenacao int NOT NULL,
  coordenador varchar(70) NOT NULL,
  contato int DEFAULT NULL,
  PRIMARY KEY (idCoordenacao)
) ;

CREATE TABLE responsavel (
  CPF int NOT NULL,
  nome varchar(70) NOT NULL,
  endereco varchar(125) NOT NULL,
  contato1 int NOT NULL,
  contato2 int NOT NULL,
  Coordenacao_idCoordenacao int NOT NULL,
  PRIMARY KEY (CPF),
  FOREIGN KEY (Coordenacao_idCoordenacao) REFERENCES coordenacao (idCoordenacao)
) ;

CREATE TABLE status_pag (
  idStatus int NOT NULL,
  pendente varchar(45) NOT NULL,
  concluido varchar(45) NOT NULL,
  data_stats varchar(45) NOT NULL,
  PRIMARY KEY (idStatus)
) ;

CREATE TABLE folha_pagamento (
  idFolha int NOT NULL,
  forma_pag varchar(45) NOT NULL,
  data_pag varchar(45) NOT NULL,
  valor float NOT NULL,
  entrada float NOT NULL,
  saida float NOT NULL,
  Status_pag_idStatus int NOT NULL,
  Coordenacao_idCoordenacao int NOT NULL,
  PRIMARY KEY (idFolha),
  FOREIGN KEY (Coordenacao_idCoordenacao) REFERENCES coordenacao (idCoordenacao),
  FOREIGN KEY (Status_pag_idStatus) REFERENCES status_pag (idStatus)
) ;

CREATE TABLE contrato_has_folha_pagamento (
  Contrato_cod_contrato int NOT NULL,
  Folha_pagamento_idFolha int NOT NULL,
  PRIMARY KEY (Contrato_cod_contrato,Folha_pagamento_idFolha),
  FOREIGN KEY (Contrato_cod_contrato) REFERENCES contrato (cod_contrato),
  FOREIGN KEY (Folha_pagamento_idFolha) REFERENCES folha_pagamento (idFolha)
) ;

CREATE TABLE aluno (
  idAluno int NOT NULL,
  nome varchar(70) NOT NULL,
  data_nascimento date NOT NULL,
  Endereco varchar(125) NOT NULL,
  Observacao varchar(125) NOT NULL,
  Turma_idTurma int NOT NULL,
  Responsavel_CPF int NOT NULL,
  Contrato_cod_matricula int NOT NULL,
  PRIMARY KEY (idAluno),
  FOREIGN KEY (Contrato_cod_matricula) REFERENCES contrato (cod_contrato),
  FOREIGN KEY (Responsavel_CPF) REFERENCES responsavel (CPF),
  FOREIGN KEY (Turma_idTurma) REFERENCES turma (idTurma)
) ;

  CREATE TABLE acompanhamento (
  idAcompanhamento int NOT NULL,
  status_acomp varchar(45) NOT NULL,
  desenvolvimento varchar(125) DEFAULT NULL,
  Aluno_idAluno int NOT NULL,
  PRIMARY KEY (idAcompanhamento),
  FOREIGN KEY (Aluno_idAluno) REFERENCES aluno (idAluno)
) ;

CREATE TABLE lista_presença (
  idLista int NOT NULL,
  Frequencia float NOT NULL,
  data_lista date NOT NULL,
  Turma_idTurma int NOT NULL,
  PRIMARY KEY (idLista),
  FOREIGN KEY (Turma_idTurma) REFERENCES turma (idTurma)
); 

CREATE TABLE acompanhamento_has_lista_presença (
  Acompanhamento_idAcompanhamento int NOT NULL,
  Lista_presença_idLista int NOT NULL,
  PRIMARY KEY (Acompanhamento_idAcompanhamento,Lista_presença_idLista),
  FOREIGN KEY (Acompanhamento_idAcompanhamento) REFERENCES acompanhamento (idAcompanhamento),
  FOREIGN KEY (Lista_presença_idLista) REFERENCES lista_presença (idLista)
) ;

CREATE TABLE funcionario (
  CPF int NOT NULL,
  funcao varchar(45) NOT NULL,
  nome varchar(70) NOT NULL,
  contato1 int NOT NULL,
  contato2 int DEFAULT NULL,
  Coordenacao_idCoordenacao int NOT NULL,
  PRIMARY KEY (CPF),
  FOREIGN KEY (Coordenacao_idCoordenacao) REFERENCES coordenacao (idCoordenacao)
) ;

CREATE TABLE turma_has_funcionario (
  Turma_idTurma int NOT NULL,
  Funcionario_CPF int NOT NULL,
  PRIMARY KEY (Turma_idTurma,Funcionario_CPF),
  FOREIGN KEY (Funcionario_CPF) REFERENCES funcionario (CPF),
  FOREIGN KEY (Turma_idTurma) REFERENCES turma (idTurma)
) ;









