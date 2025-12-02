#Visualizar las tabla que contenga una base de datos 
SHOW TABLES;

#CREAR TABLA LIBROS
CREATE TABLE Libros(
IdLibro INT AUTO_INCREMENT PRIMARY KEY,
Titulo VARCHAR(200) NOT NULL,
Isbn VARCHAR(15) UNIQUE,
IdCategoria INT,
IdEditorial INT,
AnioPublicacion INT,
CantidadEjemplares INT DEFAULT 1,
FechaCreacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
Estado BOOLEAN DEFAULT TRUE,
#REALIZAR LA RELACION ENTRE TABLAS 
FOREIGN KEY(IdCategoria) REFERENCES Categoria(IdCategoria),
FOREIGN KEY(IdEditorial) REFERENCES Editoriales(IdEditorial)
);

# Visualizar tabla creada 
SELECT * FROM Libros;

# VER ESTRUCTURA DE LA TABLAS
DESCRIBE Categoria;
DESCRIBE Editoriales;
DESCRIBE Libros;

#AGREGAR REGISTROS
INSERT INTO Libros(Titulo,
				   Isbn,
                   IdCategoria,
                   IdEditorial,
                   AnioPublicacion,
                   CantidadEjemplares)
VALUES('Cien Años de soledad','978849742205',1,1,1967,10);

INSERT INTO Libros(Titulo,
				   Isbn,
                   IdCategoria,
                   IdEditorial,
                   AnioPublicacion,
                   CantidadEjemplares)
VALUES('Rayuela','978849742257',2,1,1963,8),
	  ('El Aleph','978849742206',3,1,1949,15),
      ('Veinte poemas de amor','978849742207',4,1,1924,20),
      ('La casa de los espíritus','978849742208',5,1,1982,12),
      ('Pedro Páramo','978849742285',6,1,1955,9),
      ('El laberinto','978849742245',7,1,1950,7),
      ('Don Quijote','978849742235',8,1,1605,5),
      ('Bodas de sangre','978849742225',9,1,1933,18),
      ('El amor en los tiempo del cólera','978849741235',10,1,1985,11);

# Realizar las inserciones con transacciones
/* trasacciones en SQl Server
BEGIN TRY
 BEGIN TRANSACTION; 
		INSERT INTO Libros(Titulo,
						   Isbn,
						   IdCategoria,
						   IdEditorial,
						   AnioPublicacion,
						   CantidadEjemplares)
		VALUES('Rayuela','978849742257',2,1,1963,8),
			  ('El Aleph','978849742206',3,1,1949,15),
			  ('Veinte poemas de amor','978849742207',4,1,1924,20),
			  ('La casa de los espíritus','978849742208',5,1,1982,12),
			  ('Pedro Páramo','978849742285',6,1,1955,9),
			  ('El laberinto','978849742245',7,1,1950,7),
			  ('Don Quijote','978849742235',8,1,1605,5),
			  ('Bodas de sangre','978849742225',9,1,1933,18),
			  ('El amor en los tiempo del cólera','978849741235',10,1,1985,11);
	COMMIT TRANSACTION;
		PRINT 'Transaccion completa correctamente.';
END TRY
BEGIN CATCH
	ROLLBACK TRANSACTION;
	PRINT 'Ocurrio un error. La trasacción se ha revertido.';
	PRINT ERROR_MESSAGE();
END CATCH;
*/

START TRANSACTION;
INSERT INTO Libros(Titulo,
				   Isbn,
                   IdCategoria,
                   IdEditorial,
                   AnioPublicacion,
                   CantidadEjemplares)
VALUES('Rayuela','9788497422599',2,1,1963,8),
	  ('El Aleph','978849742206',3,1,1949,15),
      ('Veinte poemas de amor','978849742207',4,1,1924,20),
      ('La casa de los espíritus','978849742208',5,1,1982,12),
      ('Pedro Páramo','978849742285',6,1,1955,9),
      ('El laberinto','978849742245',7,1,1950,7),
      ('Don Quijote','978849742235',8,1,1605,5),
      ('Bodas de sangre','978849742225',9,1,1933,18),
      ('El amor en los tiempo del cólera','978849741235',10,1,1985,11);
COMMIT;   

#ELIMINAR FUNCION
DROP FUNCTION IF EXISTS GenerarISBN;

#CREAR UN ISBN DE FORMA ALEATORIA
DELIMITER $$
CREATE FUNCTION GenerarISBN()
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
	RETURN CONCAT(LPAD(FLOOR(RAND()*10000000000000), 13,'0'));
END $$
/*
20:20:22	CREATE FUNCTION GenerarISBN() RETURNS VARCHAR(20) DETERMINISTIC  RETURN CONCAT('ISBN', LPAD(FLOORD(RAND()*10000000000000), 13,'0')); BEGIN END	Error Code: 1064 You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'END' at line 2	
*/
/*
0	31	20:21:35	DROP FUNCTION GenerarISBN()	Error Code: 1064. You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '()' at line 1	0.000 sec
*/
#VER ALERTAS
SHOW WARNINGS;

