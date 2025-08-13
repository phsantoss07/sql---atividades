CREATE TABLE Alunos(
	IdAluno INT PRIMARY KEY,
	Nome NVARCHAR(100) NULL,
	data_nascimento DATE
);

CREATE TABLE Notas (
	IdNota INT PRIMARY KEY,
	IdAluno INT,
	FOREIGN KEY (IdAluno) REFERENCES Alunos(IdAluno),
	Disciplina NVARCHAR(100) NULL,
	Nota INT NULL
);


SELECT * FROM Alunos
SELECT * FROM Notas

--Média Matéria
SELECT Disciplina, AVG(Nota) AS Media
FROM Notas
GROUP BY Disciplina;

--Média aluno acima de 7
SELECT Nome, AVG(Nota) AS Media
FROM Alunos, Notas
WHERE Alunos.IdAluno = Notas.IdAluno
GROUP BY Nome
HAVING AVG(Nota) > 7;



INSERT INTO Alunos (IdAluno, Nome, data_nascimento) VALUES (1, 'Pedro', '2077-08-23');
INSERT INTO Alunos (IdAluno, Nome, data_nascimento) VALUES (2, 'Thiago', '2007-03-13');
INSERT INTO Alunos (IdAluno, Nome, data_nascimento) VALUES (3, 'Henrique', '1999-08-01');
INSERT INTO Alunos (IdAluno, Nome, data_nascimento) VALUES (4, 'Flexa', '2003-07-05');
INSERT INTO Alunos (IdAluno, Nome, data_nascimento) VALUES (5, 'Luiza', '2017-05-08');

INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES (1, 1, 'Matemática', 8.5);
INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES (2, 1, 'Português', 7.0);
INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES (3, 2, 'Matemática', 6.0);
INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES (4, 2, 'Português', 8.0);
INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES (5, 3, 'Matemática', 9.0);