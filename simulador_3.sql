CREATE DATABASE simulador_3;
GO
USE simulador_3;
GO

CREATE TABLE books (
    book_id INT IDENTITY(1,1) PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50), --genero
    published_year INT --ano de publicação
)


CREATE TABLE users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL, -- INIQUE garante que o e-mail não se repita.
    telefone VARCHAR(100) NOT NULL 
)

CREATE TABLE loans (
    loan_id INT IDENTITY(1,1) PRIMARY KEY,--numero do emprestimo, IDENTITY COMEÇA 1 soma +1 a cada emprestimo.
    book_id INT NOT NULL,-- guarda qual livro foi emprestado.
    user_id INT NOT NULL,-- guarda quem pegou o livro.
    loan_date DATE NOT NULL,-- data do emprestimo.
    return_date DATE,-- data da devolução.

    CONSTRAINT fk_loans_books 
        FOREIGN KEY (book_id) REFERENCES books(book_id),--não pode emprestar o livro que não tem.

    CONSTRAINT fk_loans_users 
        FOREIGN KEY (user_id) REFERENCES users(user_id)
)


SELECT name FROM sys.tables;--comando para conferir se as tebelas foram criadas.
--(EXEC sp_help books;) consulta a situação da tabela

INSERT INTO books (title, author, genre, published_year)
VALUES ('Salmos', 'Salomão', 'Livro Sagrado',  1400);--Biblia foi criada 1400 antes de Cristo.


INSERT INTO users (name, email, telefone)
VALUES ('Ricardo José', 'ricardojose@meuemail.com', 8191111-2222);--cadastro do usuário.

INSERT INTO loans (book_id, user_id, loan_date)--comando para registrar um novo empréstimo
VALUES (1, 1, GETDATE());


SELECT 
    u.name AS usuario,--Consulta com JOIN
    b.title AS livro,
    l.loan_date,
    l.return_date
FROM loans l
INNER JOIN users u ON l.user_id = u.user_id
INNER JOIN books b ON l.book_id = b.book_id;


UPDATE loans--Registrar a devolução do livro
SET return_date = GETDATE()
WHERE loan_id = 1;


--IDENTITY  auto incremento no SQL Server.

--PRIMARY KEY  identifica registro.

--FOREIGN KEY  relacionamento.

--INSERT  inserir dados.

--SELECT + JOIN + relatórios.

--UPDATE  devolução.