#VER ERRORE     
SHOW ERRORS;
/*
0	21	20:04:44	INSERT INTO Libros(Titulo,
        Isbn,
                    IdCategoria,
                    IdEditorial,
                    AnioPublicacion,
                    CantidadEjemplares)
 VALUES('Rayuela','978849742257',2,1,1963,8),
    ('El Aleph','978849742206',3,1,1949,15),
       ('Veinte poemas de amor','978849742207',4,1,1924,20),
       ('La casa de los espíritus','978849742208',5,1,1982,12),
       ('Pedro Páramo','978849742285',6,1,1955,9),
       ('El laberinto','978849742245',7,1,1950,7),
       ('Don Quijote','978849742235',8,1,1605,5),
       ('Bodas de sangre','978849742225',9,1,1933,18),
       ('El amor en los tiempo del cólera','978849741235',10,1,1985,11)	Error Code: 1062. Duplicate entry '978849742257' for key 'libros.Isbn'	0.000 sec

*/    
# INSERTAR REGISTRSO UTILIZANDO LA FUNCIÓN
INSERT INTO Libros(Titulo,
				   Isbn,
                   IdCategoria,
                   IdEditorial,
                   AnioPublicacion,
                   CantidadEjemplares)
VALUES('Rayuela',GenerarISBN(),2,1,1963,8),
	  ('El Aleph',GenerarISBN(),3,1,1949,15),
      ('Veinte poemas de amor',GenerarISBN(),4,1,1924,20),
      ('La casa de los espíritus',GenerarISBN(),5,1,1982,12),
      ('Pedro Páramo',GenerarISBN(),6,1,1955,9),
      ('El laberinto',GenerarISBN(),7,1,1950,7),
      ('Don Quijote',GenerarISBN(),8,1,1605,5),
      ('Bodas de sangre',GenerarISBN(),9,1,1933,18),
      ('El amor en los tiempo del cólera',GenerarISBN(),10,1,1985,11); 
 
#ELIMINAR REGISTROS DE LA TABLA LIBROS
TRUNCATE TABLE Libros;
 
    
SELECT * FROM editoriales;
SELECT * FROM Libros;

/*
0	41	20:27:13	INSERT INTO Libros(Titulo,
        Isbn,
                    IdCategoria,
                    IdEditorial,
                    AnioPublicacion,
                    CantidadEjemplares)
 VALUES('Rayuela',GenerarISBN(),2,1,1963,8),
    ('El Aleph',GenerarISBN(),3,1,1949,15),
       ('Veinte poemas de amor',GenerarISBN(),4,1,1924,20),
       ('La casa de los espíritus',GenerarISBN(),5,1,1982,12),
       ('Pedro Páramo',GenerarISBN(),6,1,1955,9),
       ('El laberinto',GenerarISBN(),7,1,1950,7),
       ('Don Quijote',GenerarISBN(),8,1,1605,5),
       ('Bodas de sangre',GenerarISBN(),9,1,1933,18),
       ('El amor en los tiempo del cólera',GenerarISBN(),10,1,1985,11)	Error Code: 1406. Data too long for column 'Isbn' at row 1	0.015 sec
*/
#TABLAS TEMPORALES
CREATE TEMPORARY TABLE Temp_Libros_populares
(
IdLibro INT,
Titulo VARCHAR(200),
VecesPrestamos INT
);

#Crear tabla de prestamos
CREATE TABLE Prestamos(
IdPrestamo INT AUTO_INCREMENT PRIMARY KEY,
IdLibro INT,
IdUsuario INT,
FechaPrestamo TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FechaDevolucionEsperada  TIMESTAMP,
FechaDevolucionReal TIMESTAMP,
EstadoLibro VARCHAR(20) DEFAULT 'Prestado' CHECK (EstadoLibro IN ('Devuelto','Prestado','Vencido')),
FechaCreacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
Estado BOOLEAN DEFAULT TRUE,
#REALIZAR LA RELACION ENTRE TABLAS 
FOREIGN KEY(IdLibro) REFERENCES Libros(IdLibro),
FOREIGN KEY(IdUsuario) REFERENCES Usuario(IdUsuario)
);

# insertar de forma aleatoria
INSERT INTO Prestamos(IdLibro, IdUsuario,FechaPrestamo,FechaDevolucionEsperada,FechaDevolucionReal,EstadoLibro,Estado)
SELECT (SELECT IdLibro FROM Libros ORDER BY RAND() LIMIT 1),
	   (SELECT IdUsuario FROM Usuario ORDER BY RAND() LIMIT 1),
	   DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 30) DAY),
       DATE_ADD(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 30) DAY), INTERVAL FLOOR(RAND()*10 +5) DAY),
       CASE WHEN RAND() < 0.7 THEN DATE_ADD(CURDATE(), INTERVAL FLOOR(RAND()*10) DAY)
			ELSE NULL
       END,
       ELT(FLOOR(RAND() * 3) + 1, 'Devuelto','Prestado','Vencido'),
       IF(RAND() > 0.1, TRUE, FALSE)
FROM INFORMATION_SCHEMA.COLUMNS
LIMIT 100;

#INSERTAR REGITRAS A TABLA USUARIO
INSERT INTO Usuario(Nombre, Correo)
VALUES('Willy','Willy@gmail.com'),
	  ('Wilder','Wilder@gmail.com'),
      ('Daniel','Daniel@gmail.com'),
      ('DAngelo','DAngelo@gmail.com'),
      ('Victor','Victor@gmail.com'),
      ('Angelo','Angelo@gmail.com'),
      ('Carlos','Carlos@gmail.com');
       
SELECT * FROM Prestamos;
SELECT * FROM Libros;
SELECT * FROM Usuario;

#VER LA TABLA CREADA Temp_Libros_populares
SELECT * FROM Temp_Libros_populares;

#INSERTAR REGISTROS
INSERT INTO Temp_Libros_populares
SELECT L.IdLibro, 
	   L.Titulo,
       COUNT(P.IdPrestamo) AS VecesPrestado
FROM Libros L
LEFT JOIN Prestamos P ON L.IdLibro=P.IdLibro
GROUP BY L.IdLibro, 
	   L.Titulo

#CTES
WITH TotalPrestamos AS(
SELECT L.IdLibro, 
	   L.Titulo,
       COUNT(P.IdPrestamo) AS VecesPrestado
FROM Libros L
LEFT JOIN Prestamos P ON L.IdLibro=P.IdLibro
GROUP BY L.IdLibro, 
	   L.Titulo
)
SELECT Titulo
FROM TotalPrestamos;

#INDICES
DESCRIBE Autores;

#Indice compuesto
CREATE INDEX idx_EstadoFechaPrestamo ON Prestamos(EstadoLibro,FechaPrestamo);

#Consulta 
SELECT * FROM Prestamos WHERE EstadoLibro='Vencido' AND YEAR(FechaPrestamo)='2025'

SELECT * FROM Prestamos WHERE EstadoLibro='Vencido' AND DATE(FechaPrestamo)='2025-10-04 00:00:00'

SELECT * FROM Prestamos WHERE EstadoLibro='Vencido' AND DATE(FechaPrestamo)'2025-01-04 00:00:00' AND DATE(FechaPrestamo)='2025-10-04 00:00:00'

SELECT * FROM Prestamos WHERE DATE(FechaPrestamo) BETWEEN '2025-01-04 00:00:00' AND '2025-10-04 00:00:00'

/*
0	117	21:59:48	SELECT * FROM Prestamos WHERE DATE(FechaPrestamo) BETWEEN ='2025-01-04 00:00:00' AND '2025-10-04 00:00:00'	Error Code: 1064. You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '='2025-01-04 00:00:00' AND '2025-10-04 00:00:00'' at line 1	0.000 sec
*/

#INNER JOIN
SELECT P.IdUsuario AS CodigoUsuario,
	   P.FechaPrestamo AS FechaNacimiento,
       U.Nombre AS Nombre
FROM Prestamos P
INNER JOIN Usuario U ON P.IdUsuario = U.IdUsuario
;
/*
0	124	22:06:48	SELECT P.IdUsuario AS CodigoUsuario
     P.FechaPrestamo AS FechaNacimiento
 FROM Prestamos P
 INNER JOIN Usuario U ON P.IdUsuario = U.IdUsaurio	Error Code: 1064. You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'P.FechaPrestamo AS FechaNacimiento
 FROM Prestamos P
 INNER JOIN Usuario U ON P.Id' at line 2	0.000 sec
*/
#LEFT JOIN
SELECT P.IdUsuario AS CodigoUsuario,
	   P.FechaPrestamo AS FechaNacimiento,
       U.Nombre AS Nombre
FROM Prestamos P
LEFT JOIN Usuario U ON P.IdUsuario = U.IdUsuario
;

#RIGHT JOIN
SELECT P.IdUsuario AS CodigoUsuario,
	   P.FechaPrestamo AS FechaNacimiento,
       U.Nombre AS Nombre
FROM Prestamos P
RIGHT JOIN Usuario U ON P.IdUsuario = U.IdUsuario
;

#SUBCONSULTAS
SELECT 
*
FROM Libros
where (SELECT IdLibro FROM Libros ORDER BY RAND() LIMIT 1)

#VER LA TABLA CREADA Temp_Libros_populares
SELECT * FROM Temp_Libros_populares;

-- Como añadimos un nuevo campo en nuestra tabla, si ya se tiene datos?
ALTER TABLE Temp_Libros_populares
ADD GENARO VARCHAR(30)

, PROCEDIMIENTOS ALMACENADOS


